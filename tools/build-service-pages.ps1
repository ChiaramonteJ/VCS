# Run after editing content/services.json or components/service-page-main.html.
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
$utf8 = New-Object Text.UTF8Encoding($false)
$data = [IO.File]::ReadAllText((Join-Path $root 'content/services.json')) | ConvertFrom-Json
$template = [IO.File]::ReadAllText((Join-Path $root 'components/service-page-main.html'))
function HtmlText($value) { [Net.WebUtility]::HtmlEncode([string]$value) }
function ListItems($values) { (@($values | ForEach-Object { '<li>' + (HtmlText $_) + '</li>' }) -join '') }
$pending = @{}
foreach ($service in $data.services) {
  $path = Join-Path $root ('services/' + $service.slug + '/index.html')
  $html = [IO.File]::ReadAllText($path)
  $checklist = $data.checklists.PSObject.Properties[$service.checklist].Value
  if (!$checklist) { throw "Unknown checklist for $($service.slug)" }
  $groups = @($checklist | ForEach-Object {
    '<div class="col-md-6"><article class="service-detail-panel h-100"><h3 class="h5">' + (HtmlText $_.title) + '</h3><ul>' + (ListItems $_.items) + '</ul></article></div>'
  }) -join [Environment]::NewLine
  $photos = @($service.photos | ForEach-Object {
    $photo = $data.photos.PSObject.Properties[$_].Value
    if (!$photo -or !(Test-Path (Join-Path $root ('images/before-after/' + $photo.file)))) { throw "Missing photo $_" }
    '<div class="col-md-6"><figure class="service-result-figure"><a href="/images/before-after/' + (HtmlText $photo.file) + '" aria-label="' + (HtmlText ('Enlarge image: ' + $photo.alt)) + '"><img src="/images/before-after/' + (HtmlText $photo.file) + '" alt="' + (HtmlText $photo.alt) + '" width="1080" height="1080" loading="lazy" decoding="async"></a><figcaption>' + (HtmlText $photo.caption) + '</figcaption></figure></div>'
  }) -join [Environment]::NewLine
  $faq = @($service.faq | ForEach-Object {
    '<details><summary>' + (HtmlText $_[0]) + '</summary><p>' + (HtmlText $_[1]) + '</p></details>'
  }) -join [Environment]::NewLine
  if (@($service.related).Count -lt 2 -or @($service.related).Count -gt 3) { throw 'Related services must have 2 or 3 entries' }
  $related = @($service.related | ForEach-Object {
    $slug = $_
    $relatedService = @($data.services | Where-Object { $_.slug -eq $slug })[0]
    if (!$relatedService -or $relatedService.slug -eq $service.slug) { throw "Invalid related service $slug" }
    $relatedTitle = if ($service.slug -eq 'deep-clean' -and $slug -eq 'basic-clean') { 'Recurring / Basic Cleaning' } else { $relatedService.title }
    '<div class="col-md-6 col-lg-4"><article class="service-detail-panel h-100"><h3 class="h5"><a href="/services/' + (HtmlText $slug) + '/">' + (HtmlText $relatedTitle) + '</a></h3><p class="mb-0">' + (HtmlText $relatedService.intro) + '</p></article></div>'
  }) -join [Environment]::NewLine
  $values = @{
    TITLE=(HtmlText $service.title); LABEL=(HtmlText $service.label); INTRO=(HtmlText $service.intro);
    NOTE=(HtmlText $service.note); FIT=(ListItems $service.fit); CHECKLIST=$groups;
    EXCLUDED=(ListItems $service.excluded); ADDONS=(ListItems $service.addons);
    DURATION=(HtmlText $service.duration); PRICING=(HtmlText $service.pricing);
    PREPARE=(ListItems $service.prepare); PHOTOS=$photos; FAQ=$faq; RELATED=$related
  }
  $main = $template.TrimEnd()
  foreach ($key in $values.Keys) { $main = $main.Replace('__' + $key + '__', $values[$key]) }
  if ($main -match '__[A-Z]+__') { throw "Unresolved template token on $($service.slug)" }
  if ([regex]::Matches($html,'(?s)<main\b.*?</main>').Count -ne 1) { throw "Expected one main on $path" }
  $html = [regex]::Replace($html, '(?s)<main\b.*?</main>', [Text.RegularExpressions.MatchEvaluator]{ param($m) $main })
  $html = [regex]::Replace($html, '<meta (name="description"|property="og:description"|name="twitter:description") content="[^"]*">', [Text.RegularExpressions.MatchEvaluator]{
    param($m) '<meta ' + $m.Groups[1].Value + ' content="' + (HtmlText $service.intro) + '">'
  })
  $html = [regex]::Replace($html, '(?s)<script type="application/ld\+json">(.*?)</script>', [Text.RegularExpressions.MatchEvaluator]{
    param($m)
    $schema = $m.Groups[1].Value | ConvertFrom-Json
    if ($schema.'@type' -eq 'FAQPage') {
      $schema.mainEntity = @($service.faq | ForEach-Object { [ordered]@{ '@type'='Question'; name=$_[0]; acceptedAnswer=[ordered]@{ '@type'='Answer'; text=$_[1] } } })
    }
    if ($schema.'@type' -eq 'Service') { $schema.name = $service.title; $schema.description = $service.intro }
    if ($schema.'@type' -eq 'BreadcrumbList') { $schema.itemListElement[-1].name = $service.title }
    '<script type="application/ld+json">' + [Environment]::NewLine + ($schema | ConvertTo-Json -Depth 15) + [Environment]::NewLine + '</script>'
  })
  $pending[$path] = $html
}
foreach ($path in $pending.Keys) { [IO.File]::WriteAllText($path, $pending[$path], $utf8) }
Write-Output "Built $($pending.Count) service pages from the shared template."

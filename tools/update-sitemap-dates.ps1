# Run after a meaningful content update:
# powershell -ExecutionPolicy Bypass -File tools/update-sitemap-dates.ps1 -Pages /promotions/
# For multiple pages: & ./tools/update-sitemap-dates.ps1 -Pages '/', '/promotions/'
param(
    [Parameter(Mandatory = $true)]
    [string[]]$Pages,
    [string]$Date = [TimeZoneInfo]::ConvertTimeBySystemTimeZoneId([DateTime]::UtcNow, 'Eastern Standard Time').ToString('yyyy-MM-dd')
)
$ErrorActionPreference = 'Stop'
$parsedDate = [DateTime]::MinValue
if (![DateTime]::TryParseExact($Date, 'yyyy-MM-dd', [Globalization.CultureInfo]::InvariantCulture, [Globalization.DateTimeStyles]::None, [ref]$parsedDate)) {
    throw 'Date must be a real date in YYYY-MM-DD format.'
}
$root = Split-Path $PSScriptRoot -Parent
$path = Join-Path $root 'sitemap.xml'
[xml]$sitemap = [IO.File]::ReadAllText($path)
$targets = @()
foreach ($page in $Pages) {
    $url = if ($page.StartsWith('/')) { 'https://vibrantcleaningsolutionsllc.com' + $page } else { $page }
    $entry = @($sitemap.urlset.url | Where-Object { $_.loc -eq $url })
    if ($entry.Count -ne 1) { throw "Expected one sitemap entry for $url; no changes saved." }
    $targets += $entry[0]
}
foreach ($entry in $targets) {
    $lastmod = $entry.SelectSingleNode("*[local-name()='lastmod']")
    if (!$lastmod) {
        $lastmod = $sitemap.CreateElement('lastmod', $sitemap.DocumentElement.NamespaceURI)
        [void]$entry.AppendChild($lastmod)
    }
    $lastmod.InnerText = $Date
}
$settings = New-Object Xml.XmlWriterSettings
$settings.Indent = $true
$settings.Encoding = New-Object Text.UTF8Encoding($false)
$writer = [Xml.XmlWriter]::Create($path, $settings)
try { $sitemap.Save($writer) } finally { $writer.Dispose() }
Write-Output "Updated $($targets.Count) sitemap dates to $Date."

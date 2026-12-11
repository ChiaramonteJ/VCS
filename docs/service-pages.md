# Individual cleaning service pages

Eight active cleaning services use one static HTML layout.

- content/services.json: service copy, shared checklists, FAQs, real photos, and 2–3 related services.
- components/service-page-main.html: shared main-content template.
- tools/build-service-pages.ps1: renders pages and aligns FAQ, Service, and breadcrumb JSON-LD.

After editing the content or template, run from the repository root:

    powershell -NoProfile -ExecutionPolicy Bypass -File tools/build-service-pages.ps1
    powershell -NoProfile -ExecutionPolicy Bypass -File tools/check-site.ps1

Publish generated HTML along with the source files. The generator preserves existing heads, shared headers, footers, and Jobber assets. It does not create new page shells or update sitemap dates. Update sitemap lastmod after meaningful content changes.

Basic is the maintenance service. Deep adds wet-wiping baseboards, doors, and door jambs. Weekly, bi-weekly, and monthly describe frequency and reuse the Basic checklist.

Duration and pricing estimates are provided with quotes. Do not add fixed numbers without business confirmation. Photos are existing VCS examples, without an unverified tier or frequency attribution.

The old Maintenance URL redirects to Basic. Free Quote remains a booking guide rather than a cleaning tier.

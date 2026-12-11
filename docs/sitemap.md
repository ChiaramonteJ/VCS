# Sitemap dates

sitemap.xml lists the site's indexable pages. Every entry has a lastmod date.

Initial dates come from each page's latest Git commit, the best available recorded modification date. The homepage and Promotions page use 2026-12-11 for the promotion system update. These are modification dates, not publication dates.

After a meaningful page content change, run from the repository root:

    powershell -ExecutionPolicy Bypass -File tools/update-sitemap-dates.ps1 -Pages /promotions/

From PowerShell, update multiple pages:

    & ./tools/update-sitemap-dates.ps1 -Pages '/', '/promotions/'

To specify the actual content update date:

    powershell -ExecutionPolicy Bypass -File tools/update-sitemap-dates.ps1 -Pages /about/ -Date 2026-12-11

The default date uses Michigan time. Use canonical paths exactly as listed in the sitemap, including trailing slashes.

When promotions change what visitors see, update both / and /promotions/, including when a scheduled promotion starts or ends. Editing a future offer does not yet change visible content.

Update only pages whose main content changed significantly. Do not reset all dates for deployments, formatting, footer changes, or routine shared asset updates. Dates are maintained explicitly; this helper does not run automatically. Add new canonical pages to sitemap.xml with their actual content update date.

Publish sitemap.xml along with the page changes.

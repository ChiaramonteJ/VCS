# Managing promotions

Edit the promotions list near the top of scripts/promotions.js. Both the homepage and /promotions/ use this file.

Copy an existing entry, add a comma between entries, and change the title, description, image, imageAlt, startDate, and endDate. Publish the updated website as usual. Images belong in images/promotions/.

Example dates:
    startDate: "2027-01-01",
    endDate: "2027-01-31",
    enabled: true

Dates use YYYY-MM-DD in Michigan time (America/Detroit). Start and end dates are inclusive. Use null for an ongoing start or end. The existing new-client offer remains ongoing because it previously had no dates. Set enabled to false to hide any entry without deleting it. Invalid dates and reversed ranges hide the entry.

The homepage displays the first two active offers in list order and links to all promotions. It disappears when none are active. The Promotions page shows all active offers, with images that can be enlarged, or a no-current-promotions message.

Scheduling uses the visitor's device clock and checks every 30 seconds and when returning to the page. JavaScript must be enabled to display offers. Dates control website display; confirm discount eligibility when booking.

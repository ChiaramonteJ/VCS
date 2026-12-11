// Add offers here. Dates use YYYY-MM-DD in America/Detroit, including the end date.
// null means no date limit; enabled: false hides an offer immediately.
// Copy an entry to add a promotion. List order is display order.
(() => {
  "use strict";
  const promotions = [
    {
      title: "Welcome New Clients!",
      description: 'Enjoy a special 20% discount on your first cleaning service when you mention code "SAVE20%" - Experience a healthier space today!',
      image: "/images/promotions/new_client_Promo_20.jpg",
      imageAlt: "New Clients Promotion - 20% off",
      startDate: "2026-12-01",
      endDate: "2027-12-31",
      enabled: true
    } 
  ];

  const dateFormatter = new Intl.DateTimeFormat("en-US", {
    timeZone: "America/Detroit", year: "numeric", month: "2-digit", day: "2-digit"
  });

  function michiganDate(now) {
    const parts = dateFormatter.formatToParts(now);
    const part = (type) => parts.find((item) => item.type === type).value;
    return part("year") + "-" + part("month") + "-" + part("day");
  }

  function validDate(value) {
    if (value === null) return true;
    if (typeof value !== "string" || !/^\d{4}-\d{2}-\d{2}$/.test(value)) return false;
    const date = new Date(value + "T00:00:00Z");
    return !Number.isNaN(date.getTime()) && date.toISOString().slice(0, 10) === value;
  }

  function isActive(promotion, today) {
    return promotion.enabled !== false &&
      validDate(promotion.startDate) && validDate(promotion.endDate) &&
      (!promotion.startDate || !promotion.endDate || promotion.startDate <= promotion.endDate) &&
      (!promotion.startDate || today >= promotion.startDate) &&
      (!promotion.endDate || today <= promotion.endDate);
  }

  function element(tag, className, text) {
    const node = document.createElement(tag);
    node.className = className;
    if (text) node.textContent = text;
    return node;
  }

  function card(promotion, compact, index) {
    const column = element("div", compact ? "col-md-6" : "col-md-6 col-lg-4");
    const article = element("article", "card h-100");
    const body = element("div", "card-body");
    if (!compact) {
      const link = element("a", "");
      link.href = promotion.image;
      link.setAttribute("aria-label", "Enlarge image: " + promotion.title);
      const image = element("img", "card-img-top");
      image.src = promotion.image;
      image.alt = promotion.imageAlt || promotion.title;
      image.width = 1080;
      image.height = 1080;
      image.loading = "lazy";
      image.decoding = "async";
      image.style.aspectRatio = "1 / 1";
      image.style.objectFit = "contain";
      link.append(image);
      article.append(link);
      // The image link still works if Bootstrap is unavailable.
      if (window.bootstrap) {
        const id = "promotion-image-" + index;
        link.dataset.bsToggle = "modal";
        link.dataset.bsTarget = "#" + id;
        const modal = element("div", "modal fade");
        modal.id = id;
        modal.tabIndex = -1;
        modal.setAttribute("aria-hidden", "true");
        modal.setAttribute("aria-label", promotion.title);
        const dialog = element("div", "modal-dialog modal-dialog-centered");
        const content = element("div", "modal-content");
        const header = element("div", "modal-header");
        header.append(element("h2", "modal-title fs-5", promotion.title));
        const close = element("button", "btn-close");
        close.type = "button";
        close.dataset.bsDismiss = "modal";
        close.setAttribute("aria-label", "Close");
        header.append(close);
        const modalBody = element("div", "modal-body");
        const largeImage = image.cloneNode();
        largeImage.className = "img-fluid";
        modalBody.append(largeImage);
        content.append(header, modalBody);
        dialog.append(content);
        modal.append(dialog);
        column.append(modal);
      }
    }
    body.append(element("h3", "h5 card-title", promotion.title));
    body.append(element("p", "card-text", promotion.description));
    if (promotion.endDate) {
      const date = new Date(promotion.endDate + "T12:00:00Z");
      const label = new Intl.DateTimeFormat("en-US", {
        timeZone: "America/Detroit", month: "long", day: "numeric", year: "numeric"
      }).format(date);
      body.append(element("p", "small text-body-secondary", "Offer ends " + label + "."));
    }
    article.append(body);
    column.prepend(article);
    return column;
  }

  let lastDate;
  function render() {
    const today = michiganDate(new Date());
    if (today === lastDate) return;
    lastDate = today;
    const active = promotions.filter((promotion) => isActive(promotion, today));
    document.querySelectorAll("[data-promotions]").forEach((section) => {
      const compact = section.dataset.promotions === "home";
      const list = section.querySelector("[data-promotions-list]");
      list.replaceChildren();
      const shown = compact ? active.slice(0, 2) : active;
      shown.forEach((promotion, index) => list.append(card(promotion, compact, index)));
      section.hidden = compact && active.length === 0;
      const empty = section.querySelector("[data-promotions-empty]");
      if (empty) empty.hidden = active.length > 0;
    });
  }

  render();
  // Keep dates current for visitors who leave a page open overnight.
  window.setInterval(render, 30000);
  window.addEventListener("pageshow", render);
  document.addEventListener("visibilitychange", render);
})();

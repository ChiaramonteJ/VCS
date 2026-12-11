// Navigation is delivered in the HTML, without a fetch or layout replacement.
document.addEventListener("DOMContentLoaded", () => {
  document.querySelectorAll("[data-current-year]").forEach((el) => {
    el.textContent = new Date().getFullYear();
  });
  const normalize = (path) => path.replace(/index\.html$/, "").replace(/\/$/, "") || "/";
  const current = normalize(window.location.pathname);
  document.querySelectorAll("#site-header a[href]").forEach((link) => {
    if (link.origin === window.location.origin && normalize(link.pathname) === current) {
      link.setAttribute("aria-current", "page");
    }
  });

  const desktopNavigation = window.matchMedia("(min-width: 1200px)");
  const serviceGroups = document.querySelectorAll("#site-header .services-menu-group");
  const updateServiceGroups = () => {
    serviceGroups.forEach((group) => {
      // Keep the current page and any focused link visible on mobile.
      group.open = desktopNavigation.matches ||
        !!group.querySelector('[aria-current="page"]') ||
        group.contains(document.activeElement);
    });
  };
  if (window.bootstrap) {
    updateServiceGroups();
    desktopNavigation.addEventListener("change", updateServiceGroups);
    serviceGroups.forEach((group) => {
      group.querySelector("summary").addEventListener("click", (event) => {
        if (desktopNavigation.matches) event.preventDefault();
      });
    });
  }

  // Links stay reachable when Bootstrap is unavailable or scripts are disabled.
  if (window.bootstrap) document.documentElement.classList.add("has-bootstrap");
});
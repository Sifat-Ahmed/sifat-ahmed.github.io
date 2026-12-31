// The native disclosures and all article links also work without JavaScript.
(() => {
  const sidebar = document.querySelector(".sidebar");
  const heading = sidebar.querySelector(".tree-head");
  const phone = window.matchMedia("(max-width: 680px)");

  function updateLabel() {
    const label = sidebar.open ? heading.dataset.hide : heading.dataset.show;
    heading.setAttribute("aria-label", label);
    heading.title = label;
  }

  function matchLayout() {
    sidebar.open = !phone.matches;
    updateLabel();
  }

  matchLayout();
  phone.addEventListener("change", matchLayout);
  sidebar.addEventListener("toggle", updateLabel);

  for (const branch of sidebar.querySelectorAll("[data-branch]")) {
    const key = "blog:" + branch.dataset.branch;
    // The current article takes priority over a collapsed branch from a previous page.
    try {
      const saved = sessionStorage.getItem(key);
      if (saved !== null && !branch.querySelector('[aria-current="page"]')) {
        branch.open = saved === "true";
      }
    } catch {
      // Private browsing may block access to storage.
      continue;
    }

    branch.addEventListener("toggle", () => {
      try {
        sessionStorage.setItem(key, String(branch.open));
      } catch {
        // Navigation is still available if storage is full.
      }
    });
  }
})();

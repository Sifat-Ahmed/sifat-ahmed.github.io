// The native disclosures and all article links also work without JavaScript.
(() => {
  const sidebar = document.querySelector(".sidebar");
  const heading = sidebar.querySelector(".tree-head");
  const phone = window.matchMedia("(max-width: 680px)");

  function savedState(key, fallback) {
    try {
      const saved = sessionStorage.getItem("blog:" + key);
      return saved === null ? fallback : saved === "true";
    } catch {
      return fallback;
    }
  }

  function remember(key, open) {
    try {
      sessionStorage.setItem("blog:" + key, String(open));
    } catch {
      // Storage may be blocked or full. The disclosures still work.
    }
  }

  function updateLabel() {
    const label = sidebar.open ? heading.dataset.hide : heading.dataset.show;
    heading.setAttribute("aria-label", label);
    heading.title = label;
  }

  function matchLayout() {
    // Keep the article in view on phones without changing the desktop preference.
    sidebar.open = !phone.matches && savedState("sidebar", true);
    updateLabel();
  }

  matchLayout();
  phone.addEventListener("change", matchLayout);
  sidebar.addEventListener("toggle", () => {
    if (!phone.matches) remember("sidebar", sidebar.open);
    updateLabel();
  });

  for (const branch of sidebar.querySelectorAll("[data-branch]")) {
    const key = branch.dataset.branch;
    if (!branch.querySelector('[aria-current="page"]')) {
      branch.open = savedState(key, branch.open);
    }
    branch.addEventListener("toggle", () => remember(key, branch.open));
  }
})();

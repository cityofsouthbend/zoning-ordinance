// =============================================================================
// South Bend Zoning Ordinance — page scripts
// Each IIFE degrades gracefully: if its widget's markup isn't on the page,
// the IIFE just returns.
// =============================================================================
(function () {
  'use strict';

  // ---------------------------------------------------------------------------
  // TOC hamburger: on mobile, toggle the TOC as an off-canvas drawer.
  // Desktop keeps the static sticky sidebar (CSS media query handles layout).
  // ---------------------------------------------------------------------------
  (function () {
    var toggle = document.querySelector('.toc-toggle');
    var closeBtn = document.querySelector('.toc-close');
    var backdrop = document.querySelector('.toc-backdrop');
    var toc = document.getElementById('toc');
    var root = document.documentElement;
    if (!toggle || !toc) return;

    function open() {
      root.setAttribute('data-toc-open', 'true');
      toggle.setAttribute('aria-expanded', 'true');
      // Focus the close button so keyboard users land inside the drawer.
      setTimeout(function () { if (closeBtn) closeBtn.focus(); }, 100);
      document.addEventListener('keydown', onEsc);
    }
    function close() {
      root.setAttribute('data-toc-open', 'false');
      toggle.setAttribute('aria-expanded', 'false');
      document.removeEventListener('keydown', onEsc);
      toggle.focus();
    }
    function onEsc(e) { if (e.key === 'Escape') close(); }

    toggle.addEventListener('click', function () {
      if (root.getAttribute('data-toc-open') === 'true') close();
      else open();
    });
    if (closeBtn) closeBtn.addEventListener('click', close);
    if (backdrop) backdrop.addEventListener('click', close);

    // Close the drawer when the user taps a TOC link on mobile so the
    // destination section is visible without the drawer blocking it.
    toc.addEventListener('click', function (e) {
      var a = e.target.closest('a[href^="#"]');
      if (!a) return;
      if (window.matchMedia('(max-width: 959.98px)').matches) close();
    });
  })();

})();

// Put each table of the page in a box that scrolls sideways, so a wide one can
// be read on a phone. A table wider than its box can be reached and scrolled from
// the keyboard, and the first such table on the page has a line saying so. Without JavaScript the table is as it was.
(function () {
  'use strict';
  function start() {
    var boxes = [];
    document.querySelectorAll('main table').forEach(function (table) {
      // The collection table has a box already, and maps and code have their own
      if (table.closest('.collection-table, .leaflet-container, .highlight, .table-scroll')) return;
      var box = document.createElement('div');
      box.className = 'table-scroll';
      table.parentNode.insertBefore(box, table);
      box.appendChild(table);
      var hint = document.createElement('p');
      hint.className = 'table-scroll-hint';
      hint.textContent = 'Scroll sideways to see the whole table.';
      hint.hidden = true;
      box.parentNode.insertBefore(hint, box);
      boxes.push({ box: box, hint: hint });
    });
    if (!boxes.length) return;

    function update() {
      var told = false;
      boxes.forEach(function (item) {
        var wide = item.box.scrollWidth > item.box.clientWidth + 1;
        item.hint.hidden = !wide || told;
        if (wide) told = true;
        if (wide) {
          item.box.tabIndex = 0;
          item.box.setAttribute('role', 'region');
          item.box.setAttribute('aria-label', 'Wide table');
        } else {
          item.box.removeAttribute('tabindex');
          item.box.removeAttribute('role');
          item.box.removeAttribute('aria-label');
        }
      });
    }
    update();
    window.addEventListener('resize', update);
    window.addEventListener('load', update);
  }
  if (document.readyState === 'loading') document.addEventListener('DOMContentLoaded', start);
  else start();
})();

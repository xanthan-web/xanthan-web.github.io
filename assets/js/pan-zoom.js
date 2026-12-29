/* Moves the view around a picture as text boxes scroll past it.
   Used by _includes/scrollybox/pan-zoom.html, which explains the options. */
(() => {
  if (window.panZoomReady) return; // the include may appear twice on a page
  window.panZoomReady = true;

  // Shares of the scroll from one box to the next: how long the view holds
  // still at each end, and how much of that hold the gray takes to fade.
  const HOLD = .3, FADE = .06;

  const lessMotion = matchMedia('(prefers-reduced-motion: reduce)');

  // A smooth path between two views, pulling back when they are far apart.
  // After van Wijk and Nuij, "Smooth and efficient zooming and panning" (2003).
  function travel([x0, y0, w0], [x1, y1, w1], t) {
    const dx = x1 - x0, dy = y1 - y0, d2 = dx * dx + dy * dy, d = Math.sqrt(d2);
    if (d < 1e-6 * w0) return [x0 + t * dx, y0 + t * dy, w0 * Math.exp(t * Math.log(w1 / w0))];
    const rho2 = 1.4; // lower keeps the view closer; higher pulls back further
    const rho = Math.sqrt(rho2), rho4 = rho2 * rho2;
    const b0 = (w1 * w1 - w0 * w0 + rho4 * d2) / (2 * w0 * rho2 * d);
    const b1 = (w1 * w1 - w0 * w0 - rho4 * d2) / (2 * w1 * rho2 * d);
    const r0 = Math.log(Math.sqrt(b0 * b0 + 1) - b0);
    const r1 = Math.log(Math.sqrt(b1 * b1 + 1) - b1);
    const s = t * (r1 - r0);
    const u = w0 / (rho2 * d) * (Math.cosh(r0) * Math.tanh(s + r0) - Math.sinh(r0));
    return [x0 + u * dx, y0 + u * dy, w0 * Math.cosh(r0) / Math.cosh(s + r0)];
  }

  function start(tour) {
    const stage = tour.querySelector('.pan-zoom__stage');
    const first = stage.querySelector('img');
    const canvas = stage.querySelector('canvas');
    const pen = canvas.getContext('2d');
    const steps = [...tour.querySelectorAll('.pan-zoom__step')].map(el => ({
      box: el.querySelector('.bg-text-box'),
      area: el.dataset.area.trim().split(/\s+/).map(Number),
      left: el.dataset.side === 'left',
      lit: (el.dataset.highlight || '').split(',').filter(spot => spot.trim())
        .map(spot => spot.trim().split(/\s+/).map(Number)),
      src: el.dataset.image
    }));
    if (!pen || !steps.length) return;

    // A see-through gray sheet with soft-edged holes, laid over the picture.
    const sheet = document.createElement('canvas');
    const cut = sheet.getContext('2d');
    let sheetFor = '';
    const pictures = { '': first };
    let queued = false;
    const queue = () => {
      if (queued) return;
      queued = true;
      requestAnimationFrame(() => { queued = false; draw(); });
    };
    steps.forEach(({ src }) => {
      if (src in pictures) return;
      const picture = new Image();
      picture.onload = queue;
      picture.src = src;
      pictures[src] = picture;
    });
    const ready = src => pictures[src].complete && pictures[src].naturalWidth ? pictures[src] : first;

    function draw() {
      if (!tour.isConnected) return; // the area finder replaces its preview
      const view = stage.getBoundingClientRect();
      if (view.bottom < 0 || view.top > innerHeight || !first.naturalWidth) return;
      const wide = view.width, high = view.height;
      const dots = Math.min(devicePixelRatio || 1, 2);
      if (canvas.width !== Math.round(wide * dots) || canvas.height !== Math.round(high * dots)) {
        canvas.width = Math.round(wide * dots);
        canvas.height = Math.round(high * dots);
      }

      // On a wide screen the text box sits beside the open part of the stage.
      // On a phone the picture has the whole stage and the boxes pass below it.
      const boxes = steps.map(step => step.box.getBoundingClientRect());
      const beside = boxes[0].width < wide * .5;
      const margin = Math.min(wide, high) * .04;

      // Hold still while a box is in the middle; travel while it leaves.
      const middle = beside ? view.top + high / 2 : (view.bottom + innerHeight) / 2;
      const centers = boxes.map(box => box.top + box.height / 2);
      let i = 0;
      while (i < steps.length - 1 && centers[i + 1] <= middle) i++;
      const from = steps[i], to = steps[Math.min(i + 1, steps.length - 1)];
      let t = 0, along = 0;
      if (to !== from) {
        t = (middle - centers[i]) / (centers[i + 1] - centers[i]);
        along = Math.min(1, Math.max(0, t));
        t = Math.min(1, Math.max(0, (t - HOLD) / (1 - 2 * HOLD)));
        t = lessMotion.matches ? Math.round(t) : t * t * (3 - 2 * t);
      }

      // Each view: the point of the picture at the center of the stage, and how
      // much of the picture the stage shows across.
      const W = first.naturalWidth, H = first.naturalHeight;
      const aim = ({ area: [left, top, width, height], left: boxOnLeft, box }) => {
        const room = box.getBoundingClientRect();
        const start = beside && boxOnLeft ? room.right - view.left : 0;
        const end = beside && !boxOnLeft ? room.left - view.left : wide;
        const scale = Math.min((end - start - margin * 2) / (width / 100 * W), (high - margin * 2) / (height / 100 * H));
        let x = (left + width / 2) / 100 * W + (wide - start - end) / 2 / scale;
        let y = (top + height / 2) / 100 * H;
        // In a close-up, let the picture run to the edges instead of leaving a gap.
        const halfWide = wide / scale / 2, halfHigh = high / scale / 2;
        if (halfHigh * 2 <= H) y = Math.min(H - halfHigh, Math.max(halfHigh, y));
        if (halfWide * 2 <= W) {
          if (!beside || !boxOnLeft) x = Math.max(halfWide, x);
          if (!beside || boxOnLeft) x = Math.min(W - halfWide, x);
        }
        return [x, y, wide / scale];
      };
      const [x, y, across] = travel(aim(from), aim(to), t);
      const scale = wide / across;

      pen.setTransform(dots, 0, 0, dots, 0, 0);
      pen.clearRect(0, 0, wide, high);
      pen.imageSmoothingQuality = 'high';
      const place = [wide / 2 - x * scale, high / 2 - y * scale, W * scale, H * scale];
      pen.globalAlpha = 1;
      pen.drawImage(ready(from.src), ...place);
      if (to.src !== from.src && t > 0) {
        pen.globalAlpha = t;
        pen.drawImage(ready(to.src), ...place);
        pen.globalAlpha = 1;
      }

      // Gray out the rest once the view has arrived; clear it before moving on.
      const near = along < .5 ? from : to;
      const fade = Math.min(1, Math.max(0, (HOLD - Math.min(along, 1 - along)) / FADE));
      if (near.lit.length && fade > 0) highlight(near.lit, place, fade, dots);
    }

    function highlight(spots, [x, y, w, h], fade, dots) {
      const wanted = JSON.stringify([spots, x, y, w, canvas.width, canvas.height]);
      if (wanted !== sheetFor) cutSheet(spots, [x, y, w, h], dots);
      sheetFor = wanted;

      pen.save();
      pen.beginPath();
      pen.rect(x, y, w, h);
      pen.clip();
      pen.setTransform(1, 0, 0, 1, 0, 0);
      pen.globalAlpha = fade;
      pen.globalCompositeOperation = 'saturation'; // take the color out...
      pen.drawImage(sheet, 0, 0);
      pen.globalAlpha = fade * .42; // ...then dim a little
      pen.globalCompositeOperation = 'source-over';
      pen.drawImage(sheet, 0, 0);
      pen.restore();
    }

    function cutSheet(spots, [x, y, w, h], dots) {
      sheet.width = canvas.width; // setting the size also clears it
      sheet.height = canvas.height;
      cut.fillStyle = '#18191b';
      cut.fillRect(0, 0, sheet.width, sheet.height);
      cut.globalCompositeOperation = 'destination-out';
      // Draw each spot off the sheet and let only its blurred shadow land on it.
      const aside = sheet.width * 3;
      cut.shadowColor = '#000';
      cut.shadowBlur = Math.min(sheet.width, sheet.height) * .06;
      cut.shadowOffsetX = aside;
      cut.fillStyle = '#000';
      spots.forEach(([left, top, width, height]) => cut.fillRect(
        (x + left / 100 * w) * dots - aside, (y + top / 100 * h) * dots, width / 100 * w * dots, height / 100 * h * dots
      ));
    }

    tour.classList.add('pan-zoom--moving');
    first.addEventListener('load', queue);
    addEventListener('scroll', queue, { passive: true });
    addEventListener('resize', queue);
    lessMotion.addEventListener('change', queue);
    new ResizeObserver(queue).observe(stage);
    queue();
  }

  window.startPanZoom = start; // for the area finder's preview
  document.querySelectorAll('.pan-zoom').forEach(start);
})();

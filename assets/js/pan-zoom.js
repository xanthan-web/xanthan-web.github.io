/* Moves the view around a picture as text boxes scroll past it.
   Used by _includes/scrollybox/pan-zoom.html, which explains the options.
   slides.js borrows the drawing. */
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

  const numbers = words => words.trim().split(/\s+/).map(Number);
  const spots = words => (words || '').split(',').filter(spot => spot.trim()).map(numbers);

  // Draws a picture, or the way from one view to the next, on a canvas.
  // Scrolling moves it here; buttons move it in slides.js.
  // A view is { src, area, lit, fill }: fill covers the canvas edge to edge.
  function painter(canvas, queue) {
    const pen = canvas.getContext('2d');
    // A see-through gray sheet with soft-edged holes, laid over the picture.
    const sheet = document.createElement('canvas');
    const cut = sheet.getContext('2d');
    let sheetFor = '';
    const pictures = {};

    function load(src) {
      if (src in pictures) return;
      const picture = new Image();
      picture.onload = queue;
      picture.src = src;
      pictures[src] = picture;
    }
    const ready = src => {
      load(src);
      return pictures[src].complete && pictures[src].naturalWidth ? pictures[src] : null;
    };

    // Where to stand: the point of the picture at the center of the canvas, and
    // how much of the picture the canvas shows across. The room is the part of
    // the canvas the text leaves open, from start to end.
    function aim(view, picture, { start, end }, wide, high) {
      const W = picture.naturalWidth, H = picture.naturalHeight;
      const [left, top, width, height] = view.area;
      const margin = Math.min(wide, high) * .04;
      if (view.fill) {
        const scale = Math.max(wide / W, high / H);
        return [W / 2, H / 2, wide / scale];
      }
      const scale = Math.min((end - start - margin * 2) / (width / 100 * W), (high - margin * 2) / (height / 100 * H));
      let x = (left + width / 2) / 100 * W + (wide - start - end) / 2 / scale;
      let y = (top + height / 2) / 100 * H;
      // In a close-up, let the picture run to the edges instead of leaving a gap.
      const halfWide = wide / scale / 2, halfHigh = high / scale / 2;
      if (halfHigh * 2 <= H) y = Math.min(H - halfHigh, Math.max(halfHigh, y));
      if (halfWide * 2 <= W) {
        if (start === 0) x = Math.max(halfWide, x);
        if (end === wide) x = Math.min(W - halfWide, x);
      }
      return [x, y, wide / scale];
    }

    // along runs from 0, at the first view, to 1, at the second.
    function draw(from, to, along, fromRoom, toRoom) {
      const wide = canvas.clientWidth, high = canvas.clientHeight;
      if (!wide || !high) return; // hidden, or a preview that has closed
      const dots = Math.min(devicePixelRatio || 1, 2);
      if (canvas.width !== Math.round(wide * dots) || canvas.height !== Math.round(high * dots)) {
        canvas.width = Math.round(wide * dots);
        canvas.height = Math.round(high * dots);
      }
      const one = ready(from.src), two = ready(to.src);
      pen.setTransform(dots, 0, 0, dots, 0, 0);
      pen.clearRect(0, 0, wide, high);
      if (!one && !two) return;
      pen.imageSmoothingQuality = 'high';

      let t = Math.min(1, Math.max(0, (along - HOLD) / (1 - 2 * HOLD)));
      t = lessMotion.matches ? Math.round(t) : t * t * (3 - 2 * t);
      const place = ([x, y, across], picture) => {
        const scale = wide / across;
        return [wide / 2 - x * scale, high / 2 - y * scale, picture.naturalWidth * scale, picture.naturalHeight * scale];
      };
      const show = (picture, at, strength) => {
        pen.globalAlpha = strength;
        pen.drawImage(picture, ...at);
        pen.globalAlpha = 1;
      };

      const near = along < .5 ? from : to;
      let at;
      if (one && two && one.naturalWidth === two.naturalWidth && one.naturalHeight === two.naturalHeight && (from.src === to.src || !from.fill && !to.fill)) {
        // One picture, or two that line up: travel, fading between them if need be.
        at = place(travel(aim(from, one, fromRoom, wide, high), aim(to, two, toRoom, wide, high), t), one);
        show(one, at, 1);
        if (two !== one && t > 0) show(two, at, t);
      } else {
        // Different pictures: each keeps its own view while one gives way.
        const first = one && place(aim(from, one, fromRoom, wide, high), one);
        const second = two && place(aim(to, two, toRoom, wide, high), two);
        if (first && t < 1) show(one, first, 1 - t);
        if (second && t > 0) show(two, second, t);
        at = near === from ? first || second : second;
      }

      // Gray out the rest once the view has arrived; clear it before moving on.
      const fade = Math.min(1, Math.max(0, (HOLD - Math.min(along, 1 - along)) / FADE));
      if (at && near.lit.length && fade > 0) highlight(near.lit, at, fade, dots);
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

    return { draw, load };
  }

  function start(tour) {
    const stage = tour.querySelector('.pan-zoom__stage');
    const first = stage.querySelector('img');
    const steps = [...tour.querySelectorAll('.pan-zoom__step')].map(el => ({
      box: el.querySelector('.bg-text-box'),
      area: numbers(el.dataset.area),
      left: el.dataset.side === 'left',
      lit: spots(el.dataset.highlight),
      src: el.dataset.image || first.src
    }));
    if (!steps.length) return;

    let queued = false;
    const queue = () => {
      if (queued) return;
      queued = true;
      requestAnimationFrame(() => { queued = false; draw(); });
    };
    const paint = painter(stage.querySelector('canvas'), queue);
    steps.forEach(step => paint.load(step.src));

    function draw() {
      if (!tour.isConnected) return; // the area finder replaces its preview
      const view = stage.getBoundingClientRect();
      if (view.bottom < 0 || view.top > innerHeight) return;

      // On a wide screen the text box sits beside the open part of the stage.
      // On a phone the picture has the whole stage and the boxes pass below it.
      const boxes = steps.map(step => step.box.getBoundingClientRect());
      const beside = boxes[0].width < view.width * .5;
      const room = i => ({
        start: beside && steps[i].left ? boxes[i].right - view.left : 0,
        end: beside && !steps[i].left ? boxes[i].left - view.left : view.width
      });

      // Hold still while a box is in the middle; travel while it leaves.
      const middle = beside ? view.top + view.height / 2 : (view.bottom + innerHeight) / 2;
      const centers = boxes.map(box => box.top + box.height / 2);
      let i = 0;
      while (i < steps.length - 1 && centers[i + 1] <= middle) i++;
      const next = Math.min(i + 1, steps.length - 1);
      const along = next === i ? 0 : Math.min(1, Math.max(0, (middle - centers[i]) / (centers[next] - centers[i])));
      paint.draw(steps[i], steps[next], along, room(i), room(next));
    }

    tour.classList.add('pan-zoom--moving');
    addEventListener('scroll', queue, { passive: true });
    addEventListener('resize', queue);
    lessMotion.addEventListener('change', queue);
    new ResizeObserver(queue).observe(stage);
    queue();
  }

  window.panZoom = { start, painter, numbers, spots, lessMotion }; // for the area finder's preview, and slides.js
  document.querySelectorAll('.pan-zoom').forEach(start);
})();

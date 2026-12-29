/* Turns the slides in _includes/scrollstory/slides.html one at a time.
   The drawing, and the way from one view to the next, are in pan-zoom.js. */
(() => {
  if (window.slidesReady || !window.panZoom) return;
  window.slidesReady = true;
  const { painter, numbers, spots, lessMotion } = window.panZoom;

  // pan-zoom.js holds the view still for the first and last part of the way.
  // Start just as the gray begins to lift, and stop once it has settled.
  const LEAVE = .24, ARRIVE = .76, TIME = 1500;

  function start(show) {
    const stage = show.querySelector('.slides__stage');
    const bar = show.querySelector('.slides__bar');
    const button = name => bar.querySelector(`[data-slides="${name}"]`);
    const slides = [...show.querySelectorAll('.slides__slide')].map(el => ({
      el,
      card: el.querySelector('.slides__card'),
      src: el.querySelector('img').src,
      area: el.dataset.area ? numbers(el.dataset.area) : [0, 0, 100, 100],
      lit: spots(el.dataset.highlight),
      left: el.dataset.side === 'left',
      fill: 'fill' in el.dataset
    }));

    let here = 0, before = 0, began = 0, queued = false;
    const queue = () => {
      if (queued) return;
      queued = true;
      requestAnimationFrame(now => { queued = false; draw(now); });
    };
    const paint = painter(stage.querySelector('canvas'), queue);

    // The part of the stage the words leave open.
    function room(slide) {
      const view = stage.getBoundingClientRect();
      const card = slide.card && slide.card.getBoundingClientRect();
      if (!card || slide.fill || card.width > view.width * .5) return { start: 0, end: view.width };
      return slide.left ? { start: card.right - view.left, end: view.width } : { start: 0, end: card.left - view.left };
    }

    function draw(now) {
      if (!show.isConnected) return;
      const done = began ? Math.min(1, (now - began) / (lessMotion.matches ? 1 : TIME)) : 1;
      const from = slides[done < 1 ? before : here], to = slides[here];
      paint.draw(from, to, done < 1 ? LEAVE + (ARRIVE - LEAVE) * Math.max(0, done) : 0, room(from), room(to));
      if (done < 1) queue(); else began = 0;
    }

    function go(to, still) {
      to = Math.min(slides.length - 1, Math.max(0, to));
      if (to === here && !still) return;
      before = here;
      here = to;
      began = still ? 0 : performance.now();
      show.style.setProperty('--slides-wait', still || lessMotion.matches ? '0s' : '.8s');
      show.classList.toggle('slides--wordless', !slides[here].card);
      slides.forEach(({ el }, i) => el.classList.toggle('slides__slide--here', i === here));
      [here, here + 1, here - 1].forEach(i => { if (slides[i]) paint.load(slides[i].src); });
      bar.querySelector('.slides__count').textContent = `${here + 1} of ${slides.length}`;
      button('back').setAttribute('aria-disabled', here === 0);
      button('next').setAttribute('aria-disabled', here === slides.length - 1);
      // Put the slide in the address, so it can be linked to. Not possible in a preview.
      if (!still) try { history.replaceState(history.state, '', '#' + slides[here].el.id); } catch { /* fine without */ }
      queue();
    }

    button('back').addEventListener('click', () => go(here - 1));
    button('next').addEventListener('click', () => go(here + 1));

    // Arrow keys work whenever the slides fill most of the window.
    addEventListener('keydown', event => {
      if (event.altKey || event.ctrlKey || event.metaKey || event.shiftKey || event.defaultPrevented) return;
      const by = { ArrowRight: 1, ArrowLeft: -1 }[event.key];
      if (!by || !show.isConnected || /^(INPUT|TEXTAREA|SELECT)$/.test(event.target.tagName) || event.target.isContentEditable) return;
      const { top, bottom } = show.getBoundingClientRect();
      if (Math.min(bottom, innerHeight) - Math.max(top, 0) < innerHeight * .6) return;
      event.preventDefault();
      go(here + by);
    });

    let touch = null;
    show.addEventListener('touchstart', event => {
      touch = event.touches.length === 1 ? [event.touches[0].clientX, event.touches[0].clientY] : null;
    }, { passive: true });
    show.addEventListener('touchend', event => {
      if (!touch) return;
      const across = event.changedTouches[0].clientX - touch[0], down = event.changedTouches[0].clientY - touch[1];
      touch = null;
      if (Math.abs(across) > 45 && Math.abs(across) > Math.abs(down) * 1.5) go(here + (across < 0 ? 1 : -1));
    }, { passive: true });

    const full = button('full');
    full.hidden = !document.fullscreenEnabled;
    full.addEventListener('click', () => {
      const change = document.fullscreenElement ? document.exitFullscreen() : show.requestFullscreen();
      change.catch(() => { full.hidden = true; });
    });
    document.addEventListener('fullscreenchange', () => full.setAttribute('aria-pressed', document.fullscreenElement === show));

    const linked = () => slides.findIndex(({ el }) => el.id && '#' + el.id === location.hash);
    addEventListener('hashchange', () => { if (linked() >= 0) { go(linked()); show.scrollIntoView(); } });

    show.classList.add('slides--moving');
    bar.hidden = false;
    new ResizeObserver(queue).observe(stage);
    lessMotion.addEventListener('change', queue);
    go(Math.max(0, linked()), true);
    if (linked() >= 0) show.scrollIntoView();
  }

  document.querySelectorAll('.slides').forEach(start);
})();

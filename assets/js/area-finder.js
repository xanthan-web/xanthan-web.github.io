/* The Area Finder, docs/scrollstories/area-finder.md: draw boxes on a picture, get the lines for
   _includes/scrollybox/pan-zoom.html. The picture never leaves the browser.
   The preview runs the real assets/js/pan-zoom.js. */
(() => {
  const $ = name => document.getElementById('finder-' + name);
  const finder = document.getElementById('finder');
  if (!finder) return;
  finder.hidden = false;

  const newStop = () => ({ area: [0, 0, 100, 100], lit: [], left: false, sideChosen: false, label: '', text: '', image: '', imageUrl: '', rest: {} });
  let stops = [newStop()];
  let now = 0;            // the stop being edited
  let mode = 'area';      // what dragging does: 'area' or 'lit'
  let picture = { url: '', path: '' };
  let listName = 'tour';  // what the list of stops is called in the text file
  let unsaved = false;
  let sampling = false;   // showing the library tour, not yet changed

  const image = $('image'), frame = $('frame');
  const say = message => { $('message').textContent = message; };
  const tidy = n => Math.round(n * 10) / 10;
  const write = box => box.map(tidy).join(' ');

  // Turn "9 55 33 22" into four usable numbers, or null.
  function read(words) {
    const box = words.trim().split(/\s+/).map(Number);
    const [left, top, width, height] = box;
    const fits = box.length === 4 && box.every(n => n >= 0) && width > 0 && height > 0
      && left + width <= 100.05 && top + height <= 100.05;
    return fits ? box : null;
  }

  /* ---------- Opening a picture ---------- */

  function open(url, path, whenReady) {
    const test = new Image();
    test.onload = () => {
      if (picture.url.startsWith('blob:')) URL.revokeObjectURL(picture.url);
      picture = { url, path };
      image.src = url;
      $('preview').replaceChildren();
      $('work').hidden = false;
      say(test.naturalWidth < 2500
        ? `This picture is ${test.naturalWidth.toLocaleString()} pixels wide, so close-ups may look soft. Use a larger scan if you have one.`
        : '');
      whenReady();
      show();
    };
    test.onerror = () => {
      if (url.startsWith('blob:')) URL.revokeObjectURL(url);
      say('Your browser can’t open that file. Try a JPG, PNG, or WebP.');
    };
    test.src = url;
  }

  $('file').addEventListener('change', event => {
    const file = event.target.files[0];
    if (file) open(URL.createObjectURL(file), 'images/' + file.name, () => {
      if (!sampling) return; // keep stops someone has worked on
      stops = [newStop()];
      now = 0;
      $('alt').value = '';
      sampling = false;
    });
  });

  const mayReplace = () => !unsaved || confirm('Replace the stops you’ve been working on?');

  function use(newStops, name = 'tour') {
    stops = newStops;
    listName = name;
    now = 0;
    mode = 'area';
    unsaved = sampling = false;
  }

  /* ---------- Revising: from a published page ---------- */

  // Turn a text box back into the Markdown someone would have typed.
  function markdown(node) {
    if (node.nodeType === Node.TEXT_NODE) return node.data.replace(/\s+/g, ' ').replace(/[*_`[\]\\]/g, '\\$&');
    if (node.nodeType !== Node.ELEMENT_NODE) return '';
    const inside = () => [...node.childNodes].map(markdown).join('');
    const items = mark => [...node.children].map((item, i) => mark(i) + markdown(item).trim()).join('\n') + '\n\n';
    switch (node.localName) {
      case 'p': return inside().trim() + '\n\n';
      case 'li': return [...node.childNodes].map(child => /^[uo]l$/.test(child.localName)
        ? '\n' + markdown(child).trim().replace(/^/gm, '   ') // a list within a list
        : markdown(child)).join('').replace(/ +\n/g, '\n');
      case 'em': return `*${inside()}*`;
      case 'strong': return `**${inside()}**`;
      case 'a': return `[${inside()}](${node.getAttribute('href')})`;
      case 'ul': return items(() => '- ');
      case 'ol': return items(i => `${i + 1}. `);
      default: return node.outerHTML; // Markdown accepts HTML as it is
    }
  }

  function stopFrom(el, base) {
    const { area, side, highlight = '', image: second, path } = el.dataset;
    const box = el.querySelector('.bg-text-box');
    const label = box.querySelector('.pan-zoom__label');
    if (label) label.remove();
    return {
      ...newStop(),
      area: read(area) || [0, 0, 100, 100],
      lit: highlight.split(',').map(read).filter(Boolean),
      left: side === 'left', sideChosen: true,
      label: label ? label.textContent.trim() : '',
      text: [...box.childNodes].filter(node => node.localName || node.data.trim()).map(markdown).join('').trim(),
      image: second ? path || pathFrom(second, base) : '',
      imageUrl: second ? new URL(second, base).href : ''
    };
  }

  // Pages built before the include recorded its paths: work them out.
  function pathFrom(src, base) {
    const url = new URL(src, base), folder = new URL('.', base);
    return url.href.startsWith(folder.href) ? url.href.slice(folder.href.length) : url.href;
  }

  async function openPage(address, isSample) {
    $('tours').replaceChildren();
    let url;
    try {
      url = new URL(/^(https?:)?\//.test(address) ? address : 'https://' + address, location.href);
    } catch {
      return say('That doesn’t look like a web address.');
    }
    say('Opening the page…');
    let reply, words;
    try {
      reply = await fetch(url, { cache: 'no-cache' });
      words = await reply.text();
    } catch {
      return say('That site won’t let this page read it, or the address is wrong. You can paste the stops from your text file instead.');
    }
    if (!reply.ok) return say(`There’s no page at that address (error ${reply.status}).`);

    const page = new DOMParser().parseFromString(words, 'text/html'); // its scripts don't run
    const tours = [...page.querySelectorAll('.pan-zoom')].filter(tour => tour.querySelector('.pan-zoom__stage img') && tour.querySelector('.pan-zoom__step'));
    if (!tours.length) return say('That page doesn’t have a pan-and-zoom tour on it.');

    const pick = tour => {
      const whole = tour.querySelector('.pan-zoom__stage img');
      const src = whole.getAttribute('src');
      open(new URL(src, reply.url).href, whole.dataset.path || pathFrom(src, reply.url), () => {
        use([...tour.querySelectorAll('.pan-zoom__step')].map(step => stopFrom(step.cloneNode(true), reply.url)));
        $('alt').value = whole.alt;
        $('file').value = '';
        sampling = isSample;
        if (!isSample) say('This is the published version. If you’ve changed your text file since then, paste its stops instead.');
      });
    };
    if (tours.length === 1) return pick(tours[0]);
    say(`That page has ${tours.length} tours. Which one?`);
    $('tours').replaceChildren(...tours.map((tour, i) => {
      const button = document.createElement('button');
      const label = tour.querySelector('.pan-zoom__label');
      button.type = 'button';
      button.textContent = `${i + 1}. ${label ? label.textContent.trim() : 'Untitled'}`;
      button.addEventListener('click', () => { if (mayReplace()) pick(tour); });
      return button;
    }));
  }

  $('page-form').addEventListener('submit', event => {
    event.preventDefault();
    const address = $('page').value.trim();
    if (address && mayReplace()) openPage(address, false);
  });
  $('sample').addEventListener('click', event => {
    if (mayReplace()) openPage(event.currentTarget.dataset.page, true);
  });

  /* ---------- Revising: from the text file ---------- */

  // Reads the small part of YAML that a list of stops uses, and stops with
  // a line number at anything else, so that nothing goes missing quietly.
  function readStops(words) {
    const lines = words.replace(/\r/g, '').replace(/\t/g, '  ').split('\n');
    const fail = at => { throw new Error(`Line ${at + 1} isn’t something this page can read: “${lines[at].trim().slice(0, 60)}”`); };
    const indent = line => line.length - line.trimStart().length;
    const skip = line => !line.trim() || line.trim().startsWith('#');

    // Find the list: the first "- area:" and the name above it.
    let at = lines.findIndex(line => /^\s*- +[\w-]+:/.test(line) && /^\s*- +(area|label|text|highlight|side|image):/.test(line));
    if (at < 0) throw new Error('There aren’t any stops in that. Each one starts with a dash, like “- area: "0 0 100 100"”.');
    const dash = indent(lines[at]);
    const above = lines.slice(0, at).reverse().find(line => !skip(line));
    const name = above && /^\s*([\w-]+):\s*$/.exec(above);

    const found = [];
    let inner = 0;
    while (at < lines.length) {
      const line = lines[at];
      if (skip(line)) { at++; continue; }
      const starts = /^(\s*- +)\S/.exec(line);
      if (starts && indent(line) === dash) {
        found.push({});
        inner = starts[1].length;
      } else if (indent(line) <= dash) break; // the next setting, or the end
      else if (indent(line) !== inner) fail(at);

      const setting = /^([\w-]+):(?:\s+(.*))?$/.exec(line.slice(inner));
      if (!setting) fail(at);
      const [, key, first = ''] = setting;
      const start = at++;
      const more = [];
      while (at < lines.length && (!lines[at].trim() || indent(lines[at]) > inner)) more.push(lines[at++]);
      const stop = found[found.length - 1];
      if (key in stop) fail(start);
      const value = readValue(first.trim(), more);
      if (value === null) fail(start);
      stop[key] = value;
    }
    return { name: name ? name[1] : 'tour', found };
  }

  function readValue(first, more) {
    const block = /^([|>])[+-]?\s*(#.*)?$/.exec(first);
    if (block) {
      const depth = Math.min(...more.filter(line => line.trim()).map(line => line.length - line.trimStart().length));
      const body = more.map(line => line.slice(depth).trimEnd()).join('\n').trim();
      return block[1] === '|' ? body : body.replace(/([^\n])\n(?!\n)/g, '$1 ').replace(/\n\n/g, '\n').replace(/\n+/g, '\n');
    }
    const whole = [first, ...more].map(line => line.trim()).join('\n').trim()
      .replace(/\n+/g, breaks => breaks.length === 1 ? ' ' : '\n'.repeat(breaks.length - 1));
    if (whole[0] === '"') {
      const quoted = /^("(?:[^"\\]|\\[^])*")\s*(#.*)?$/.exec(whole);
      try { return JSON.parse(quoted[1].replace(/\n/g, '\\n')); } catch { return null; }
    }
    if (whole[0] === "'") {
      const quoted = /^'((?:[^']|'')*)'\s*(#.*)?$/.exec(whole);
      return quoted && quoted[1].replace(/''/g, "'");
    }
    if (/^[[\]{}&*!|>%@`]/.test(whole) || /:(\s|$)/.test(whole)) return null;
    return whole.replace(/(^|\s)#.*$/, '').trim();
  }

  function stopFromText(given, i) {
    const { area = '0 0 100 100', highlight = '', side = '', label = '', text = '', image: second = '', ...rest } = given;
    const box = read(area);
    const spots = highlight === 'true' ? [box] : ['', 'false'].includes(highlight) ? [] : highlight.split(',').map(read);
    if (!box || spots.includes(null)) throw new Error(`The numbers in stop ${i + 1} don’t add up to a box inside the picture.`);
    return { ...newStop(), area: box, lit: spots, left: side === 'left', sideChosen: true, label, text, image: second, rest };
  }

  $('paste').addEventListener('click', () => {
    let list, ready;
    try {
      list = readStops($('pasted').value);
      ready = list.found.map(stopFromText);
    } catch (problem) {
      return say(problem.message);
    }
    if (!mayReplace()) return;
    use(ready, list.name);
    $('preview').replaceChildren();
    const count = `${stops.length} ${stops.length === 1 ? 'stop' : 'stops'}`;
    if (picture.url) { say(`Here ${stops.length === 1 ? 'is' : 'are'} your ${count}, on the picture that was already open.`); show(); }
    else say(`Found ${count}. Now choose the picture they go with.`);
  });

  /* ---------- Showing the current stop ---------- */

  function place(box, kind) {
    const el = document.createElement('div');
    el.className = 'finder__box finder__box--' + kind;
    ['left', 'top', 'width', 'height'].forEach((side, i) => { el.style[side] = box[i] + '%'; });
    return el;
  }

  function showBoxes(draft) {
    const stop = stops[now];
    const area = draft && mode === 'area' ? draft : stop.area;
    const lit = draft && mode === 'lit' ? [...stop.lit, draft] : stop.lit;
    $('boxes').replaceChildren(place(area, 'area'), ...lit.map(spot => place(spot, 'lit')));
  }

  function showStops() {
    const buttons = stops.map((stop, i) => {
      const button = document.createElement('button');
      button.type = 'button';
      button.textContent = `${i + 1}. ${stop.label.trim() || 'Untitled'}`;
      button.setAttribute('aria-pressed', i === now);
      button.addEventListener('click', () => { now = i; show(); $('stops').children[i].focus(); });
      return button;
    });
    const add = document.createElement('button');
    add.type = 'button';
    add.className = 'finder__add';
    add.textContent = '+ Add a stop';
    add.addEventListener('click', () => {
      stops.splice(now + 1, 0, newStop());
      now++;
      mode = 'area';
      changed();
      show();
      $('label').focus({ preventScroll: true });
    });
    $('stops').replaceChildren(...buttons, add);
  }

  function showNumbers() {
    const stop = stops[now];
    $('area').value = write(stop.area);
    $('lit').value = stop.lit.map(write).join(', ');
    $('area').removeAttribute('aria-invalid');
    $('lit').removeAttribute('aria-invalid');
    $('left').checked = stop.left;
    $('clear').disabled = !stop.lit.length;
  }

  function showMode() {
    ['area', 'lit'].forEach(kind => {
      $('mode-' + kind).setAttribute('aria-pressed', mode === kind);
      $(kind).classList.toggle('finder__drawing', mode === kind);
    });
    $('hint').textContent = mode === 'area'
      ? 'The view is how far the tour zooms in. Drag a box to set it. Drag again to replace it.'
      : 'A highlight stays bright while the rest of the view goes gray. Drag a box to add one. Drag again to add another.';
  }

  function show() {
    const stop = stops[now];
    $('label').value = stop.label;
    $('text').value = stop.text;
    $('earlier').disabled = now === 0;
    $('later').disabled = now === stops.length - 1;
    $('remove').disabled = stops.length === 1;
    showMode();
    $('second').hidden = !stop.image;
    $('second').textContent = `At this stop the tour fades to another picture, ${stop.image}. That line stays as it is. Change it in your text file.`;
    showStops();
    showNumbers();
    showBoxes();
    showLines();
  }

  const changed = () => { unsaved = true; sampling = false; };

  /* ---------- Drawing ---------- */

  let from = null;
  const spot = event => {
    const edge = frame.getBoundingClientRect();
    const share = (at, start, size) => Math.min(100, Math.max(0, (at - start) / size * 100));
    return [share(event.clientX, edge.left, edge.width), share(event.clientY, edge.top, edge.height)];
  };
  const between = ([x0, y0], [x1, y1]) =>
    [Math.min(x0, x1), Math.min(y0, y1), Math.abs(x1 - x0), Math.abs(y1 - y0)].map(tidy);

  frame.addEventListener('pointerdown', event => {
    if (event.button || !event.isPrimary) return;
    event.preventDefault();
    frame.setPointerCapture(event.pointerId);
    from = spot(event);
  });
  frame.addEventListener('pointermove', event => {
    if (from && event.isPrimary) showBoxes(between(from, spot(event)));
  });
  frame.addEventListener('pointerup', event => {
    if (!from || !event.isPrimary) return;
    const box = between(from, spot(event));
    from = null;
    if (box[2] >= 1 && box[3] >= 1) { // ignore a stray click
      const stop = stops[now];
      if (mode === 'lit') stop.lit.push(box);
      else {
        stop.area = box;
        // A detail near the right edge reads better with the text on the left.
        if (!stop.sideChosen) stop.left = box[2] < 90 && box[0] + box[2] / 2 > 60;
      }
      changed();
    }
    show();
  });
  frame.addEventListener('pointercancel', () => { from = null; showBoxes(); });

  /* ---------- The form ---------- */

  // Choosing a button or its number field decides what the next drag draws.
  ['area', 'lit'].forEach(kind => {
    const choose = () => { mode = kind; showMode(); };
    $('mode-' + kind).addEventListener('click', choose);
    $(kind).addEventListener('focus', choose);
  });

  $('label').addEventListener('input', event => { stops[now].label = event.target.value; changed(); showStops(); showLines(); });
  $('text').addEventListener('input', event => { stops[now].text = event.target.value; changed(); showLines(); });
  $('left').addEventListener('change', event => {
    Object.assign(stops[now], { left: event.target.checked, sideChosen: true });
    changed();
    showLines();
  });
  $('alt').addEventListener('input', () => { changed(); showLines(); });

  $('area').addEventListener('input', event => {
    const box = read(event.target.value);
    event.target.setAttribute('aria-invalid', !box);
    if (!box) return;
    stops[now].area = box;
    changed(); showBoxes(); showLines();
  });
  $('lit').addEventListener('input', event => {
    const spots = event.target.value.split(',').filter(words => words.trim()).map(read);
    event.target.setAttribute('aria-invalid', spots.includes(null));
    if (spots.includes(null)) return;
    stops[now].lit = spots;
    $('clear').disabled = !spots.length;
    changed(); showBoxes(); showLines();
  });

  $('clear').addEventListener('click', () => { stops[now].lit = []; changed(); show(); });
  $('remove').addEventListener('click', () => {
    stops.splice(now, 1);
    now = Math.min(now, stops.length - 1);
    changed(); show();
  });
  const move = by => {
    const [stop] = stops.splice(now, 1);
    now += by;
    stops.splice(now, 0, stop);
    changed(); show();
  };
  $('earlier').addEventListener('click', () => move(-1));
  $('later').addEventListener('click', () => move(1));

  /* ---------- The lines to copy ---------- */

  // A quoted string is safe whatever it contains. Paragraphs get a block.
  function yamlText(words) {
    const clean = words.replace(/\r/g, '').trim();
    if (!clean.includes('\n')) return JSON.stringify(clean);
    return '|\n' + clean.split('\n').map(line => line.trim() && '      ' + line.trimEnd()).join('\n');
  }

  function showLines() {
    $('yaml').textContent = listName + ':\n' + stops.map(stop => [
      `  - area: "${write(stop.area)}"`,
      stop.left && '    side: left',
      stop.lit.length && `    highlight: "${stop.lit.map(write).join(', ')}"`,
      stop.image && `    image: ${JSON.stringify(stop.image)}`,
      ...Object.entries(stop.rest).map(([key, value]) => `    ${key}: ${JSON.stringify(value)}`),
      stop.label.trim() && `    label: ${JSON.stringify(stop.label.trim())}`,
      `    text: ${yamlText(stop.text)}`
    ].filter(Boolean).join('\n')).join('\n');

    const alt = $('alt').value.trim().replace(/\s+/g, ' ').replace(/"([^"]*)"/g, '“$1”').replace(/"/g, '”');
    $('include').textContent = '{% include scrollybox/pan-zoom.html\n'
      + `  image-path="${picture.path}"\n  alt-text="${alt}"\n  steps=page.${listName}\n%}`;
  }

  finder.querySelectorAll('[data-copy]').forEach(button => button.addEventListener('click', async () => {
    const lines = document.getElementById(button.dataset.copy);
    try {
      await navigator.clipboard.writeText(lines.textContent + '\n');
      button.textContent = 'Copied';
      if (button.dataset.copy === 'finder-yaml') unsaved = false;
    } catch {
      getSelection().selectAllChildren(lines);
      button.textContent = 'Selected: now copy';
    }
    setTimeout(() => { button.textContent = 'Copy'; }, 2500);
  }));

  addEventListener('beforeunload', event => { if (unsaved) event.preventDefault(); });

  /* ---------- The preview: the same markup the include writes ---------- */

  function make(tag, className, ...children) {
    const el = document.createElement(tag);
    el.className = className;
    el.append(...children);
    return el;
  }

  // Show the usual italics, bold, and links. The finished page does the rest.
  function typed(words) {
    return words.split(/(\*\*[^*]+\*\*|\*[^*]+\*|\[[^\]]+\]\([^)\s]+\))/).map(part => {
      const link = /^\[(.+)\]\(.+\)$/.exec(part);
      if (link) return make('u', '', link[1]); // looks like a link, goes nowhere
      if (/^\*\*.+\*\*$/.test(part)) return make('strong', '', part.slice(2, -2));
      if (/^\*.+\*$/.test(part)) return make('em', '', part.slice(1, -1));
      return part.replace(/\\([*_`[\]\\])/g, '$1');
    });
  }

  $('try').addEventListener('click', () => {
    const whole = make('img', '');
    whole.alt = $('alt').value;
    whole.src = picture.url;
    const steps = stops.map(stop => {
      const words = stop.text.trim().split(/\n\s*\n/).map(words => make('p', '', ...typed(words)));
      if (stop.label.trim()) words.unshift(make('p', 'pan-zoom__label', stop.label.trim()));
      const step = make('div', 'pan-zoom__step', make('div', 'bg-text-box', ...words));
      step.dataset.area = write(stop.area);
      step.dataset.image = stop.imageUrl;
      if (stop.left) step.dataset.side = 'left';
      if (stop.lit.length) step.dataset.highlight = stop.lit.map(write).join(', ');
      return step;
    });
    const tour = make('div', 'pan-zoom',
      make('div', 'pan-zoom__stage', whole, document.createElement('canvas')),
      make('div', 'pan-zoom__steps', ...steps));
    const back = make('button', 'btn-secondary btn-sm', '↑ Back to the picture');
    back.type = 'button';
    back.addEventListener('click', () => { $('work').scrollIntoView(); $('try').focus({ preventScroll: true }); });
    $('preview').replaceChildren(tour, back);
    window.panZoom.start(tour);
    tour.scrollIntoView();
  });
})();

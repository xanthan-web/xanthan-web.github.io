/* SlideStory, slidestory/index.md. Writes a page for scrollstory/slides.html.

   Nothing here is needed by a finished story: it hands over an ordinary
   index.md and a folder of images. The preview is a real page of this site
   (slidestory/template) with the words and pictures swapped, so the markup
   always comes from the component itself. */
(() => {
  'use strict';
  const $ = id => document.getElementById(id);
  const builder = $('builder');
  if (!builder) return;
  builder.hidden = false;

  const LARGEST = 2400; // pixels on the longer edge
  const blank = () => ({
    title: '', pageTitle: '', author: '', header: '', layout: 'scrollstory',
    intro: '', closing: '',
    before: '', settings: [], options: [], // kept as found, not shown in the form
    scenes: []
  });
  // area: the part of the picture to show, or null for all of it. lit: highlights.
  const blankScene = () => ({ image: '', alt: '', heading: '', text: '', credit: '', area: null, lit: [], left: false, sideChosen: false, rest: {} });
  let story = blank();
  let pictures = new Map(); // file path in the story's folder -> { url, blob }
  let nameChosen = false;
  let here = -1;            // the scene last worked on
  let unsaved = false;      // changed since the last download

  const say = words => { $('b-message').textContent = words; };
  const plural = (n, one, many) => `${n} ${n === 1 ? one : many}`;
  const slug = words => words.normalize('NFKD').replace(/[\u0300-\u036f]/g, '').toLowerCase()
    .replace(/['’]/g, '').replace(/[^a-z0-9]+/g, '-').replace(/^-+|-+$/g, '');

  function make(tag, props = {}, ...children) {
    const el = document.createElement(tag);
    Object.entries(props).forEach(([key, value]) => {
      if (key in el) el[key] = value; else el.setAttribute(key, value);
    });
    el.append(...children);
    return el;
  }

  /* ---------- Pictures ---------- */

  // Give each file a safe name, and shrink photographs straight from a camera.
  async function takePicture(file) {
    let picture;
    try { picture = await createImageBitmap(file); } catch { return null; }
    let blob = file;
    let ending = (/\.(jpe?g|png|webp|gif|avif)$/i.exec(file.name) || ['.jpg'])[0].toLowerCase();
    const share = LARGEST / Math.max(picture.width, picture.height);
    if (share < 1 && ending !== '.gif') {
      const canvas = make('canvas', { width: Math.round(picture.width * share), height: Math.round(picture.height * share) });
      const pen = canvas.getContext('2d');
      pen.fillStyle = '#fff';
      pen.fillRect(0, 0, canvas.width, canvas.height);
      pen.imageSmoothingQuality = 'high';
      pen.drawImage(picture, 0, 0, canvas.width, canvas.height);
      const smaller = await new Promise(done => canvas.toBlob(done, 'image/jpeg', .86));
      if (smaller && smaller.size < file.size) { blob = smaller; ending = '.jpg'; }
    }
    picture.close();
    const base = slug(file.name.replace(/\.[^.]*$/, '')) || 'picture';
    let path = `images/${base}${ending}`;
    for (let n = 2; pictures.has(path); n++) path = `images/${base}-${n}${ending}`;
    pictures.set(path, { blob, url: URL.createObjectURL(blob) });
    return { path, shrunk: blob !== file };
  }

  async function addPictures(files) {
    say('Reading your pictures…');
    const failed = [];
    let shrunk = 0;
    const paths = [];
    for (const file of files) { // one at a time: large photographs use a lot of memory
      const taken = await takePicture(file);
      if (!taken) { failed.push(file.name); continue; }
      if (taken.shrunk) shrunk++;
      paths.push(taken.path);
    }
    say([
      shrunk && `Made ${plural(shrunk, 'large picture', 'large pictures')} smaller so the page loads quickly. Your originals haven’t changed.`,
      failed.length && `Your browser can’t open ${failed.join(', ')}. Try saving as JPG or PNG.`
    ].filter(Boolean).join('\n'));
    return paths;
  }

  $('b-pictures').addEventListener('change', async event => {
    const paths = await addPictures([...event.target.files]);
    event.target.value = '';
    if (!paths.length) return;
    paths.forEach(image => story.scenes.push({ ...blankScene(), image }));
    changed();
    show();
  });

  /* ---------- Showing the story ---------- */

  const fields = [...builder.querySelectorAll('[data-field]')];

  function show() {
    $('b-desk').hidden = $('b-new').hidden = !story.scenes.length;
    fields.forEach(field => { if (field.id !== 'b-header') field.value = story[field.dataset.field]; });
    showName();
    showScenes();
    showSource();
    $('b-todo').replaceChildren();
  }

  function showName() {
    if (!nameChosen) $('b-name').value = slug(story.title) || 'my-story';
  }

  function headerPath() {
    return story.header || (story.scenes[0] ? story.scenes[0].image : '');
  }

  function showScenes() {
    const used = [...new Set([...story.scenes.map(scene => scene.image), story.header].filter(Boolean))];
    $('b-header').replaceChildren(
      make('option', { value: '', textContent: 'The same as slide 2' }),
      ...used.map(path => make('option', { value: path, textContent: path.replace(/^images\//, '') })));
    $('b-header').value = story.header;

    $('b-scenes').replaceChildren(...story.scenes.map((scene, i) => {
      const field = (tag, key, label, note, props) => {
        const input = make(tag, { ...props, value: scene[key] });
        input.dataset.key = key;
        input.addEventListener('input', () => { scene[key] = input.value; changed(); showSource(); });
        return make('label', {}, label, note ? make('small', { textContent: ' ' + note }) : '', input);
      };
      const act = (words, off, does) => {
        const button = make('button', { type: 'button', textContent: words, disabled: off });
        button.addEventListener('click', () => { does(); changed(); show(); focusScene(here); });
        return button;
      };
      const move = by => () => { story.scenes.splice(i, 1); story.scenes.splice(i + by, 0, scene); here = i + by; };
      const swap = make('input', { type: 'file', accept: 'image/*' });
      swap.addEventListener('change', async () => {
        const [path] = await addPictures([...swap.files].slice(0, 1));
        if (path) { scene.image = path; changed(); show(); }
      });
      const zoom = make('button', { type: 'button', className: 'builder-small', textContent: scene.area ? 'Change the view' : 'Zoom in' });
      zoom.addEventListener('click', () => { here = i; openZoom(); });
      const card = make('li', { className: 'builder-scene' },
        make('div', {},
          make('p', { className: 'builder-number', textContent: `Slide ${i + 2}` }),
          make('div', { className: 'builder-frame builder-frame--small' }, make('img', { src: pictures.get(scene.image).url, alt: '' }), ...boxes(scene)),
          zoom, ' ',
          make('label', { className: 'builder-small builder-file' }, 'Change picture', swap)),
        make('div', {},
          field('input', 'heading', 'Heading', '(optional)', { type: 'text' }),
          field('textarea', 'text', 'What you want to say', '(optional)', { rows: 4 }),
          field('input', 'alt', 'What the picture shows', '(for readers who can’t see it)', { type: 'text' }),
          field('input', 'credit', 'Where the picture comes from', '(maker, title, date, collection)', { type: 'text' }),
          make('div', { className: 'builder-tools' },
            act('Move up', i === 0, move(-1)),
            act('Move down', i === story.scenes.length - 1, move(1)),
            act('Another look at this picture', false, () => {
              story.scenes.splice(i + 1, 0, { ...blankScene(), image: scene.image });
              here = i + 1;
            }),
            act('Remove', false, () => { story.scenes.splice(i, 1); here = Math.min(i, story.scenes.length - 1); }))));
      card.addEventListener('focusin', () => { here = i; markHere(); });
      return card;
    }));
  }

  function focusScene(i, key = 'heading') {
    const card = $('b-scenes').children[i];
    if (!card) return;
    card.querySelector(`[data-key="${key}"]`).focus();
    card.scrollIntoView({ block: 'nearest' });
  }

  /* ---------- Drafts ---------- */

  // Drafts stay in this browser, in a small database: one entry for each story,
  // and one for each of its pictures, so that typing never rewrites a photograph.
  const newDraft = () => ({ id: crypto.randomUUID(), saved: 0, kept: new Set() });
  let draft = newDraft();
  let pending = false; // changed since the last save
  let timer, saving = Promise.resolve(), opened;

  const answer = request => new Promise((yes, no) => {
    request.onsuccess = () => yes(request.result);
    request.onerror = () => no(request.error);
  });
  const database = () => opened = opened || new Promise((yes, no) => {
    const request = indexedDB.open('slidestory', 1);
    request.onupgradeneeded = () => {
      request.result.createObjectStore('stories', { keyPath: 'id' });
      request.result.createObjectStore('pictures'); // key: [story id, path]
    };
    request.onsuccess = () => yes(request.result);
    request.onerror = () => no(request.error);
  });
  async function records(mode, does) {
    const work = (await database()).transaction(['stories', 'pictures'], mode);
    const done = new Promise((yes, no) => { work.oncomplete = yes; work.onabort = () => no(work.error); });
    done.catch(() => {});
    const result = await does(work.objectStore('stories'), work.objectStore('pictures'));
    await done;
    return result;
  }

  async function store(mine) {
    const used = [...new Set([story.header, ...story.scenes.map(scene => scene.image)].filter(Boolean))];
    const kept = await records('readwrite', async (stories, images) => {
      const there = await answer(stories.get(mine.id));
      // Changed or deleted in another tab: keep this one as a story of its own.
      if ((there ? there.saved : 0) !== mine.saved) Object.assign(mine, newDraft());
      const held = used.filter(path => pictures.get(path).blob);
      held.forEach(path => { if (!mine.kept.has(path)) images.put(pictures.get(path).blob, [mine.id, path]); });
      mine.kept.forEach(path => { if (!held.includes(path)) images.delete([mine.id, path]); });
      const saved = Date.now();
      stories.put({
        id: mine.id, saved, story, name: nameChosen ? $('b-name').value : '',
        addresses: used.filter(path => !held.includes(path)).map(path => [path, pictures.get(path).url])
      });
      return { saved, kept: new Set(held) };
    });
    Object.assign(mine, kept);
  }

  function save() {
    clearTimeout(timer);
    return saving = saving.then(async () => {
      if (!pending || !story.scenes.length) return;
      pending = false;
      try {
        await store(draft);
        $('b-saved').textContent = 'Saved in this browser.';
      } catch {
        pending = true;
        $('b-saved').textContent = 'This browser couldn’t save a draft. Download the folder before you close the page.';
      }
    });
  }

  const changed = () => {
    unsaved = pending = true;
    clearTimeout(timer);
    timer = setTimeout(save, 600);
  };

  async function showDrafts() {
    let list = [];
    try { list = await records('readonly', stories => answer(stories.getAll())); } catch { /* no drafts, then */ }
    list = list.filter(({ id }) => id !== draft.id).sort((a, b) => b.saved - a.saved);
    $('b-drafts').hidden = !list.length;
    $('b-drafts-list').replaceChildren(...list.map(({ id, saved, story }) => {
      const title = story.title.trim() || 'Untitled';
      const open = make('button', { type: 'button', className: 'btn-secondary btn-sm', textContent: 'Open' });
      const drop = make('button', { type: 'button', className: 'builder-small', textContent: 'Delete' });
      open.setAttribute('aria-label', `Open ${title}`);
      drop.setAttribute('aria-label', `Delete ${title}`);
      open.addEventListener('click', () => openDraft(id));
      drop.addEventListener('click', async () => {
        if (!confirm(`Delete “${title}” from this browser? This can’t be undone. Anything you downloaded is safe.`)) return;
        try {
          await records('readwrite', (stories, images) => {
            stories.delete(id);
            images.delete(IDBKeyRange.bound([id], [id, []]));
          });
        } catch { say('That draft couldn’t be deleted.'); }
        await showDrafts();
        $('b-drafts').hidden ? $('b-pictures').focus() : $('b-drafts-list').querySelector('button').focus();
      });
      const when = new Date(saved).toLocaleString([], { dateStyle: 'medium', timeStyle: 'short' });
      return make('li', {}, make('span', {}, make('strong', { textContent: title }),
        make('small', { textContent: ` ${plural(story.scenes.length + 1, 'slide', 'slides')}, ${when}` })), open, drop);
    }));
  }

  async function openDraft(id) {
    if (!await mayReplace()) return;
    try {
      const [found, paths, blobs] = await records('readonly', (stories, images) => {
        const its = IDBKeyRange.bound([id], [id, []]);
        return Promise.all([answer(stories.get(id)), answer(images.getAllKeys(its)), answer(images.getAll(its))]);
      });
      if (!found) throw new Error('missing');
      const held = new Map(found.addresses.map(([path, url]) => [path, { blob: null, url }]));
      paths.forEach(([, path], i) => held.set(path, { blob: blobs[i], url: URL.createObjectURL(blobs[i]) }));
      use(found.story, held, found.name, { id, saved: found.saved, kept: new Set(paths.map(([, path]) => path)) });
      unsaved = true; // saved here, but not known to be downloaded
      say('');
      $('b-saved').textContent = 'Saved in this browser.';
      fields[0].focus();
    } catch {
      say('That draft couldn’t be opened.');
      showDrafts();
    }
  }

  document.addEventListener('visibilitychange', () => { if (document.hidden) save(); });

  fields.forEach(field => field.addEventListener('input', () => {
    story[field.dataset.field] = field.value;
    if (field.dataset.field === 'title') { story.pageTitle = ''; showName(); }
    changed();
    showSource();
  }));

  /* ---------- Zooming in on a picture ---------- */

  const tidy = n => Math.round(n * 10) / 10;
  const writeBox = box => box.map(tidy).join(' ');
  function readBox(words) {
    const box = words.trim().split(/\s+/).map(Number);
    const [left, top, width, height] = box;
    if (box.length === 4 && box.every(n => n >= 0) && width > 0 && height > 0 && left + width <= 100.05 && top + height <= 100.05) return box;
    throw new Error(`These numbers don’t make a box inside the picture: “${words.trim().slice(0, 40)}”`);
  }
  const readBoxes = words => words.split(',').filter(spot => spot.trim()).map(readBox);

  function boxes(scene, draft, kind) {
    const place = (box, name) => {
      const el = make('div', { className: 'builder-box builder-box--' + name });
      ['left', 'top', 'width', 'height'].forEach((side, i) => { el.style[side] = box[i] + '%'; });
      return el;
    };
    const area = kind === 'area' ? draft : scene.area;
    return [...(area ? [place(area, 'area')] : []), ...[...scene.lit, ...(kind === 'lit' ? [draft] : [])].map(box => place(box, 'lit'))];
  }

  let drawing = 'area', from = null;
  function showZoom(draft) {
    const scene = story.scenes[here];
    ['area', 'lit'].forEach(kind => $('b-zoom-' + kind).setAttribute('aria-pressed', drawing === kind));
    $('b-zoom-hint').textContent = drawing === 'area'
      ? 'The view is how far the slide zooms in. Drag a box to set it. Drag again to replace it.'
      : 'A highlight stays bright while the rest goes gray. Drag a box to add one.';
    $('b-zoom-boxes').replaceChildren(...boxes(scene, draft, draft && drawing));
    $('b-zoom-left').checked = scene.left;
  }
  function openZoom() {
    drawing = 'area';
    $('b-zoom-image').src = pictures.get(story.scenes[here].image).url;
    showZoom();
    $('b-zoom').showModal();
  }
  const zoomed = () => { changed(); showZoom(); showSource(); };
  ['area', 'lit'].forEach(kind => $('b-zoom-' + kind).addEventListener('click', () => { drawing = kind; showZoom(); }));
  $('b-zoom-left').addEventListener('change', event => { Object.assign(story.scenes[here], { left: event.target.checked, sideChosen: true }); zoomed(); });
  $('b-zoom-whole').addEventListener('click', () => { story.scenes[here].area = null; zoomed(); });
  $('b-zoom-clear').addEventListener('click', () => { story.scenes[here].lit = []; zoomed(); });
  $('b-zoom-done').addEventListener('click', () => $('b-zoom').close());
  $('b-zoom').addEventListener('close', () => { showScenes(); $('b-scenes').children[here].querySelector('.builder-small').focus(); });

  const spot = event => {
    const edge = $('b-zoom-frame').getBoundingClientRect();
    return [(event.clientX - edge.left) / edge.width, (event.clientY - edge.top) / edge.height].map(n => Math.min(100, Math.max(0, n * 100)));
  };
  const between = ([x0, y0], [x1, y1]) => [Math.min(x0, x1), Math.min(y0, y1), Math.abs(x1 - x0), Math.abs(y1 - y0)].map(tidy);
  $('b-zoom-frame').addEventListener('pointerdown', event => {
    if (event.button || !event.isPrimary) return;
    event.preventDefault();
    $('b-zoom-frame').setPointerCapture(event.pointerId);
    from = spot(event);
  });
  $('b-zoom-frame').addEventListener('pointermove', event => { if (from && event.isPrimary) showZoom(between(from, spot(event))); });
  $('b-zoom-frame').addEventListener('pointercancel', () => { from = null; showZoom(); });
  $('b-zoom-frame').addEventListener('pointerup', event => {
    if (!from || !event.isPrimary) return;
    const box = between(from, spot(event)), scene = story.scenes[here];
    from = null;
    if (box[2] < 1 || box[3] < 1) return showZoom(); // a stray click
    if (drawing === 'lit') scene.lit.push(box);
    else {
      scene.area = box;
      // A detail near the right edge reads better with the words on the left.
      if (!scene.sideChosen) scene.left = box[2] < 90 && box[0] + box[2] / 2 > 60;
    }
    zoomed();
  });

  $('b-name').addEventListener('input', () => { nameChosen = true; changed(); });
  $('b-name').addEventListener('change', event => {
    event.target.value = slug(event.target.value);
    if (!event.target.value) { nameChosen = false; showName(); }
  });

  /* ---------- Writing the file ---------- */

  // A quoted string is safe whatever it contains. Paragraphs get a block.
  function yaml(words, indent) {
    const clean = words.replace(/\r/g, '').trim();
    if (!clean.includes('\n')) return JSON.stringify(clean);
    return '|\n' + clean.split('\n').map(line => line.trim() && indent + line.trimEnd()).join('\n');
  }

  // The file in pieces: the start, one piece for each slide, and the end.
  function pieces() {
    const line = (key, value, always) => (value || always) && `${key}: ${yaml(value, '  ')}`;
    const start = [
      '---',
      line('title', story.pageTitle || story.title, true),
      line('author', story.author),
      `layout: ${story.layout}`,
      ...story.settings,
      story.pageTitle && line('opening_title', story.title, true),
      line('opening_image', story.header),
      line('opening_text', story.intro),
      'slides:'
    ].filter(Boolean).join('\n');
    const scenes = story.scenes.map(scene => {
      const inner = (key, value, always) => (value.trim() || always) && `    ${key}: ${yaml(value, '      ')}`;
      return [
        `  - image-path: ${JSON.stringify(scene.image)}`,
        inner('alt-text', scene.alt, true),
        scene.area && `    area: "${writeBox(scene.area)}"`,
        scene.lit.length && `    highlight: "${scene.lit.map(writeBox).join(', ')}"`,
        scene.left && '    side: left',
        inner('heading', scene.heading),
        inner('text', scene.text),
        inner('credit', scene.credit),
        ...Object.entries(scene.rest).map(([key, value]) => inner(key, value, true))
      ].filter(Boolean).join('\n');
    });
    const end = [
      '---\n',
      story.before && story.before + '\n',
      ['{% include scrollstory/slides.html',
        '  slides=page.slides',
        `  title=page.${story.pageTitle ? 'opening_title' : 'title'}`,
        story.intro.trim() && '  intro=page.opening_text',
        story.header && '  title-image=page.opening_image',
        ...story.options.map(option => '  ' + option),
        '%}'].filter(Boolean).join('\n'),
      story.closing.trim() && '\n' + story.closing.trim()
    ].filter(Boolean).join('\n');
    return [start, ...scenes, end];
  }

  function showSource() {
    $('b-source').replaceChildren(...pieces().map(words => make('span', { textContent: words })));
    markHere();
  }

  function markHere() {
    [...$('b-source').children].forEach((piece, i) => {
      const on = i === here + 1 && here >= 0 && here < story.scenes.length;
      piece.classList.toggle('builder-here', on);
      if (on) $('b-source').scrollTop = piece.offsetTop - $('b-source').offsetTop - 40;
    });
  }

  /* ---------- What's still missing ---------- */

  function missing() {
    const field = name => () => builder.querySelector(`[data-field="${name}"]`).focus();
    const list = [];
    if (!story.title.trim()) list.push(['The story needs a title', field('title')]);
    story.scenes.forEach((scene, i) => {
      if (!scene.alt.trim()) list.push([`Slide ${i + 2} needs a description of its picture`, () => focusScene(i, 'alt')]);
    });
    return list;
  }

  /* ---------- Download ---------- */

  $('b-download').addEventListener('click', async () => {
    const list = missing();
    $('b-todo').replaceChildren(...(list.length ? [
      make('p', { textContent: 'Almost there. Before you download:' }),
      make('ul', {}, ...list.map(([words, go]) => {
        const button = make('button', { type: 'button', textContent: words });
        button.addEventListener('click', go);
        return make('li', {}, button);
      }))
    ] : []));
    if (list.length) return;

    const folder = slug($('b-name').value) || 'my-story';
    const text = pieces().join('\n') + '\n';
    const files = [[`${folder}/index.md`, new TextEncoder().encode(text)]];
    const absent = [];
    for (const path of new Set([headerPath(), ...story.scenes.map(scene => scene.image)])) {
      const picture = pictures.get(path);
      if (picture.blob) files.push([`${folder}/${path}`, new Uint8Array(await picture.blob.arrayBuffer())]);
      else absent.push(path);
    }
    const url = URL.createObjectURL(zip(files));
    make('a', { href: url, download: `${folder}.zip` }).click();
    setTimeout(() => URL.revokeObjectURL(url), 60000);
    unsaved = false;
    $('b-todo').replaceChildren(make('p', { textContent: `Downloaded ${folder}.zip.`
      + (absent.length ? ` These pictures are used from where they already are, so they aren’t in the folder: ${absent.join(', ')}` : '') }));
  });

  // A plain, uncompressed zip. Pictures are already compressed.
  function zip(files) {
    const table = Array.from({ length: 256 }, (_, n) => {
      for (let k = 0; k < 8; k++) n = n & 1 ? 0xEDB88320 ^ (n >>> 1) : n >>> 1;
      return n >>> 0;
    });
    const check = bytes => {
      let sum = ~0;
      for (const byte of bytes) sum = table[(sum ^ byte) & 255] ^ (sum >>> 8);
      return ~sum >>> 0;
    };
    const pack = (...pairs) => { // [size in bytes, value]
      const view = new DataView(new ArrayBuffer(pairs.reduce((total, [size]) => total + size, 0)));
      let at = 0;
      pairs.forEach(([size, value]) => { size === 2 ? view.setUint16(at, value, true) : view.setUint32(at, value, true); at += size; });
      return new Uint8Array(view.buffer);
    };
    const now = new Date();
    const time = now.getHours() << 11 | now.getMinutes() << 5 | now.getSeconds() >> 1;
    const day = now.getFullYear() - 1980 << 9 | now.getMonth() + 1 << 5 | now.getDate();
    const parts = [], index = [];
    let offset = 0, indexSize = 0;
    files.forEach(([path, bytes]) => {
      const name = new TextEncoder().encode(path);
      const shared = [[2, 20], [2, 0x0800], [2, 0], [2, time], [2, day], [4, check(bytes)], [4, bytes.length], [4, bytes.length], [2, name.length], [2, 0]];
      const head = pack([4, 0x04034b50], ...shared);
      const entry = pack([4, 0x02014b50], [2, 20], ...shared, [2, 0], [2, 0], [2, 0], [4, 0], [4, offset]);
      parts.push(head, name, bytes);
      index.push(entry, name);
      offset += head.length + name.length + bytes.length;
      indexSize += entry.length + name.length;
    });
    const end = pack([4, 0x06054b50], [2, 0], [2, 0], [2, files.length], [2, files.length], [4, indexSize], [4, offset], [2, 0]);
    return new Blob([...parts, ...index, end], { type: 'application/zip' });
  }

  /* ---------- Preview ---------- */

  // Enough Markdown for a preview. The published page does the rest.
  function inline(doc, words) {
    return words.split(/(\*\*[^*]+\*\*|\*[^*]+\*|\[[^\]]+\]\([^)\s]+\))/).map(part => {
      const link = /^\[(.+)\]\((.+)\)$/.exec(part);
      const pair = /^(\*\*?)(.+)\1$/.exec(part);
      if (!link && !pair) return part.replace(/\\([*_`[\]\\])/g, '$1');
      const el = doc.createElement(link ? 'a' : pair[1] === '**' ? 'strong' : 'em');
      el.textContent = link ? link[1] : pair[2];
      if (link) el.href = '#'; // a preview shouldn't wander off
      return el;
    });
  }

  function blocks(doc, words) {
    return words.replace(/\r/g, '').trim().split(/\n\s*\n/).filter(Boolean).map(block => {
      const heading = /^(#{2,6}) +(.*)$/.exec(block);
      const list = /^(- |1\. )/.exec(block);
      const el = doc.createElement(heading ? 'h' + heading[1].length : list ? (list[1] === '- ' ? 'ul' : 'ol') : 'p');
      if (list) {
        block.split(/\n(?=(?:- |\d+\. ))/).forEach(item => {
          const li = doc.createElement('li');
          li.append(...inline(doc, item.replace(/^(- |\d+\. )/, '')));
          el.append(li);
        });
      } else el.append(...inline(doc, heading ? heading[2] : block));
      return el;
    });
  }

  let template;
  $('b-preview').addEventListener('click', async () => {
    try {
      template = template || await (await fetch(builder.dataset.template)).text();
    } catch {
      return say('The preview couldn’t load. Check your connection and try again.');
    }
    const doc = new DOMParser().parseFromString(template, 'text/html');
    doc.head.prepend(Object.assign(doc.createElement('base'), { href: new URL(builder.dataset.template, location.href).href }));
    const picture = path => new URL(pictures.get(path).url, location.href).href;

    doc.title = story.title;
    const show = doc.querySelector('.slides'), total = story.scenes.length + 1;
    const opening = show.querySelector('.slides__slide--title');
    opening.setAttribute('aria-label', `1 of ${total}`);
    opening.dataset.path = story.header;
    opening.querySelector('img').src = picture(headerPath());
    opening.querySelector('.slides__title').textContent = story.title || 'Untitled';
    opening.querySelector('.slides__text').replaceChildren(...blocks(doc, story.intro));

    const model = opening.nextElementSibling;
    story.scenes.forEach((scene, i) => {
      const slide = model.cloneNode(true), card = slide.querySelector('.slides__card');
      slide.id = `${show.id}-${i + 2}`;
      slide.setAttribute('aria-label', `${i + 2} of ${total}`);
      const settings = { path: scene.image, area: scene.area && writeBox(scene.area), highlight: scene.lit.map(writeBox).join(', '), side: scene.left && 'left' };
      Object.entries(settings).forEach(([key, value]) => { if (value) slide.dataset[key] = value; else delete slide.dataset[key]; });
      Object.assign(slide.querySelector('img'), { src: picture(scene.image), alt: scene.alt });
      const [heading, text, credit] = ['heading', 'text', 'credit'].map(name => card.querySelector('.slides__' + name));
      heading.textContent = scene.heading;
      text.replaceChildren(...blocks(doc, scene.text));
      credit.replaceChildren(...blocks(doc, scene.credit));
      if (!scene.heading.trim()) heading.remove();
      if (!scene.credit.trim()) credit.remove();
      if (![scene.heading, scene.text, scene.credit].some(words => words.trim())) card.remove();
      model.before(slide);
    });
    model.remove();
    const last = [...doc.querySelectorAll('main .container > p')].find(p => p.textContent === 'CLOSING');
    last.replaceWith(...blocks(doc, story.closing));

    const frame = $('b-frame');
    frame.onload = () => { // start from the slide being worked on
      const next = frame.contentDocument.querySelector('[data-slides="next"]');
      for (let i = 0; next && i <= here; i++) next.click();
    };
    frame.srcdoc = '<!DOCTYPE html>' + doc.documentElement.outerHTML;
    $('b-dialog').showModal();
  });
  $('b-close').addEventListener('click', () => $('b-dialog').close());
  $('b-dialog').addEventListener('close', () => { $('b-frame').srcdoc = ''; });
  builder.querySelectorAll('[data-size]').forEach(button => {
    if (button.tagName !== 'BUTTON') return;
    button.addEventListener('click', () => {
      builder.querySelector('.builder-stage').dataset.size = button.dataset.size;
      builder.querySelectorAll('button[data-size]').forEach(other => other.setAttribute('aria-pressed', other === button));
    });
  });

  /* ---------- Going back to a story ---------- */

  // Nothing is lost if the story is saved here, or downloaded.
  async function mayReplace() {
    await save();
    return !pending || !unsaved || !story.scenes.length || confirm('Replace the story you’re working on? It isn’t saved.');
  }

  function use(newStory, newPictures, folder, itsDraft) {
    clearTimeout(timer);
    draft = itsDraft || newDraft();
    pending = false;
    $('b-saved').textContent = '';
    story = newStory;
    pictures = newPictures;
    here = -1;
    unsaved = false;
    nameChosen = Boolean(folder);
    if (folder) $('b-name').value = folder;
    show();
    showDrafts();
  }

  // Reads the YAML these pages use. Anything else stops with the line quoted,
  // so that nothing goes missing quietly.
  const depth = line => line.length - line.trimStart().length;
  const skip = line => !line.trim() || line.trim().startsWith('#');
  const refuse = line => { throw new Error(`One line isn’t something this page can read: “${line.trim().slice(0, 70)}”`); };

  function readValue(first, more) {
    const block = /^([|>])[+-]?\s*(#.*)?$/.exec(first);
    if (block) {
      const margin = Math.min(...more.filter(line => line.trim()).map(depth));
      const body = more.map(line => line.slice(margin).trimEnd()).join('\n').trim();
      return block[1] === '|' ? body : body.replace(/([^\n])\n(?!\n)/g, '$1 ').replace(/\n+/g, '\n');
    }
    const whole = [first, ...more].map(line => line.trim()).join('\n').trim()
      .replace(/\n+/g, breaks => breaks.length === 1 ? ' ' : '\n'.repeat(breaks.length - 1));
    if (whole[0] === '"') {
      const quoted = /^("(?:[^"\\]|\\[^])*")\s*(#.*)?$/.exec(whole);
      try { return JSON.parse(quoted[1].replace(/\n/g, '\\n')); } catch { return refuse(first); }
    }
    if (whole[0] === "'") {
      const quoted = /^'((?:[^']|'')*)'\s*(#.*)?$/.exec(whole);
      return quoted ? quoted[1].replace(/''/g, "'") : refuse(first);
    }
    if (/^[[\]{}&*!|>%@`]/.test(whole) || /:(\s|$)/.test(whole)) return refuse(first);
    return whole.replace(/(^|\s)#.*$/, '').trim();
  }

  function readList(lines) {
    const list = [];
    let dash = -1, inner = 0, at = 0;
    while (at < lines.length) {
      const line = lines[at];
      if (skip(line)) { at++; continue; }
      const starts = /^(\s*- +)\S/.exec(line);
      if (starts && (dash < 0 || depth(line) === dash)) {
        dash = depth(line);
        inner = starts[1].length;
        list.push({});
      } else if (depth(line) !== inner || !list.length) refuse(line);
      const setting = /^([\w-]+):(?:\s+(.*))?$/.exec(line.slice(inner)) || refuse(line);
      const more = [];
      at++;
      while (at < lines.length && (!lines[at].trim() || depth(lines[at]) > inner)) more.push(lines[at++]);
      const item = list[list.length - 1];
      if (setting[1] in item) refuse(line);
      item[setting[1]] = readValue((setting[2] || '').trim(), more);
    }
    return list;
  }

  function readFile(words) {
    const parts = /^\uFEFF?---[ \t]*\n([^]*?)\n---[ \t]*(?:\n([^]*))?$/.exec(words.replace(/\r/g, ''));
    if (!parts) throw new Error('That index.md doesn’t start with settings between two lines of dashes.');
    const body = parts[2] || '';
    const tag = /\{%-?\s*include\s+scrollstory\/slides\.html\s([^]*?)-?%\}/.exec(body);
    if (!tag) throw new Error('That page doesn’t have slides. SlideStory only opens stories made with the slides component.');

    const settings = new Map(), loose = [];
    const lines = parts[1].replace(/\t/g, '  ').split('\n');
    for (let at = 0; at < lines.length;) {
      const key = /^([\w-]+):(?:\s+(.*))?$/.exec(lines[at]);
      const first = lines[at++];
      if (!key) { if (skip(first)) { if (first.trim()) loose.push(first); continue; } refuse(first); }
      const more = [];
      while (at < lines.length && (!lines[at].trim() || /^(\s|- )/.test(lines[at]))) more.push(lines[at++]);
      settings.set(key[1], { first: (key[2] || '').trim(), more, raw: [first, ...more].join('\n').trimEnd() });
    }
    const take = (name, otherwise = '') => {
      const found = settings.get(name);
      if (!found) return otherwise;
      settings.delete(name);
      return readValue(found.first, found.more);
    };

    const given = {};
    const rest = tag[1].replace(/([\w-]+)\s*=\s*("(?:[^"\\]|\\.)*"|'(?:[^'\\]|\\.)*'|[\w.-]+)/g, (_, key, value) => { given[key] = value; return ''; });
    if (rest.trim()) refuse(rest);
    const option = name => {
      const value = given[name];
      delete given[name];
      if (value === undefined) return '';
      if (/^["']/.test(value)) return value.slice(1, -1).replace(/\\(["'])/g, '$1');
      return value.startsWith('page.') ? take(value.slice(5)) : refuse(value);
    };

    const listName = (/^page\.([\w-]+)$/.exec(given.slides || '') || [])[1];
    delete given.slides;
    if (!settings.has(listName)) throw new Error('That page keeps its list of slides somewhere this builder can’t follow.');
    const list = readList(settings.get(listName).more);
    settings.delete(listName);

    const found = blank();
    found.title = option('title');
    found.pageTitle = take('title');
    if (found.pageTitle === found.title) found.pageTitle = '';
    found.header = option('title-image');
    found.intro = option('intro');
    found.author = take('author');
    found.layout = take('layout', 'scrollstory');
    found.settings = [...loose, ...[...settings.values()].map(setting => setting.raw)];
    found.options = Object.entries(given).map(([key, value]) => `${key}=${value}`);
    found.before = body.slice(0, tag.index).trim();
    found.closing = body.slice(tag.index + tag[0].length).trim();
    found.scenes = list.map(({ 'image-path': image = '', 'alt-text': alt = '', heading = '', text = '', credit = '', area = '', highlight = '', side = '', ...rest }) => ({
      image, alt, heading, text, credit, rest,
      area: area ? readBox(area) : null,
      lit: highlight === 'true' ? [area ? readBox(area) : [0, 0, 100, 100]] : highlight === 'false' ? [] : readBoxes(highlight),
      left: side === 'left', sideChosen: true
    }));
    if (!found.scenes.length) throw new Error('That page’s list of slides is empty.');
    return found;
  }

  $('b-folder').addEventListener('change', async event => {
    const files = [...event.target.files];
    event.target.value = '';
    if (!files.length || !await mayReplace()) return;
    try {
      const pages = files.filter(file => file.name === 'index.md')
        .sort((a, b) => a.webkitRelativePath.split('/').length - b.webkitRelativePath.split('/').length);
      if (!pages.length) throw new Error('There’s no index.md in that folder.');
      const base = pages[0].webkitRelativePath.slice(0, -'index.md'.length);
      const found = readFile(await pages[0].text());
      const held = new Map(), lost = [];
      new Set([found.header, ...found.scenes.map(scene => scene.image)].filter(Boolean)).forEach(path => {
        const file = files.find(file => file.webkitRelativePath === base + path.replace(/^\.\//, ''));
        if (!file && !/^(\/|https?:)/.test(path)) lost.push(path);
        held.set(path, { blob: file || null, url: file ? URL.createObjectURL(file) : path });
      });
      use(found, held, base.split('/').slice(-2)[0]);
      say(lost.length ? `Opened. These pictures weren’t in the folder: ${lost.join(', ')}` : 'Opened. Settings this page doesn’t show are kept as they were.');
    } catch (problem) { say(problem.message); }
  });

  // Turn formatted text back into the Markdown someone would have typed.
  function markdown(node) {
    if (node.nodeType === Node.TEXT_NODE) return node.data.replace(/\s+/g, ' ').replace(/[*_`[\]\\]/g, '\\$&');
    if (node.nodeType !== Node.ELEMENT_NODE) return '';
    const inside = () => [...node.childNodes].map(markdown).join('');
    const items = mark => [...node.children].map((item, i) => mark(i) + markdown(item).trim()).join('\n') + '\n\n';
    switch (node.localName) {
      case 'p': return inside().trim() + '\n\n';
      case 'li': return [...node.childNodes].map(child => /^[uo]l$/.test(child.localName)
        ? '\n' + markdown(child).trim().replace(/^/gm, '   ') : markdown(child)).join('').replace(/ +\n/g, '\n');
      case 'em': return `*${inside()}*`;
      case 'strong': return `**${inside()}**`;
      case 'a': return `[${inside()}](${node.getAttribute('href')})`;
      case 'ul': return items(() => '- ');
      case 'ol': return items(i => `${i + 1}. `);
      case 'h2': case 'h3': case 'h4': return '#'.repeat(+node.localName[1]) + ' ' + inside().trim() + '\n\n';
      default: return node.outerHTML + '\n\n';
    }
  }
  const written = nodes => nodes.filter(node => node.localName || (node.data || '').trim()).map(markdown).join('').trim();

  async function openPage(address, isSample) {
    let url, reply, page;
    try { url = new URL(/^(https?:)?\//.test(address) ? address : 'https://' + address, location.href); }
    catch { return say('That doesn’t look like a web address.'); }
    say('Opening the story…');
    try {
      reply = await fetch(url, { cache: 'no-cache' });
      page = new DOMParser().parseFromString(await reply.text(), 'text/html'); // its scripts don't run
    } catch { return say('That site won’t let this page read it, or the address is wrong. Open the story’s folder instead.'); }
    if (!reply.ok) return say(`There’s no page at that address (error ${reply.status}).`);
    const all = page.querySelectorAll('.slides');
    if (all.length !== 1) return say(all.length
      ? 'That page has more than one set of slides. SlideStory makes pages with one, so edit that page’s text file directly.'
      : 'That page doesn’t have slides.');

    const section = all[0], base = reply.url;
    const held = new Map();
    // Pictures in the story's own folder come along. Others stay where they are.
    async function hold(img, path) {
      const from = new URL(img.getAttribute('src'), base).href;
      if (held.has(path)) return path;
      let blob = null;
      if (!/^(\/|https?:)/.test(path)) try { const got = await fetch(from); if (got.ok) blob = await got.blob(); } catch { /* shown from where it is */ }
      held.set(path, { blob, url: blob ? URL.createObjectURL(blob) : from });
      return path;
    }

    const found = blank();
    const [opening, ...slides] = section.querySelectorAll('.slides__slide');
    const words = (el, name) => written([...(el.querySelector('.slides__' + name) || el.cloneNode()).childNodes]);
    found.title = opening.querySelector('.slides__title').textContent.trim();
    found.intro = words(opening, 'text');
    if (opening.dataset.path) found.header = await hold(opening.querySelector('img'), opening.dataset.path);
    for (const slide of slides) {
      const img = slide.querySelector('img'), heading = slide.querySelector('.slides__heading');
      const { area, highlight, side, path } = slide.dataset;
      found.scenes.push({
        image: await hold(img, path), alt: img.alt, heading: heading ? heading.textContent.trim() : '',
        text: words(slide, 'text'), credit: words(slide, 'credit'), rest: {},
        area: area ? readBox(area) : null, lit: readBoxes(highlight || ''), left: side === 'left', sideChosen: true
      });
    }
    const around = [...section.parentNode.children].filter(el => el.localName !== 'script');
    const at = around.indexOf(section);
    found.closing = written(around.slice(at + 1).map(el => { el.removeAttribute('id'); return el; }));

    const name = new URL(base).pathname.split('/').filter(Boolean).pop();
    use(found, held, isSample ? '' : slug(name || ''));
    say(isSample ? '' : 'This is the published version. The author and any extra settings aren’t written on the page, so check them before you replace your file.'
      + (at > 0 ? '\nThere’s also writing before the slides, which this builder leaves out. Copy only the parts you changed.' : ''));
  }

  $('b-page-form').addEventListener('submit', async event => {
    event.preventDefault();
    const address = $('b-page').value.trim();
    if (address && await mayReplace()) openPage(address, false);
  });
  $('b-sample').addEventListener('click', async () => { if (await mayReplace()) openPage($('b-sample').dataset.page, true); });
  $('b-new').addEventListener('click', async () => {
    if (!await mayReplace()) return;
    use(blank(), new Map());
    say('');
    $('b-pictures').focus();
  });

  addEventListener('beforeunload', event => { if (pending && unsaved && story.scenes.length) event.preventDefault(); });
  showDrafts();
})();

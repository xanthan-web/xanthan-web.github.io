---
layout: default
title: Colors & Fonts
---

{% include nav/scrollspy-toc.html %}

# Colors & Fonts

Color and type are part of how readers take in your work. A cool palette with a spare layout carries different weight than something warm and textured, and a serif heading sounds more like a monograph than a sans-serif does. These are rhetorical choices as much as aesthetic ones, and they are yours to make.

Xanthan gives every color and font a name, and lists the defaults in one file, `assets/css/base.css`. You don't change that file. You make a short file of your own, called a theme file, which holds only the colors and fonts you want to be different. Yours is read last, so yours wins. Delete a line from it and the default comes back.

Keeping your choices apart has a second advantage: if you ever bring in [a newer version of Xanthan](site-structure#getting-a-newer-version-of-xanthan), `base.css` is replaced and your file is not.

---

## Make your theme file

You do this once. It touches two files, so use [the editor](../getting-started/first-edit#when-to-use-the-editor).

**If your site has no theme yet,** which is the case for the Portfolio, Essay Collection, and ScrollStory starters:

1. In `assets/css/themes`, make a new file called `my-theme.css`
2. Put this in it:

   ```css
   :root {
     --accent-primary: #5b7fa6;
   }
   ```

3. In `_config.yml`, add this line, or fill it in if it is already there:

   ```yaml
   theme_css: my-theme
   ```

4. Commit. When the site has rebuilt, links and buttons are blue.

**If `_config.yml` already names a theme,** as it does in the Object Collection and Museum Exhibit starters, begin from that one:

1. In `assets/css/themes`, copy the file it names, such as `canyon-wall.css`, and paste it into the same folder
2. Rename the copy with `my-` at the front: `my-canyon-wall.css`
3. In `_config.yml`, change the line to match: `theme_css: my-canyon-wall`
4. Commit. The site looks the same as before, and the file is now yours to change.

For Museum Exhibit, keep the word `museum` in the name. The starter looks for it.

---

## How the variable system works

Rather than styling each element individually, Xanthan uses named variables. Think of it like a publisher's house style: you define a small palette of colors with human-readable names, then assign those names to roles — background, body text, accent, card surface. Change a color in the palette and it updates everywhere that color appears. Swap which color plays which role, and you shift the whole composition without touching the underlying palette.

In `base.css` it looks like this:

```css
/* Named colors — your raw palette */
--sage: #6b8e7f;
--warm-white: #f5f3f0;
--golden-clay: #b8956a;

/* Semantic roles — what each color does */
--bg-page: var(--warm-white);
--text-body: var(--sage-dark);
--accent-primary: var(--sage);
```

The first group is the palette: colors with names. The second group says which color plays which part. Most of the time, you'll only need to change one of the two.

The four variables that make the biggest visual difference:

| Variable | Controls |
|---|---|
| `--bg-page` | Page background |
| `--text-body` | Body text |
| `--accent-primary` | Links, buttons, highlights |
| `--bg-card` | Card and panel backgrounds |

---

## Try it

Use the color pickers below to explore how these four variables interact. The preview updates live. When you find something you like, the CSS snippet at the bottom shows exactly what to paste into your theme file.

<div class="color-lab">
  <div class="color-lab-controls">
    <div class="color-control">
      <label for="lab-bg-page">Page background</label>
      <input type="color" id="lab-bg-page" value="#f5f3f0">
    </div>
    <div class="color-control">
      <label for="lab-text-body">Body text</label>
      <input type="color" id="lab-text-body" value="#2d3e35">
    </div>
    <div class="color-control">
      <label for="lab-accent">Accent / links</label>
      <input type="color" id="lab-accent" value="#6b8e7f">
    </div>
    <div class="color-control">
      <label for="lab-bg-card">Card background</label>
      <input type="color" id="lab-bg-card" value="#e8e4df">
    </div>
  </div>

  <div id="lab-preview" class="color-lab-preview">
    <h3 id="lab-heading">Research Overview</h3>
    <p id="lab-body">This is what your body text looks like at reading length. Good typography — the right color contrast, size, and spacing — lets readers follow an argument without effort.</p>
    <a id="lab-link" href="#">View the full project →</a>
    <div id="lab-card" class="lab-card">
      <strong>A card component</strong> — used across the site for collections, navigation, and featured content.
    </div>
  </div>

  <div class="color-lab-output">
    <div class="lab-output-label">Paste into your theme file ↓</div>
    <pre id="lab-code"></pre>
  </div>
</div>

<script>
(function() {
  var inputs = {
    bg:     document.getElementById('lab-bg-page'),
    text:   document.getElementById('lab-text-body'),
    accent: document.getElementById('lab-accent'),
    card:   document.getElementById('lab-bg-card')
  };
  var preview = document.getElementById('lab-preview');
  var heading = document.getElementById('lab-heading');
  var body    = document.getElementById('lab-body');
  var link    = document.getElementById('lab-link');
  var card    = document.getElementById('lab-card');
  var code    = document.getElementById('lab-code');

  function update() {
    var bg     = inputs.bg.value;
    var text   = inputs.text.value;
    var accent = inputs.accent.value;
    var cardBg = inputs.card.value;

    preview.style.backgroundColor = bg;
    heading.style.color = text;
    body.style.color    = text;
    link.style.color    = accent;
    link.style.borderBottomColor = accent;
    card.style.backgroundColor = cardBg;
    card.style.color = text;

    code.style.color = text;
    code.textContent =
      ':root {\n' +
      '  --bg-page: '       + bg     + ';\n' +
      '  --text-body: '     + text   + ';\n' +
      '  --accent-primary: '+ accent + ';\n' +
      '  --bg-card: '       + cardBg + ';\n' +
      '}';
  }

  Object.keys(inputs).forEach(function(k) {
    inputs[k].addEventListener('input', update);
  });

  update();
})();
</script>

---

## Applying your changes

Open your theme file. If the variable you want, such as `--accent-primary`, is already in the `:root { }` block, change its value there. If it isn't, add a line for it. The full list of names is in the `:root` block of `base.css`, which is worth opening to read even though you won't be editing it.

You can use a hex color directly:

```css
--accent-primary: #5b7fa6;
```

Or define a named color first and reference it — useful if you plan to use the same color in multiple places:

```css
--slate-blue: #5b7fa6;
--accent-primary: var(--slate-blue);
```

Both work the same way. Commit the change and wait a minute for the site to rebuild. If you're [previewing on your own computer](working-locally#previewing-on-your-own-computer), save the file and refresh the browser.

---

## Changing fonts

Fonts work the same way. Three variables control almost everything you see:

```css
--font-heading: 'Space Grotesk', 'Inter', sans-serif;
--font-body: 'Source Sans 3', sans-serif;
--font-mono: 'Fira Mono', monospace;
```

To use a different font, you need two things: an import that fetches it from the web, and the variable that tells the site to use it.

[Google Fonts](https://fonts.google.com/) is the easiest source. Find a font you like, click "Get font," then "Get embed code," and copy the `@import` line. Paste it at the very top of your theme file, before anything else, then set the corresponding variable in `:root`:

```css
/* At the very top of your theme file */
@import url('https://fonts.googleapis.com/css2?family=EB+Garamond:wght@400;700&display=swap');

:root {
  --font-body: 'EB Garamond', serif;
}
```

The font name in the `@import` URL and in the variable value must match exactly, including capitalization.

A few that work well for academic and humanities sites:

| Font | Character | Works well for |
|---|---|---|
| **Space Grotesk** | Editorial, direct, distinctive | Headings with more presence |
| **Source Sans 3** | Warm, readable, practical | Body text, instructions, documentation |
| **Lora** | Literary, slightly formal | Body text in longer essays |
| **EB Garamond** | Classic, scholarly | Traditional academic feel |
| **Source Serif 4** | Clean, readable | General use, mixed content |
| **Inter** | Modern, neutral | Navigation, UI, captions |

---

## Color tools worth knowing

- **[Coolors](https://coolors.co/)** — Generate palettes and browse curated combinations
- **[Adobe Color](https://color.adobe.com/)** — Build palettes from color theory principles
- **[WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/)** — Paste two hex codes to check whether text is readable against a background

Contrast is worth checking before you commit to a color scheme. A soft sage on warm white might look elegant and still fail accessibility standards for body text at small sizes.

---

## Troubleshooting

**Colors didn't change after saving:**
Check that `theme_css` in `_config.yml` matches your file's name exactly, without the `.css`. Clear your browser cache (Cmd+Shift+R on Mac, Ctrl+Shift+R on Windows). If you're on GitHub Pages, confirm your change was pushed and that the build completed successfully.

**Only some elements changed:**
Not every element uses the four main semantic variables. Navigation, page headers, and some components have their own rules in `nav.css`, `page-header.css`, and elsewhere. Use your browser's Inspect tool (right-click any element → Inspect) to see exactly which CSS rule is controlling a given color.

**A font isn't loading:**
Check that the `@import` line is at the very top of your theme file, above the `:root` block. Confirm the font name in the URL matches the variable value exactly, including spaces and capitalization.

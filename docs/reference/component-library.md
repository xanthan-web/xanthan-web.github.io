---
title: Component Library
layout: default
date: 2026-02-14
---

{% include nav/scrollspy-toc.html %}

# Component Library

Every component in Xanthan, with its parameters and copy-paste code. Drop any of these into a page using the code shown, and the component renders automatically.

The everyday ones come first: images, notes, quotations, sound and video. After them come cards, tables and maps, then the parts that make up a homepage, then the ones for ScrollStories and museum exhibits. The last three, beginning with [Editorial Demo](#editorial-demo), put a passage beside the text file that made it. Xanthan's own website uses them, and most sites never will.

---

## Standalone Image

**File:** `images/figure.html`

Places a single centered image in your content, with caption and alt-text. The image sits on its own; whatever follows starts below it. To set an image beside a passage of text, use **Image + Text** (`figure-wrap.html`) below.

```
{% raw %}{% include images/figure.html
  image-width="60%"
  caption="A descriptive caption"
  alt-text="Description for screen readers"
  image-path="/assets/images/photo.jpg"
%}{% endraw %}
```

| Parameter | Required | Default | Options / Notes |
|-----------|----------|---------|-----------------|
| `image-path` | yes | --- | Relative or absolute path to image |
| `image-width` | no | `40%` | Any CSS width value |
| `caption` | no | --- | Supports Markdown |
| `alt-text` | no | uses caption | Accessibility text for screen readers |
| `link` | no | the picture at full size | Where a click on the picture goes: a page of the site or a web address |

---

## Image + Text (figure-wrap)

**File:** `images/figure-wrap.html`

Places an image beside a passage of text as a two-column pair. Nothing floats, so the text stays in its own column and never wraps under the image. This is the recommended way to put an image alongside text. On narrow screens the columns stack, image on top.

```
{% raw %}{% include images/figure-wrap.html
  image-path="/assets/images/photo.jpg"
  image-position="right"
  image-width="45%"
  caption="A descriptive caption"
  alt-text="Description for screen readers"
  text="The text that sits beside the image. Supports **Markdown**."
%}{% endraw %}
```

| Parameter | Required | Default | Options / Notes |
|-----------|----------|---------|-----------------|
| `image-path` | yes | --- | Relative or absolute path to image. Not needed when `images` is given |
| `text` | yes | --- | Text beside the image; supports Markdown |
| `image-position` | no | `left` | `left` or `right` — which side the image is on |
| `image-width` | no | `40%` | CSS width of the image column |
| `caption` | no | --- | Caption below the image; supports Markdown |
| `alt-text` | no | uses caption | Accessibility text for screen readers |
| `images` | no | --- | A list of image paths, shown as a carousel in place of the one image |
| `headers`, `captions`, `alt-texts` | no | --- | Lists for the carousel's slides, made as for the [Image Carousel](#image-carousel) |
| `carousel-id` | no | `splide-carousel` | A unique ID, needed when a page has more than one carousel |
| `class` | no | --- | Extra classes on the wrapper |

To show several pictures beside one passage of text, give it a list in `images` and leave `image-path` out. The pictures turn into a carousel that fills the image column, with its arrows and dots underneath so that nothing covers the picture. Each slide is as tall as its picture, so use pictures of one shape. [Choose a Starter Site](../getting-started/templates#portfolio) does this to show one portfolio in three looks.

```
{% raw %}{% assign looks =
"/assets/images/look-1.jpg,
/assets/images/look-2.jpg,
/assets/images/look-3.jpg" | split: ','
%}

{% assign look_alts =
"Description of the first picture|
Description of the second picture|
Description of the third picture" | split: '|'
%}

{% include images/figure-wrap.html
  images=looks
  alt-texts=look_alts
  image-position="right"
  image-width="45%"
  text="The text that sits beside the pictures."
%}{% endraw %}
```

---

## Jumbotron

**File:** `images/jumbotron.html`

Full-browser-width image that breaks out of the page content margins. Use it as a visual break on its own, or put text over it. A gradient fade is applied automatically so the text stays readable against the image.

```
{% raw %}{% include images/jumbotron.html
  image-path="/assets/images/backgrounds/pano-1.jpg"
  height="50vh"
  box-align="left"
  text="A pull quote or caption that sits on the clear left side of the image."
  background-position="center right"
  caption="Source: Maxwell Museum of Anthropology."
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `image-path` | yes | --- | Path to image |
| `alt-text` | no | --- | What the picture shows, for readers who cannot see it. Leave it out when the picture is only a backdrop for the words |
| `height` | no | --- | CSS height; e.g. `50vh` |
| `box-align` | no | `left` | `left`, `right`, or `center` — positions text and sets gradient direction |
| `width` | no | `callout` | `wide` lines the text up with a wide [Section Band](#section-band) above or below it. By default it sits further out toward the edge than the page's text |
| `title` | no | --- | Heading above the text |
| `heading-level` | no | `2` | Level of that heading, 2--6 |
| `text` | no | --- | Body text; supports Markdown. Gradient applied automatically when present |
| `fade-start` | no | `35%` | How far the solid color extends before it starts fading. At `0%` there is no solid region and the text sits on a wash |
| `fade-end` | no | `85%` | Where the fade becomes transparent. Lower it to show more photograph, but keep it past the text or the words end up on bare image |
| `overlay` | no | `panel` | `panel` or `image` — see below |
| `bg-color` | no | by mode | Color the gradient fades from |
| `text-color` | no | by mode | Color of the title and body text |
| `background-position` | no | `center` | CSS `background-position`; aim the photo subject away from the text side |
| `zoom` | no | `cover` | CSS `background-size`; e.g. `150%` to zoom in |
| `caption` | no | --- | Caption below the image; supports Markdown |
| `text-shadow` | no | `true` | Set to `false` when text sits on a solid/opaque area rather than busy image detail |

**`overlay` picks which of the two the jumbotron is:**

| `overlay` | What you see | Default `bg-color` | Default `text-color` |
|-----------|--------------|--------------------|----------------------|
| `panel` (default) | The text sits on a band of solid color that fades sideways to reveal the photograph | `var(--bg-page)` | `var(--text-body)` |
| `image` | The photograph runs the full width and the text sits on it, over a sheer dark scrim | `var(--bg-scrim-sheer)` | `var(--text-on-photo)` |

Panel mode reads as part of the page; image mode reads as a picture you happen
to be reading on. Use panel when the words matter more than the photograph, and
image when the photograph is doing the work.

```
{% raw %}{% include images/jumbotron.html
  image-path="/assets/images/backgrounds/pano-1.jpg"
  overlay="image"
  box-align="right"
  title="Text over the photograph"
  text="The picture runs the full width; a sheer scrim keeps the words readable."
%}{% endraw %}
```

**Set `text-color` whenever you change `bg-color`.** The two are not linked: a
dark `bg-color` with the default dark text is the one way to make this component
unreadable, and it is the mistake worth guarding against.

```
{% raw %}{% include images/jumbotron.html
  image-path="/assets/images/backgrounds/pano-1.jpg"
  box-align="right"
  bg-color="var(--bg-feature-band)"
  text-color="var(--text-on-dark)"
  title="A dark panel"
  text="Dark band, light text — both stated, because neither implies the other."
%}{% endraw %}
```

**`box-align` controls both text placement and gradient direction:**

| `box-align` | Text position | Gradient direction |
|-------------|---------------|--------------------|
| `left` (default) | Left side | Left opaque → right transparent |
| `right` | Right side | Right opaque → left transparent |
| `center` | Centered over image | No gradient; text shadow used for legibility |

With no `text` or `title`, the gradient is omitted and the include renders as a plain full-width image, `40vh` tall unless you give a `height`.

---

## Before/After Slider

**File:** `images/juxtapose.html`

Draggable slider for comparing two images. Uses the [Juxtapose](https://juxtapose.knightlab.com/) library.

```
{% raw %}{% include images/juxtapose.html
  image1="/assets/images/before.jpg"
  image2="/assets/images/after.jpg"
  alt-text-left="Description of the before image"
  alt-text-right="Description of the after image"
  caption="Before and after renovation."
  starting-position="50%"
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `image1` | yes | --- | Left image path |
| `image2` | yes | --- | Right image path |
| `caption` | no | --- | Caption below slider |
| `starting-position` | no | `50%` | Initial slider position |
| `alt-text-left` | no | uses caption | Accessibility description for left image |
| `alt-text-right` | no | uses caption | Accessibility description for right image |
| `class` | no | --- | CSS class for the caption |

---

## Image Grid

**File:** `images/image-grid.html`

Two or more pictures set side by side as one captioned group. Each opens at full size when clicked. For pictures that lead to other pages, use the [Gallery Grid](#gallery-grid).

List the pictures at the top of the page:

```yaml
kitchens:
  - image-path: images/stove-1931.jpg
    alt-text: A wood stove beside a dry sink
    caption: The kitchen in 1931.
  - image-path: images/stove-1948.jpg
    alt-text: A white electric range in the same corner
    caption: The same corner in 1948.
```

Then place the grid where you want it:

```
{% raw %}{% include images/image-grid.html images=page.kitchens %}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `images` | yes | --- | The list. Each picture takes `image-path`, and optionally `alt-text`, `caption`, and `link` |
| `caption` | no | --- | A caption for the whole group; supports Markdown |
| `columns` | no | `2` | `2`, `3`, or `4`. On a phone, three or four become two |
| `crop` | no | `false` | `true` trims every picture to one shape, so the rows line up |

[Images & Media](images#image-grid) has one you can look at.

---

## Image Carousel

**File:** `images/carousel.html`

Slideshow of multiple images with optional titles and captions. Requires pre-defined lists.

```
{% raw %}{% assign images =
"/assets/images/photo-1.jpg,
/assets/images/photo-2.jpg,
/assets/images/photo-3.jpg" | split: ','
%}

{% assign headers =
"First Title,,Third Title" | split: ','
%}

{% assign captions =
"Caption for first image|
Caption for second image|
" | split: '|'
%}

{% assign alt_texts =
"Description of first image|
Description of second image|
Description of third image" | split: '|'
%}

{% include images/carousel.html
  width="80%"
  class="center"
  images=images
  headers=headers
  captions=captions
  alt-texts=alt_texts
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `images` | yes | --- | Pre-assigned list of image paths (comma-separated) |
| `headers` | no | --- | Slide titles (comma-separated; use empty values to skip) |
| `captions` | no | --- | Slide captions (pipe-separated to allow commas in text) |
| `alt-texts` | no | uses caption or header | Image descriptions (pipe-separated) |
| `width` | no | `100%` | CSS width |
| `height` | no | `420px` | Height of every slide, which crops each picture to fit. `auto` shows each picture whole at its own height, with the arrows and dots underneath; use pictures of one shape |
| `class` | no | `center` | `left`, `center`, `right` |
| `id` | no | `splide-carousel` | Unique ID (required for multiple carousels on one page) |

---

## Alert Box

**File:** `typography/alert.html`

Callout box for tips, warnings, or important information. The type has a visible label as well as a distinct tint and border, so color is not the only cue. Heading levels change both document structure and the title's size.

```
{% raw %}{% include typography/alert.html
  class="info"
  title="Note"
  text="Your message here. **Markdown** is supported."
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `class` | no | `info` | `info` (blue), `warning` (yellow), `danger` (red), `success` (green) |
| `text` | yes | --- | Alert content; supports Markdown |
| `title` | no | --- | Bold heading at top of alert |
| `heading-level` | no | `3` | Heading level for the title, 1–6 |

---

## Pull Quote

**File:** `typography/pullquote.html`

A centered callout that highlights a key passage from your text. Good for drawing attention to a memorable phrase or key argument.

```
{% raw %}{% include typography/pullquote.html
  text="The interesting thing about this approach is that it challenges conventional assumptions."
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `text` | yes | --- | Quote content; supports Markdown |
| `width` | no | `70%` | CSS width override |

For quoted source material, use Markdown blockquotes with `>`. To change how they look, put a `blockquote` rule in your own [theme file](themes).

---

## Expandable

**File:** `layout/expandable.html`, closed by `layout/expandable-end.html`

A titled panel the reader opens. Use it for something long that not everyone needs: a list of sources, a transcript, a note on method.

```
{% raw %}{% include layout/expandable.html title="Sources" %}

- Census of the United States, 1910.
- *Albuquerque Journal*, 3 May 1912.

{% include layout/expandable-end.html %}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `title` | yes | --- | The words on the closed panel |
| `open` | no | `false` | `true` starts with the panel open |

What goes between the two lines is ordinary Markdown. Always include the second line, or the panel swallows the rest of the page. Site search still finds words inside a closed panel, and the panel prints open.

---

## Audio Player

**File:** `media/audio.html`

HTML5 audio player. See [Images & Media](images#embedding-media) for details on hosting audio files.

```
{% raw %}{% include media/audio.html
  src="/assets/audio/interview.mp3"
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `src` | yes | --- | The audio file (MP3, WAV, OGG): a path from the root of the site, a file beside the page, or a full address |

For a caption under the player, or for video and PDFs, use the [Media Player](#media-player).

---

## Media Player

**File:** `media/player.html`

One include for sound, video and PDFs. Give it a file in your site, or a link to a video on YouTube or Vimeo, and it shows whatever fits: audio controls for a recording, a video player for a film, a button for a PDF.

```
{% raw %}{% include media/player.html
  src="media/interview.mp3"
  caption="The interview, recorded in the kitchen in March 2019."
%}{% endraw %}
```

A video on YouTube or Vimeo needs only its link, copied from the address bar or the Share button. There is no embed code to paste.

```
{% raw %}{% include media/player.html
  src="https://www.youtube.com/watch?v=VIDEO_ID"
  caption="The same talk, as filmed."
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `src` | yes | --- | A sound file, a video file, a PDF, or a YouTube or Vimeo link |
| `caption` | no | --- | A line under the player; Markdown supported |
| `title` | no | the caption | What this is, for readers using a screen reader |
| `poster` | no | --- | A picture shown before a video file plays |
| `captions` | no | --- | A `.vtt` captions file for a video file |
| `label` | no | `Open the PDF` | The words on a PDF's button |
| `class` | no | --- | Extra classes on the wrapper |

What it shows depends on what `src` ends in:

| `src` | What appears |
|-------|--------------|
| `.mp3`, `.m4a`, `.wav`, `.ogg` | Audio controls, the width of the text |
| `.mp4`, `.m4v`, `.webm` | A video player |
| `.pdf` | A button that opens the document |
| A YouTube link | YouTube's player. A start time in the link (`?t=90`) is kept |
| A Vimeo link | Vimeo's player |

A file can be given from the top of the site (`/assets/media/interview.mp3`) or beside the page it is on (`media/interview.mp3`), the same two ways as an image. A `.mov` file needs exporting as MP4 first, since most browsers will not play one. Anything it cannot show gets a visible note saying what it does take.

Sound files, video files and PDFs are part of your site and go wherever it goes. A YouTube or Vimeo video stays on that service, so that one player depends on the video staying up. GitHub refuses a file over 100 MB, which is the practical reason to keep long video there.

Someone who cannot hear a recording, and the site's search, both need the words. Put a transcript or a summary on the page under the player.

On an object's page the [record layout](collection-from-a-spreadsheet#the-record-layout) uses this player for whatever its `media` field names, so a collection's recordings need no include at all.

---

## Scrollspy Table of Contents

**File:** `nav/scrollspy-toc.html`

Sticky sidebar that auto-generates a table of contents from the headings on the page. Highlights the current section as the reader scrolls.

```
{% raw %}{% include nav/scrollspy-toc.html %}{% endraw %}
```

| Parameter | Default | Description |
|---|---|---|
| `headings` | `h2` | CSS selector for the headings to track. |

By default it tracks `h2` headings. If your sections are `h3`—as on an FAQ page, where each question is a smaller heading—pass the selector explicitly:

```
{% raw %}{% include nav/scrollspy-toc.html headings="h3" %}{% endraw %}
```

Place near the top of your page content (after front matter). On screens under 992px, where the top menu is also folded away behind its button, it is a horizontal list above the content. At wider sizes it moves into a sidebar column and the page's text column narrows to make room. If the page has no matching headings, the component removes itself so no empty sidebar is reserved.

---

## Card: Table of Contents

**File:** `cards/card-toc.html`

Renders a list of text-focused rows from a set of pages.

```
{% raw %}{% assign card_pages = site.pages | where_exp: "page", "page.path contains 'essays/'" %}

{% include cards/card-toc.html rows = card_pages %}{% endraw %}
```

| Parameter | Required | Notes |
|-----------|----------|-------|
| `rows` | yes | A Liquid-assigned collection of pages |
| `heading-level` | no | Heading level of the row titles, 2--6 (default: 3) |
| `compact` | no | `true` gives smaller, closer rows; see below |

Pages should have `title` and `summary` in their front matter for best results. Add `position: 1`, `position: 2`, etc. to control sort order.

### Compact rows

Add `compact=true` for smaller rows set closer together. They suit long lists and documentation indexes, and they also show each page's `topics`, an optional list in its front matter, as bullets under the summary.

```
{% raw %}{% assign card_pages = site.pages | where_exp: "page", "page.path contains 'docs/'" %}

{% include cards/card-toc.html rows = card_pages compact = true %}{% endraw %}
```

Older pages may use `cards/card-toc-compact.html` for this. It still works and gives the same rows.

---

## Card: Stacked

**File:** `cards/card-stack.html`

Wide horizontal cards with larger images, stacked vertically.

```
{% raw %}{% assign stacked_cards = site.pages | where_exp: "page", "page.path contains 'essays/'" %}

{% include cards/card-stack.html cards = stacked_cards %}{% endraw %}
```

| Parameter | Required | Notes |
|-----------|----------|-------|
| `cards` | yes | A Liquid-assigned collection of pages, or a list written in front matter |
| `show-tags` | no | Set to `false` to leave out tag pills |
| `heading-level` | no | Heading level of the card titles (default: 3) |
| `tag-data` | no | `true` writes each card's tags into its HTML, for a script that filters the cards |
| `card-class` | no | Additional CSS class added to each card. `h-card--inset` shows the whole image instead of cropping it |


Cards sort by `position` front matter if present. Pages without `position` appear last.

### Showing who made it

Two optional front-matter fields on the page (or keys on the card object) let a
card carry attribution --- the thing a collaborative site needs most:

| Field | Renders as | Example |
|-------|-----------|---------|
| `kicker` | small uppercase line above the title | `kicker: Casa Fresco Farm` |
| `byline` | italic line under the title | `byline: Seth Matteucci` |

```
{% raw %}---
title: Chess across the Silk Road
byline: Seth Matteucci
summary: Traces of the game's history across old trade routes.
---{% endraw %}
```

Both are optional and collapse to nothing when unset, so existing cards are
unaffected. Use `kicker` for the group a piece belongs to (a farm, a course, a
theme) and `byline` for the people who made it.

---

## Card: Grid

**File:** `cards/card-grid.html`

Traditional card grid layout with balanced text and images.

```
{% raw %}{% assign stories = site.pages | where_exp: "page", "page.path contains 'essays/'" %}

{% include cards/card-grid.html cards = stories %}{% endraw %}
```

| Parameter | Required | Notes |
|-----------|----------|-------|
| `cards` | yes | A Liquid-assigned collection of pages |
| `show-tags` | no | Set to `false` to leave out tag pills |
| `heading-level` | no | Heading level of the card titles, 2--6 (default: 3) |
| `grid-class` | no | Additional CSS class on the grid |
| `tag-data` | no | `true` writes each card's tags into its HTML, for a script that filters the cards |

Cards sort by `position` front matter if present. Pages without `position` appear last.

---


## Gallery Grid

**File:** `nav/gallery-grid.html`

Image-first navigation for collections. Use it when readers are choosing among pages by looking first: project galleries, visual archives, place collections, or exhibit-style indexes. Titles stay visible over the image; summaries reveal on hover or keyboard focus when `show-summary=true`.

```
{% raw %}{% assign gallery_pages = site.pages | where_exp: "page", "page.path contains 'projects/'" %}

{% include nav/gallery-grid.html
  items = gallery_pages
  variant = "mosaic"
  show-summary = false
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `items` | yes | --- | A Liquid-assigned collection of pages or data objects |
| `variant` | no | `mosaic` | `mosaic` gives varied tile sizes; `uniform` keeps all tiles equal; `masonry` keeps each image's own proportions |
| `min-width` | no | `180px` | Minimum tile width before the grid wraps, and the column width under `masonry` |
| `gap` | no | `var(--spacing-xs)` | Space between tiles |
| `max-height` | no | `26rem` | Under `masonry`, the tallest a tile may grow before its image crops |
| `image-field` | no | `thumbnail` | Front matter field to use for images |
| `show-title` | no | `true` | Show titles over images |
| `show-summary` | no | `false` | Show summaries over images |
| `class` | no | --- | Additional CSS class on the gallery wrapper |

Items should have `title`, `thumbnail`, and either `url` or `link`. If an item does not have an image, Xanthan renders a visible warning so the missing field is easy to find.

Pass `heading` and `intro` rather than writing them above the include: the
grid is wider than the text column, so a heading written in the page body
would sit on a different left edge and the two would read as unrelated.

| Parameter | Notes |
|-----------|-------|
| `heading` | Section heading, aligned to the grid's left edge |
| `intro` | Paragraph under the heading; Markdown supported |
| `section-level` | 2--6, level of that heading (default 2) |
| `heading-level` | 2--6, level for each tile title (default 3) |

### The masonry variant

`mosaic` and `uniform` crop every tile to a square. That is right for
screenshots, which are all the same shape to begin with, and wrong for
photographs of things: a scroll is tall, a dish is wide, and squaring them
throws away what the picture tells you for free.

`masonry` lays the tiles out in columns instead, each one keeping its image's
own proportions. Add `gallery-grid--bleed` and the wall runs the full width of
the page rather than stopping at the text measure.

```
{% raw %}{% assign objects = site.pages | where_exp: "p", "p.path contains 'objects/'" %}

{% include nav/gallery-grid.html
  items = objects
  variant = "masonry"
  min-width = "220px"
  show-summary = true
  class = "gallery-grid--bleed"
%}{% endraw %}
```

A single very tall image would otherwise become a column of its own, so images
crop from the centre once a tile reaches `max-height`. Raise it to let tall
objects run their full length; lower it for a more even wall.

Write the heading and introduction in the page body for a bleed gallery rather
than passing `heading` and `intro`. Those align to the grid's left edge, which
here is the edge of the window; a centered introduction above a full-width wall
is what you want instead.

| Class | Notes |
|-------|-------|
| `gallery-grid--wide` | Breaks out of the text column to 64rem, centered |
| `gallery-grid--strip` | Puts each title on a tinted strip along the bottom of its picture, in place of the dark scrim. The pictures are partly grayed until hovered, when the strip grows to show the description and the picture comes up to full color. A touch screen has no hover, so there the pictures are in full color from the start. Suits a gallery of screenshots on a pale band |
| `gallery-grid--bleed` | Runs the full width of the page |

---

## Collection Table

**File:** `nav/collection-table.html`

Every page in a folder as rows: the title first, then whichever front matter fields you name. Readers sort by clicking a column heading and narrow the rows by typing. Use it beside a [Gallery Grid](#gallery-grid) when a collection has grown past the point where looking is enough, and someone needs to find the three glass objects from Syria. It reads the same front matter as the grid and the map, so a new page shows up in all three.

```
{% raw %}{% include nav/collection-table.html
  folder="objects"
  columns="object-date,placename,medium"
  download="/collection.csv"
  class="collection-table--wide"
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `folder` | yes | --- | List the pages under this folder, e.g. `objects` |
| `columns` | no | date, place, medium | Front matter fields, comma-separated, one column each after the title |
| `labels` | no | from the field names | Column headings, comma-separated, in the same order as `columns` |
| `thumbnails` | no | `true` | `false` leaves out the small picture beside each title |
| `filter` | no | `true` | `false` leaves out the filter box |
| `download` | no | --- | Path to a data file to offer beside the table |
| `download-label` | no | `Download the data` | The words on that link |
| `class` | no | --- | Extra classes on the wrapper; `collection-table--wide` breaks out of the text column |
| `id` | no | `collection-table` | Unique ID, needed only when one page holds two tables |

With no `columns`, the table shows `object-date,placename,medium`. A column is headed with its field's name, hyphens removed, unless you pass `labels`. Three fields have friendlier headings: `object-date` is Date, `placename` is Place, and `collection` is Held by. The Date column sorts by each page's `year` when it has one, so "4th century" lands before "1210 CE" and not after it. The filter looks through the cells and also through each page's tags, summary, category, maker and collection, whether or not they have a column.

A table of four or more columns wants more room than the text column gives it. Pass `class="collection-table--wide"`, and pass `heading` and `intro` to the include so they share the table's left edge:

| Parameter | Notes |
|-----------|-------|
| `heading` | Section heading, aligned to the table's left edge |
| `intro` | Paragraph under the heading; Markdown supported |
| `heading-level` | 2--6, level of that heading (default 2) |

Here it is listing this site's sample stories, with their authors and tags as the columns:

{% include nav/collection-table.html
  folder="scrollstories"
  columns="author,tags"
  id="stories-table"
%}

The table is there without JavaScript, in order of title; the script adds the sorting and the filter box. On a phone it scrolls sideways inside its own frame. Give it a folder with no titled pages in it and it prints a visible note saying so.

The pages it lists are usually made by the collection import; see [Collections from a Spreadsheet](collection-from-a-spreadsheet).

---

## Interactive Map

**File:** `nav/map.html`

Leaflet-based map that auto-generates markers from pages with `geo` front matter, and builds each popup from the rest of that page's front matter.

```
{% raw %}{% include nav/map.html
  folder="objects"
  fields="object-date,medium,collection"
  class="map-wrap--wide"
  height="70vh"
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `folder` | no | every page | Map only the pages under this folder |
| `fields` | no | --- | Front matter fields printed in the popup under the place name, comma-separated |
| `image-field` | no | `thumbnail` | Field holding the popup image, falling back to `header-image` |
| `height` | no | `700px` | CSS height |
| `width` | no | `100%` | CSS width |
| `class` | no | --- | Extra classes on the wrapper; `map-wrap--wide` breaks out of the text column |
| `start-coords` | no | fits the markers | Opening center `"[lat, lng]"` |
| `zoom` | no | `4` with `start-coords`, `8` without | Opening zoom with `start-coords`; otherwise the closest the fit may go |
| `id` | no | `site-map` | Unique ID for multiple maps |

Pages appear as markers when they have `geo: [lat, lng]` in their front matter. Optional fields: `placename`, `summary`, `thumbnail` or `header-image`, `alt-text`, and anything named in `fields`. With nothing to draw, the component prints a note saying so rather than an empty box.

---

## Historic Map

**File:** `maps/figure-map.html`

Lays a scanned map over real coordinates and draws GeoJSON on top of it. Sits in the text column like an illustration.

```
{% raw %}{% include maps/figure-map.html
  overlay-image="/assets/images/maps/whipple-1854.webp"
  overlay-bounds="32.45416, -119.73999, 37.10777, -106.34216"
  overlay-alt="Whipple's 1854 survey of a route near the 35th parallel"
  geojson="/assets/data/old-spanish-trail.geojson"
  caption="The Old Spanish Trail, drawn over Whipple's survey."
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `overlay-image` | no | --- | The scanned map to place on the world |
| `overlay-bounds` | with an overlay | --- | `"south, west, north, east"` corners of that scan |
| `overlay-alt` | with an overlay | --- | Description of the scan for screen readers |
| `overlay-opacity` | no | `0.9` | 0--1 |
| `geojson` | no | --- | Path to a GeoJSON file of routes and places |
| `basemap` | no | --- | XYZ tile URL drawn underneath, e.g. OpenStreetMap |
| `basemap-opacity` | no | `0.5` | 0--1 |
| `basemap-attribution` | no | --- | Credit for the basemap |
| `attribution` | no | --- | Credit for the scan and the data |
| `center` | no | fits the overlay | `"lat, lng"` |
| `zoom` | no | fits the overlay | Zoom level |
| `height` | no | `32rem` | CSS height |
| `interactive` | no | `true` | `false` disables panning, zooming, tooltips, and route-marker interactions |
| `map-id` | no | `figure-map` | Needed only if a page holds more than one map |
| `caption` | no | --- | Printed under the map |

Give it an overlay, a GeoJSON file, or both. With neither it says so rather than rendering an empty box.

### What the GeoJSON needs

Any GeoJSON works. These property names are the ones the component reads:

| Property | Used for |
|----------|----------|
| `name` | The hover label, and the value `highlight` matches against |
| `description` | Body of the popup |
| `place` | Small grey line under the popup title |
| `url` | Adds a "More information" link to the popup |

Lines are drawn as routes, points as markers. Anything else in the file is ignored, so a file exported from somewhere else usually works without editing.

### Finding the corner coordinates

`overlay-bounds` is the south, west, north, and east edges of the scan, in decimal degrees. Three ways to get them:

- **The map is already georeferenced somewhere.** Collections that publish through ArcGIS or a tile server state the extent in their metadata; convert it to degrees if it is in Web Mercator.
- **Georeference it yourself.** [Allmaps](https://allmaps.org/) and Map Warper both take a scan, let you pin it to known points, and give you back the corners.
- **Read them off a modern map.** For a map covering a wide area, finding the latitude and longitude of each corner by eye is often close enough.

Expect the fit to be approximate. `overlay-bounds` stretches the image to a rectangle; it cannot correct a projection, and most historic maps use a different one. For an essay about how a mapmaker saw a place, that is usually the honest result — but do not use it to make claims about precise locations.

---

## Story Map

**Files:** `maps/story-map.html`, `maps/story-map-panel.html`, `maps/story-map-panel-end.html`, `maps/story-map-end.html`

The same map, pinned to the viewport while passages of text scroll over it. Each passage can move the map somewhere new.

```
{% raw %}{% include maps/story-map.html map-id="trail"
  overlay-image="/assets/images/maps/whipple-1854.webp"
  overlay-bounds="32.45416, -119.73999, 37.10777, -106.34216"
  overlay-alt="Whipple's 1854 survey of a route near the 35th parallel"
  geojson="/assets/data/old-spanish-trail.geojson"
  center="35.9, -112.0" zoom="6" %}

{% include maps/story-map-panel.html map-id="trail" center="35.688, -105.938" zoom="9" %}
## Santa Fe

Your prose, in ordinary Markdown.
{% include maps/story-map-panel-end.html %}

{% include maps/story-map-panel.html map-id="trail" highlight="Armijo Route" %}
The named route stays bold; everything else dims.
{% include maps/story-map-panel-end.html %}

{% include maps/story-map-end.html %}{% endraw %}
```

`maps/story-map.html` takes every parameter the historic map takes except `caption`, plus:

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `map-id` | **yes** | --- | Unique id; the panels use it to find this map |
| `height` | no | `100vh` | CSS height of the pinned map |
| `heading` | no | --- | Optional heading aligned with the introduction above the full-width map |
| `heading-level` | no | `2` | Heading level, 1–6 |
| `intro` | no | --- | Optional introduction; Markdown supported |

`maps/story-map-panel.html`:

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `map-id` | **yes** | --- | Which map this panel drives |
| `center` | no | --- | `"lat, lng"` the map moves to |
| `zoom` | no | holds | Zoom level to settle at |
| `highlight` | no | --- | A feature's `name`; everything else dims |
| `overlay-image` | no | --- | Swap in a different scan. The old name, `overlay`, still works |
| `overlay-opacity` | no | --- | Set the overlay's opacity, 0--1. The old name, `opacity`, still works |
| `panel-align` | no | `center` | `left`, `right`, or `center` |

The map moves when a panel reaches the middle of the screen. Between panels it holds its last position, and scrolling back up retraces the steps.

> **Close what you open.** `maps/story-map.html` and `maps/story-map-panel.html` each leave a `div` open so your prose stays ordinary Markdown. Every panel needs `maps/story-map-panel-end.html`, and the sequence needs `maps/story-map-end.html`. Without them the rest of the page ends up inside the map.

For a beat with no words --- a wide view between two passages --- use `maps/story-map-step.html`, which takes the same parameters as a panel but renders nothing.

See [The Old Spanish Trail](../../scrollstories/trail/) for all of it working together.

[Maps in a Story](../scrollstories/maps) uses `interactive=false` for a short, passive example. Its two panels move the view as the reader scrolls; the map has no controls or route popups to interrupt the reading.

---

## Breadcrumbs

**File:** `nav/breadcrumbs.html`

Auto-generated navigation trail based on the page's URL path.

```
{% raw %}{% include nav/breadcrumbs.html %}{% endraw %}
```

No parameters. Renders a trail like: Home > Section > Page.

---

## Previous and Next

**File:** `nav/previous-next.html`

Links to the pages on either side of this one in its folder, with a link to the page that lists them all in between. Put it at the end of a page:

```
{% raw %}{% include nav/previous-next.html sort="position" %}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `sort` | no | `title` | The front matter field that puts the pages in order, such as `position` or `date`. A page without the field comes last |
| `layout` | no | this page's own | Which pages count, by their layout |

Nothing is listed by hand, so a new page joins the chain by being in the folder. Pages that use the [record layout](collection-from-a-spreadsheet#the-record-layout) have these links already.

---

## People

**File:** `layout/people.html`

The people behind a site, with a picture, a role, and a way to reach them. Keep the list in a file such as `_data/people.yml`:

```yaml
- name: Ana Ruiz
  role: Project director
  image-path: /assets/images/people/ana-ruiz.jpg
  text: Ana studies water and property in the Rio Grande valley.
  email: ana@example.edu
  group: staff

- name: Ben Whitehorse
  role: Student editor, Spring 2026
  group: students
```

```
{% raw %}{% include layout/people.html people=site.data.people group="staff" %}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `people` | yes | --- | The list. Each person needs a `name`, and can have `role`, `text`, `image-path`, `alt-text`, `email`, `phone`, `office`, `link`, and `group` |
| `group` | no | everyone | Show only the people whose `group` is this |
| `columns` | no | `1` | With `1` the picture sits beside the words; with `2` or `3` it sits above them. On a phone it is always one column |
| `heading-level` | no | `3` | Heading level of each name |

A public site is easy to find by name. Ask people, and students above all, before you publish a photograph or an address.

---

## Feature Row

**File:** `layout/feature-row.html`

A horizontal row with text and a button link. Useful for landing pages or feature lists.

```
{% raw %}{% include layout/feature-row.html
  title="Explore Projects"
  text="See what students have built with Xanthan."
  link="/projects/"
  button="View Projects"
  text-width="50"
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `title` | yes | --- | Heading text |
| `text` | yes | --- | Description text |
| `link` | yes | --- | Button destination URL |
| `button` | no | uses `title` | Button label |
| `text-width` | no | `50` | Percentage width of text area. On a phone the text takes the full width, with the button under it |
| `heading-level` | no | `3` | The title's heading level. Choose the one that follows the heading above it |

---

## Section Band

**Files:** `layout/section.html` and `layout/section-end.html`

A full-width tinted or dark band behind a run of content, used to break a long
page into visually distinct stretches.

Page content normally sits inside a centered column. A band has to span the
whole window, which means stepping outside that column and back in again --- so
this comes as a pair. Put your content between them and write ordinary Markdown
in the middle.

```
{% raw %}{% include layout/section.html style="cool" %}

## Who this is for

Ordinary Markdown goes here---headings, paragraphs, images, other includes.

{% include layout/section-end.html %}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `style` | no | `alt` | `alt`, `cool`, `warm`, or `plain` |
| `width` | no | `content` | `wide` runs headings and grids out to the landing-page width, so the band lines up with a wide opening or gallery beside it. Paragraphs keep the text column's width |

- **`alt`** --- a subtle tint. The everyday band.
- **`cool`** --- a second tint, for when two bands would otherwise sit close
  enough to read as the same interruption twice.
- **`warm`** --- a dark band with light text, for a deliberate change of voice.
- **`plain`** --- no color at all: the page background, with a band's spacing
  and width. Use it with `width="wide"` for a stretch between two bands that
  should start on the same left edge as they do.

**Always close what you open.** A band without its `section-end` will run to
the bottom of the page.

---

## Feature Grid

**File:** `layout/feature-grid.html`

A set of short titled points set side by side instead of stacked. Use it for the
"here's what this gives you" passages that otherwise become a long column of
small headings and paragraphs. It collapses to a single column on phones.

The points live in your page's front matter, so the page body stays short:

```
{% raw %}---
title: About This Project
principles:
  - title: "Open"
    text: "Your site is made of files you control and can move elsewhere."
  - title: "Transparent"
    text: "The structure is visible: content, navigation, and design."
  - title: "Accessible"
    text: "Start with Markdown, then learn the vocabulary of the web."
  - title: "Collaborative"
    text: "Projects can grow through many contributors."
---{% endraw %}
```

Then place it wherever you want the grid to appear:

```
{% raw %}{% include layout/feature-grid.html features=page.principles %}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `features` | yes | --- | Array of `title` / `text` pairs, usually `page.<name>` |
| `columns` | no | `2` | `2` or `3` columns on wide screens |
| `style` | no | `plain` | `plain` sets the points straight on the page; `panels` gives each one its own raised surface |

`text` accepts Markdown, so links and emphasis work inside a point.

Each title is set in capitals over a rule. On a tinted band the points can look flat against the color, and `style="panels"` lifts each one onto a surface in the page's own color. The "Why Xanthan?" band on the Xanthan homepage is set this way:

```
{% raw %}{% include layout/section.html style="cool" %}

## Why this project

{% include layout/feature-grid.html features=page.principles style="panels" %}

{% include layout/section-end.html %}{% endraw %}
```

---

## Page Header (via front matter)

**File:** `layout/page-header.html`

Called automatically by the page layout when `header-image` is in the front matter. You never call it yourself; you add fields to your page. Three tiers control the header's visual weight; five filter modes transform how the background image appears.

```yaml
---
header-image: /assets/images/backgrounds/canyon.jpg
header-tier: section
header-filter: photo
header-title: River Crossings
header-position: center right
---
```

**Tier** controls height and text layout:

| `header-tier` | Height | Text elements |
|---------------|--------|---------------|
| `hero` | 100vh | eyebrow, title, divider, subtitle |
| `section` | 60vh | title only |
| `banner` | 22vh | title only, sans-serif |

**Filter** transforms the background image:

| `header-filter` | Best for |
|-----------------|----------|
| `photo` | Color photos (default) |
| `botanical` | Line-art engravings, dark lines on white background |
| `sketch` | Faint line drawings (boosts contrast before inverting) |
| `woodcut` | Historical color images; preserves natural color |
| `etching` | Line art → dark brown lines on a muted sheet (not inverted) |

**All front matter fields:**

| Field | Default | Notes |
|-------|---------|-------|
| `header-image` | --- | Path to image (required to trigger header) |
| `header-tier` | `hero` | `hero`, `section`, or `banner` |
| `header-filter` | `photo` | See filter table above |
| `header-title` | --- | Title text overlaid on image |
| `header-eyebrow` | --- | Small caps line above title (hero only) |
| `header-subtitle` | --- | Paragraph below title (hero only) |
| `header-divider` | --- | Text between decorative lines (hero only) |
| `header-position` | `center right` | CSS `background-position` value |
| `header-opacity` | tier default | Override image opacity (0–1) |
| `header-zoom` | `cover` | CSS background-size; e.g. `150%` to zoom in |
| `header-height` | tier default | CSS height override; e.g. `60vh` |
---

## Landing Page Sections

The six components below are for a homepage that has to introduce a whole
project, or a person, rather than open a single argument. Each one is a
full-width band that takes its content from front matter, so the page body ends
up as a short list of includes and everything editable sits at the top of the
file.

They are designed to be stacked. A common order is hero, split intro, feature
block, picks, link index --- but nothing requires all six, and a homepage built
from two of them is a perfectly good homepage. A portfolio site usually opens
with **Profile Intro** instead of a hero.

Every band spans the window and re-centres its own contents. To make them all
wider or narrower at once, override one variable in your site's CSS:

```css
:root { --home-measure: 76rem; }
```

---

## Home Hero

**File:** `layout/home-hero.html`

A full-bleed opening image with a headline and, if you want them, buttons.

This is the sibling of **Page Header**, and which one you want depends on where
the opening sits. A page header comes from front matter and is drawn above your
content by the layout. A home hero is a component you place in the page body,
so other sections can follow it directly --- and unlike the page header, it can
carry buttons.

```yaml
{% raw %}---
title: The Silk Road
hero:
  image-path: /assets/images/gate.jpg
  alt-text: The tiled Ata Darvaza gate in Khiva, Uzbekistan
  kicker: A digital exhibition of movement, material, and myth
  title: The Silk Road Was Stranger Than Silk
  text: Games, cosmetics, glass, and religion moved along the same routes.
  buttons:
    - label: Read the Essays
      url: /essays/
    - label: Browse Objects
      url: /objects/
---{% endraw %}
```

```
{% raw %}{% include layout/home-hero.html hero=page.hero %}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `hero` | yes | --- | The front matter block, usually `page.hero` |
| `align` | no | `left` | `left` or `center` |

Inside `hero`: `image-path` (required), `alt-text`, `kicker`, `title`, `text`,
and `buttons` (a list of `label` / `url` pairs). The old names, `image` and
`alt`, still work.

The dark scrim that keeps the headline readable is drawn by the stylesheet, not
baked into your image, so you can drop in any photo without editing it first.

---

## Profile Intro

**File:** `layout/profile-intro.html`

A photograph beside a name, a short bio, and a row of links. The opening block
of a personal or portfolio homepage.

It works alone or with the [profile sidebar](navigation#profile-sidebar).
Alone, it is the whole profile: said once, at the top of the homepage, with
every page left its full width. With `profile_sidebar: true` in `_config.yml`
it is the sidebar's stand-in on small screens: a phone has no room for a
sidebar and shows this block instead, and a wide screen, which has the
sidebar, leaves this block out.

It reads `_data/nav-profile.yml`, the same file the sidebar uses, so a site
can go from one arrangement to the other without editing any data.

```yaml
{% raw %}# _data/nav-profile.yml
image_url: /assets/images/profile/headshot.jpg
alt_text: A photograph of Your Name
name: Your Name
role: Associate Professor of History
description: One or two sentences about who you are and what you do.

links:
  - title: GitHub
    url: https://github.com/you
    icon: fab fa-github
  - title: Email
    url: mailto:you@example.edu
    icon: fas fa-envelope{% endraw %}
```

```
{% raw %}{% include layout/profile-intro.html %}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `profile` | no | `site.data.nav-profile` | An object to use instead of the data file |
| `shape` | no | `rounded` | `rounded` or `circle` |
| `width` | no | `content` | `content` lines the block up with the page's text column; `wide` matches the other landing bands |
| `level` | no | `1` | `2` if the page already has an `h1`, such as one with a page header |

Unlike the other bands here, this one sits on the text column by default. A
portfolio homepage is usually prose with an opening block on top rather than a
stack of bands, and a wider opening reads as off-grid against the paragraph
beneath it. Pass `width="wide"` on a page that really is built from bands.

The name is set as the page's `h1` by default, so the page body should not also
open with a `# Heading` --- that would give the page two.

`role` is optional. The sidebar that `profile_sidebar` adds shows it; the older
`layout: nav-profile` page does not.

Icons come from [Font Awesome](https://fontawesome.com/icons), the same set the
sidebar uses. Links to other sites open in a new tab; internal links, anchors,
and `mailto:` links do not.

---

## Split Intro

**File:** `layout/split-intro.html`

One large claim on the left, the explanation on the right. For an opening
argument where a single sentence carries the point and a paragraph or two does
the qualifying.

```yaml
{% raw %}---
opening_argument:
  kicker: Opening Argument
  title: The Silk Road was not a single road, and it was not only about silk.
  text:
    - The name evokes caravans crossing the breadth of the known world.
    - The history is stranger, and this site follows those threads.
---{% endraw %}
```

```
{% raw %}{% include layout/split-intro.html intro=page.opening_argument %}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `intro` | yes | --- | The front matter block, usually `page.<name>` |

Inside `intro`: `title` (required), `kicker`, and `text`. Write `text` as a list
of paragraphs or as a single string; either works, and both accept Markdown.

---

## Feature Block

**File:** `layout/feature-block.html`

One item given the full width: a large image on one side, its title, summary,
byline, and a link on the other. For the single thing you most want a visitor to
read.

You name the item by its slug --- the folder or file name --- and the component
reads the rest off that page, so the block stays current when the page is
edited.

```
{% raw %}{% include layout/feature-block.html
    collection="essays"
    slug="chess"
    label="Featured Essay"
    cta="Follow the game" %}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `collection` | yes | --- | Folder the item lives in, e.g. `essays` |
| `slug` | yes | --- | The item's folder or file name |
| `label` | no | `Featured` | Small caps kicker above the title |
| `cta` | no | `Read more` | Text on the link at the bottom |
| `image-path` | no | the page's `thumbnail` | Override the image. The old name, `image`, still works |
| `flip` | no | `false` | `true` puts the image on the right |

Read from the item's own front matter: `title`, `summary`, `thumbnail`, and
`author`.

---

## Picks

**File:** `layout/picks.html`

A chosen handful of pages from a collection, shown image-first.

Card grids and gallery grids show everything in a folder, in whatever order the
folder gives. Picks shows the few items you name, in the order you name them ---
which is what lets a homepage make an editorial selection instead of a directory
listing.

```yaml
{% raw %}---
reading_paths:
  - slug: chess
    title: "Games & Play"
    text: Chess, polo, and sport as evidence of cultural movement.
  - slug: greco-buddhist-art
    title: "Faith & Transformation"
    text: Images and beliefs crossing languages and regions.
---{% endraw %}
```

```
{% raw %}{% include layout/picks.html
    items=page.reading_paths
    collection="essays"
    variant="tiles"
    kicker="Reading Paths"
    title="Choose a thread and follow it across cultures." %}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `items` | yes | --- | List of items, each with a `slug` |
| `collection` | yes | --- | Folder the items live in |
| `variant` | no | `tiles` | `strip`, `tiles`, or `feature` |
| `title` | no | --- | Heading above the block |
| `kicker` | no | --- | Small caps label above the heading |
| `columns` | no | by variant | Tiles across on wide screens |

The three variants:

- **`strip`** --- a row of upright thumbnails with the caption underneath. For
  objects, people, or anything where the picture is the identifier. Five across
  by default.
- **`tiles`** --- equal tiles on a dark band, caption laid over the image. For
  themes or routes into the site, where the text does real work. Four across.
- **`feature`** --- like tiles, but the first item gets double height, for an
  editor's-picks block with a clear lead. Two across.

Each item takes `slug` plus any of `label`, `title`, `text`, `image-path`, and
`alt-text`. Most of what you leave out comes from the item's own page: `title`
from its title, `text` from its summary, `image-path` from its thumbnail,
`label` from its `category` if it has one. The old names, `image` and `alt`,
still work.

One deliberate exception: in the `strip` variant, `text` appears only if you
write one. A row of small upright thumbnails has no room for a paragraph under
each, so summaries are not pulled in there automatically.

**Where items are looked up.** Three shapes are tried in order, so this works
whether or not your site uses Jekyll collections: a declared collection matched
on slug, then `<collection>/<slug>/index.md`, then `<collection>/<slug>.md`. If
none match, the page shows a warning box naming what it looked for.

---

## Link Index

**File:** `layout/link-index.html`

A titled block of labelled links, one per row --- the "where to go from here"
section at the foot of a landing page. Each row gives a destination a name and a
sentence, which a plain list of links cannot do.

```yaml
{% raw %}---
explore_links:
  - label: Thematic Essays
    url: /essays/
    text: Read the full set of thematic studies.
  - label: Eurasian Map
    url: /map/
    text: See where the stories sit across Eurasia.
---{% endraw %}
```

```
{% raw %}{% include layout/link-index.html
    links=page.explore_links
    kicker="Explore More"
    title="The collection keeps opening outward." %}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `links` | yes | --- | List of `label` / `url` / `text` entries |
| `title` | yes | --- | Heading for the block |
| `kicker` | no | --- | Small caps label above the heading |

Use it for a handful of major destinations. It is not a substitute for site
navigation.



---

## Peekaboo Background

**File:** `scrollybox/bg.html`

A fixed background image that is revealed as page content scrolls over it, creating a parallax-like effect. Optionally adds a text box that scrolls past the image.

```
{% raw %}{% include scrollybox/bg.html
  height="100vh"
  image-path="/assets/images/backgrounds/pano-1.jpg"
  box-content="Text that scrolls past the image."
  above-box-space="50vh"
  below-box-space="50vh"
  box-align="right"
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `image-path` | yes | --- | Path to image |
| `height` | no | `100vh` | CSS height of the background section. With a text box and no height, it is as tall as the text and its spacing |
| `box-content` | no | --- | Text to scroll past the image; supports Markdown |
| `above-box-space` | no | --- | Space above the text box (e.g. `50vh`) |
| `below-box-space` | no | --- | Space below the text box |
| `box-align` | no | `center` | `left`, `right`, or `center` — horizontal position of text box |
| `background-position` | no | `center` | Which part of the picture to keep in view |
| `title` | no | --- | A page title printed on the picture. It is a level 1 heading, so use it once, at the top of a page |
| `text` | no | --- | A subtitle under the title |

---

## ScrollStory Sequence

**File:** `scrollstory/sequence.html`

Put a short visual story directly into a page. Each photograph stays in view
while its passage moves through ordinary page scrolling, then gives way to the
next scene. The [ScrollStory page]({{ site.baseurl }}/docs/scrollstories/)
uses it to distinguish a photograph scrolling away from one view fading into
another. Readers continue through the introduction without entering or leaving
a separate scrolling area.

Supply an array of scenes, with `image-path`, `alt-text`, `heading`, and `text`:

```yaml
story_scenes:
  - image-path: /assets/images/backgrounds/hike-1.jpg
    alt-text: Rocky slopes beneath a blue sky
    heading: Along the ridge
    text: The path gives us a view across the valley.
  - image-path: /assets/images/backgrounds/lake-1.jpg
    alt-text: Clouds reflected in a lake
    heading: At the water
    text: The same landscape takes on another scale from the shore.
```

```liquid
{% raw %}{% include scrollstory/sequence.html
  scenes=page.story_scenes
  heading="A landscape in two views"
  id="landscape-walk"
  transition="fade"
  show-source=true
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `scenes` | yes | — | Nonempty array; each scene needs `image-path`, `heading`, and `text` |
| `heading` | no | A short walk | Heading above the full-width sequence |
| `intro` | no | empty | Optional introduction; Markdown supported |
| `id` | no | `story-sequence` | Unique ID for this sequence and its headings |
| `heading-level` | no | `2` | Sequence heading level, 1–6 |
| `scene-heading-level` | no | Next level, up to 6 | Heading level for the passages |
| `transition` | no | `scroll` | `scroll` lets each image leave after its card clears; `fade` shows the following image when the current card reaches the top, holding the final image |
| `show-source` | no | `false` | Add a native “See how this is made” disclosure with a complete copyable page |

Each scene's `alt-text` describes its photograph; the scene heading is the
fallback. Passages support Markdown. Cards enter at the bottom and clear the
top before a scrolling image leaves. Scroll mode uses CSS alone. Fade mode
adds a passive page-scroll listener and opacity layers; it never captures wheel
or touch input. The top of the reading area is below a visible navbar.
Reduced-motion, print, and no-JavaScript views keep all the images and passages
readable; reduced-motion and print layouts stack them without pinning.

Styles live in `story-sequence.css`; the viewport-height token in `base.css`
controls the image height and the space that lets each card cross the screen.
`story-sequence.js` handles fade mode. “See how this is made” uses
`layout/source-example.html` and displays the actual scene settings and include,
with no code evaluated in the reader's browser.

For a field report, supply photographs and observations from successive stops
on a walk. For an exhibition, use a detail, the whole object, and its setting.
Keep the sequence short enough to serve the argument around it.

---

## ScrollStory Slides

**File:** `scrollstory/slides.html`

Tell a story one picture at a time. Readers press **Next**, use the arrow keys, or swipe. Slides in a row that use the same picture move around it, so a single painting can carry a whole argument; a new picture fades in. Without JavaScript, and in print, each picture appears with its words below it.

List the slides at the top of the page:

```yaml
slides:
  - image-path: images/map.jpg
    alt-text: "Describe the picture."
    heading: "The whole map"
    text: "What you want to say. *Markdown* works here."
    credit: "Maker, *Title*, date. Collection."
  - image-path: images/map.jpg
    alt-text: "Describe the detail."
    area: "72 73 24 26"
    highlight: "78 85 12 4"
    side: left
    text: "Now look at the corner."
```

Then place them:

```liquid
{% raw %}{% include scrollstory/slides.html
  slides=page.slides
  title=page.title
  intro="A sentence or two under the title."
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `slides` | yes | --- | List of slides from front matter; each needs an `image-path` |
| `title` | yes | --- | Goes on an opening slide of its own |
| `intro` | no | empty | A sentence or two under the title; Markdown works |
| `title-image` | no | first slide's picture | Picture behind the title |
| `id` | no | `slides` | Unique ID; slide 4 can be linked to as `#slides-4` |
| `heading-level` | no | `1` | Level of the title, 1–6; slides use the next level down |

`area` and `highlight` take the same four numbers as an [ImageStory](../scrollstories/pan-zoom) stop.

---

## ImageStory
{: #pan-and-zoom}

**File:** `scrollybox/pan-zoom.html`

Hold one picture in place and move the view around it, going in close as each text box scrolls past. Use it for a map, a painting, or a manuscript page that has several places worth stopping. [ImageStory](../scrollstories/pan-zoom) shows one and explains the list of stops. The [Area Finder](../scrollstories/area-finder) writes that list from boxes you draw on the picture.

```liquid
{% raw %}{% include scrollybox/pan-zoom.html
  image-path="images/my-map.jpg"
  alt-text="Describe the whole picture."
  steps=page.tour
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `image-path` | yes | --- | The picture; up to 4000px wide if you mean to go in close |
| `alt-text` | no | empty | What the whole picture shows; include one |
| `steps` | yes | --- | List of stops from front matter; each can set `area`, `text`, `label`, `highlight`, `side`, and `image` |

For a history of a neighborhood, tour an insurance map block by block. For an art history essay, move from the whole painting to a hand, a letter, and a signature.

---

## ScrollStory components

The `scrollybox/` directory contains additional includes for building ScrollStory narratives. Use the technique guides below when you want the code and settings for a particular effect.

`bg`, `bg-sticky`, and `bg-multi-long` place their text box with `box-align` (`left`, `right`, `center`). In `pan-zoom`, each stop has a `side` instead.

| Include | Purpose |
|---------|---------|
| `scrollybox/bg.html` | Revealed background + optional scrolling text box |
| `scrollybox/bg-sticky.html` | Background stays fixed while text scrolls over it |
| `scrollybox/bg-multi-long.html` | Multiple background sections in sequence |
| `scrollybox/bg-switch.html` | Switch background images as the reader scrolls |
| `scrollybox/bg-ss.html` | Text scrolls beside an image held in place |
| `scrollybox/pan-zoom.html` | One picture held in place while the view moves around it |
| `scrollybox/auto-scroll.html` | Optional, pausable automatic scrolling for demos |
| `maps/story-map.html` | A historic map pinned in place while text scrolls over it |

Technique guides: [Background Scroll Boxes](../scrollstories/bg-scrollbox), [Background Switching](../scrollstories/bg-switch), [Side-Scrolling Text](../scrollstories/side-scroll), [ImageStory](../scrollstories/pan-zoom), and [Peekaboo Images](../scrollstories/peekaboo). For maps, see [Maps in a Story](../scrollstories/maps).

See [Forest]({{ site.baseurl }}/scrollstories/forest/) for the components in an essay and [Trail]({{ site.baseurl }}/scrollstories/trail/) for a story map. [Start Your Own Story](../scrollstories/start-your-story) walks through adapting an example.


## Museum exhibits

The Museum Exhibit starter combines Markdown entries with exhibition rooms.
Use `theme_css: museum` for the museum presentation, or a copy of that theme with
`museum` in its name, such as `my-museum`. Object pages use
`layout: object`, essays `layout: essay`, and rooms `layout: exhibition`.
Each layout builds the opening from front matter and leaves the body for Markdown.

### Museum opening and sections

The homepage opening reads `hero` (kicker, title, text), `spotlight` (an object
folder name), and optional `spotlight-note` from the page's front matter.
The section pair lets you arrange prose and collection components in bands.
Always close a section before opening another.

```liquid
{% raw %}{% include museum/home-opening.html %}
{% include museum/section.html tone="tint" %}

## Objects and belief

These objects place everyday practices beside larger claims about the world.

{% include museum/exhibition-grid.html collection="exhibitions" limit=3 %}
{% include museum/section-end.html %}{% endraw %}
```

| Include | Parameters and defaults | Use |
|---|---|---|
| `museum/home-opening.html` | None; reads page front matter | Homepage spotlight and collection counts |
| `museum/section.html` | `tone`: plain (default), tint, dark | Open a band for Markdown content |
| `museum/section-end.html` | None | Close the matching section |
| `museum/object-grid.html` | `collection` or `items` required; `filters`: true; `limit`: all; `heading-level`: 2 | Browse objects with region and period filters |
| `museum/exhibition-grid.html` | `collection` or `items` required; `limit`: all; `heading-level`: 2 | List themed rooms |
| `museum/essay-grid.html` | `collection` or `items` required; `limit`: all; `feature`: true; `heading-level`: 2 | Present interpretive essays |
| `museum/ribbon.html` | `collection` or `items` required | A compact chronological preview |
| `museum/timeline.html` | `collection` or `items` required | The full chronological collection |
| `museum/routes.html` | `limit`: all; `heading-level`: 2 | Guided routes from `_data/routes.yml` |
| `museum/era.html` | `year` required (integer; negative for BCE); `label`: false | Period label used by museum components |
| `museum/footer.html` | None; reads `site.museum.credit` and `site.museum.course` | Footer selected automatically when `museum:` is configured |

For example, a material-culture class can curate a vessels room by adding
object slugs and interpretive notes to an exhibition page, then show the room
on the homepage with the exhibition grid above. Adding an object does not
require maintaining a second list for the timeline.

### Pictures and interpretation within essays

```liquid
{% raw %}{% include essay/figure.html image-path="images/detail.jpg" alt-text="Incised marks on the base" caption="Marks of ownership." size="wide" %}
{% include essay/object.html slug="bowl-with-dragons" note="Compare the decoration with the marks on the base." %}
{% include essay/look-closer.html title="Look closer: ownership" text="What evidence would distinguish an owner's mark from a maker's mark?" %}{% endraw %}
```

| Include | Parameters and defaults | Use |
|---|---|---|
| `essay/figure.html` | `image-path`, `alt-text` required; `caption` optional; `size`: normal (small, normal, wide, full) | Captioned, expandable image |
| `essay/object.html` | `slug` required; `note`: object's summary | Link an argument back to its catalog entry |
| `essay/look-closer.html` | `title`, `text` required; `image-path`, `alt-text` optional (supply both together) | A native expandable panel with Markdown text |

In an essay about ownership, show a detail photograph, ask readers to inspect
its marks in a look-closer panel, and link back to the full object entry.

---

## Editorial Demo

**File:** `layout/editorial-demo.html`

Put a passage beside its source so readers can see how ordinary writing and includes shape a page. Three views use the actual standalone figure, pull quote, and callout components; a fourth sets the passage's fonts from the two lines of a theme stylesheet that control them. With JavaScript, readers can edit headings, paragraphs, and the include together and see local changes. Without it, all four examples and their source remain visible.

Use it on a landing page introducing Xanthan, or in a teaching page where students compare a text file with its published result.

The demonstration band opens with its own heading and explanation before the tabs. Use `demo-heading` and `demo-intro` to tell readers what they are comparing and invite a small edit. `demo-heading-level` follows the opening heading by default and can be set explicitly for another page outline.

The introduction stays on the page background, with a serif headline, an optional lead paragraph, and an optional illustration beside the text. The illustration uses the standard figure include and stacks below the introduction on phones. The tabbed examples sit in a contrasting band using the theme's warm-section colors, with a smaller source font on desktop. Phone editors retain a full-size input font for comfortable reading and editing. The note view has style and heading-level selectors that update the same source file; source edits update the selectors in turn.

```liquid
{% raw %}{% include layout/editorial-demo.html
  heading="Make a place for your fieldwork"
  heading-level=2
  kicker="An illustrated opening"
  lead="Give your materials a website you can shape and keep."
  intro-image-path="/assets/images/site/xanthan-gum.png"
  intro-alt-text="A wooden bowl of xanthan gum with a measuring scoop"
  intro-caption="The other xanthan. Photo by Mhgunning, CC0."
  demo-heading="A page, and the text behind it"
  demo-intro="Compare the page with its text file, then change a heading to see the result."
  story-heading-level=3
  image-path="/assets/images/site/default.jpg"
  alt-text="A sample photograph from the site"
  caption="A photograph with a caption you can revise."
  primary-url="/docs/getting-started/templates"
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `heading` | yes | — | Opening statement, rendered by the component. Not needed with `part="demo"` |
| `heading-level` | no | `1` | Opening heading level, 1–6 |
| `kicker` | no | empty | Small label above the opening heading |
| `lead` | no | empty | Prominent opening paragraph; Markdown supported |
| `intro` | no | empty | Introduction; Markdown supported |
| `intro-image-path` | no | empty | Illustration beside the introduction; separate from the editable figure |
| `intro-alt-text` | no | `intro-caption` | Description of the opening illustration |
| `intro-caption` | no | empty | Opening illustration caption; Markdown supported |
| `intro-link-url` | no | empty | A link under the introduction, such as `#editorial-demo` when the demonstration sits further down the page |
| `intro-link-label` | no | See how a page is written | Label for that link |
| `id` | no | `editorial-demo` | Set a unique ID if using more than one on a page |
| `part` | no | both | `opening` renders only the introduction; `demo` renders only the demonstration band |
| `demo-heading` | no | A page, and the text behind it | Heading above the examples |
| `demo-heading-level` | no | Next level after opening, up to 6 | Demonstration heading level, 1–6 |
| `demo-intro` | no | Sample explanation | Introduction before the tabs; Markdown supported |
| `story-heading` | no | Reading a landscape | Title of the sample passage |
| `story-heading-level` | no | `2` | Sample heading level, 1–6 |
| `story-text` | no | Sample landscape paragraph | Opening prose across all four views |
| `section-heading` | no | Look closer | Heading following the component |
| `section-heading-level` | no | Next level after story heading | Section heading level, 1–6 |
| `section-text` | no | Sample closing paragraph | Prose following the component |
| `image-path` | yes | — | Site-root or relative image path. Not needed with `part="opening"` |
| `alt-text` | no | caption | Description of the image for screen readers |
| `caption` | no | empty | Initial caption; plain text recommended |
| `quote-text` | no | Every landscape has a history. | Pull quote from the passage |
| `note-title` | no | Reading the evidence | Contextual note heading |
| `note-text` | no | Sample source note | Context set apart from the main prose |
| `primary-url` | no | empty | Main next-step link |
| `primary-label` | no | Choose a starter site | Main link label |
| `secondary-url` | no | empty | Optional second link |
| `secondary-label` | no | Explore real sites | Second link label |

The live editor recognizes Markdown headings and paragraphs, up to one of the shown includes, quoted plain-text values, a heading-level integer from 1 to 6 (quoted or unquoted), images from the same site, and percentage widths. All six heading levels have distinct sizes in the preview. Readers can reorder the include within the prose, or remove it to see the passage on its own. In the fonts view it reads only `--font-heading` and `--font-body`, each a list of font names, and applies them to that one preview. It does not execute visitor-supplied Liquid, HTML, or other CSS, and edits are never saved to the site. For full Markdown and other width units, edit the real page using the underlying components.

The introduction and the demonstration can sit apart, with other sections between them. Call the include twice: once with `part="opening"` and the opening parameters, and once with `part="demo"` and the rest. Give the first call its own `id` so the two don't share one.

```liquid
{% raw %}{% include layout/editorial-demo.html
  part="opening"
  id="opening"
  heading="Make a place for your fieldwork"
  lead="Give your materials a website you can shape and keep."
%}

## Why this matters

A section of your own, between the two.

{% include layout/editorial-demo.html
  part="demo"
  image-path="/assets/images/site/default.jpg"
  caption="A photograph with a caption you can revise."
%}{% endraw %}
```

The Xanthan homepage works this way: the opening comes first, the reasons for the approach follow, and the demonstration comes after them. It supplies its introduction and sample passage from an `opening` object in front matter, then passes those values to this include. Its opening illustration is a CC0 photograph of xanthan gum; the caption links to the source. For an illustrated opening, pass `intro-image-path`, `intro-alt-text`, and `intro-caption`; omit the image path to keep a text-only introduction. The component's styles live in `editorial-demo.css`; its local editor and keyboard tab behavior live in `editorial-demo.js`.

---

## Source Example

**File:** `layout/source-example.html`

Keep a visual example readable first, with its copyable source available in a
keyboard-operable disclosure. The ScrollStory page uses it beneath the
photographs and for a short map passage. The source wraps and grows with the
page, rather than introducing another scrollable panel.

```liquid
{% raw %}{% capture example_source %}
### At the water

The same landscape takes on another scale from the shore.
{% endcapture %}
{% include layout/source-example.html
  source=example_source
  label="See how this is made"
  intro="The passage above, as it appears in the page file."
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `source` | yes | — | Source string, displayed as escaped text |
| `label` | no | See how this is made | Native disclosure label |
| `intro` | no | empty | Context for the fragment; Markdown supported |

For source containing Liquid instructions, put those instructions inside a
Liquid raw/endraw pair within the capture so Jekyll displays them instead of
running them. A missing source produces a visible warning. This component
needs no JavaScript; its styles live in `source-example.css`.

---

## ScrollStory Source Demo

**File:** `scrollstory/source-demo.html`

Use a scrolling story beside its editable source for a teaching page or workshop. Readers choose **See and edit the text** to change the prose, image order, and text position locally, then return to the wide reading view. The [ScrollStories introduction]({{ site.baseurl }}/docs/scrollstories/) uses `scrollstory/sequence.html` instead, so its demonstrations stay in ordinary page flow.

Put two to four scenes in the page's front matter:

```yaml
story_scenes:
  - image-path: /assets/images/backgrounds/hike-1.jpg
    alt-text: Rocky slopes under a blue sky
    heading: A first view
    text: The hillside draws the eye toward the horizon.
  - image-path: /assets/images/backgrounds/lake-1.jpg
    alt-text: Clouds reflected in a lake with a small boat
    heading: A second look
    text: Water gives the horizon a reflection and the scene another scale.
```

Then place the example in the page:

```liquid
{% raw %}{% include scrollstory/source-demo.html
  scenes=page.story_scenes
  heading="Read the landscape in two views"
  heading-level=2
  story-heading-level=3
%}{% endraw %}
```

| Parameter | Required | Default | Notes |
|-----------|----------|---------|-------|
| `scenes` | yes | — | Array of two to four scenes; fields below |
| `heading` | no | Shape a story as you read | Component heading, aligned with the wide preview |
| `heading-level` | no | `2` | Component heading level, 1–6 |
| `story-heading-level` | no | `2` | Initial level of the scene headings, 1–6 |
| `id` | no | `story-demo` | Unique ID when placing several examples on a page |
| `story-id` | no | `my-story` | Matching `bg-id` in the displayed source |
| `box-align` | no | `left` | `left`, `center`, or `right` |

Each scene takes `image-path`, `heading`, and `text`. Give it an `alt-text` description too; the heading is the fallback. Text can contain Markdown headings and paragraphs. Use images already in the site.

The copyable fragment uses `scrollybox/bg-multi-long.html`, `bg-switch.html`, and `bg-multi-long-end.html`. The contained preview models those includes in its own scroll region; a real story fills the page. It recognizes only that pattern, two to four images, basic headings and paragraphs, and local image paths. It never evaluates visitor Liquid or HTML. Invalid source preserves the last working preview. Without JavaScript, all the scenes, images, and complete source are visible. The editor toggle is a keyboard-operable button with an expanded state; on phones the editor opens below the story. Scrolling works with touch, a pointer, or the keyboard; the preview introduces no automatic movement.

The include, stylesheet (`story-demo.css`), and script (`story-demo.js`) sync to all starters. `demo-source.js` also supplies the restricted source reader for the homepage's editorial example. Supply your own scenes or use `demo-scenes` from Forest's front matter. The full Forest essay keeps its prose in the page body, and its photographs travel with the synced directory. The source preview's `data-toc-ignore` attribute keeps editable headings out of the host page's table of contents.

---
layout: default
title: Pages & Front Matter
date: 2026-02-14
---

{% include nav/scrollspy-toc.html %}

# Pages & Front Matter

Every page on your site is a plain text file with an `.md` extension. The file has two parts: a **front matter** block at the top (settings for the page) and the **content** below it (what people read). The front matter is short, and it decides most of how the page looks, where it shows up in menus, and how the rest of the site refers to it.

---

## Adding a new page

On your repository page on GitHub:

1. Click **Add file**, then **Create new file**
2. Name it ending in `.md` (e.g. `my-new-page.md`)
3. Add front matter at the top:
   ```yaml
   ---
   title: My New Page
   layout: default
   ---
   ```
4. Write your content below the front matter
5. Click **Commit changes...**

The page is live at `/my-new-page` once GitHub rebuilds. To put it in a menu, see [Navigation](navigation).

If the page needs a folder of its own, as an essay with its own pictures does, use [the editor](../getting-started/first-edit#when-to-use-the-editor). The quickest way is to copy the folder of a page you already have and rename the copy.

## The front matter block

Front matter is the section between two lines of triple dashes at the very top of a file. It is written in YAML, which here means one `key: value` pair to a line, and it tells Jekyll how to handle the page.

```yaml
---
title: My Page Title
layout: default
date: 2026-01-15
---
```

Without this block, Jekyll won't recognize the file as a page. The three dashes on their own lines are required.

---

## Front matter fields

### Essential fields

Every page should have these:

| Field | Example | What it does |
|-------|---------|--------------|
| `title` | `title: River Towns` | Page title, used in the browser tab and navigation cards |
| `layout` | `layout: default` | Controls the page template (see [Layouts](#layouts) below) |

### Common fields

| Field | Example | What it does |
|-------|---------|--------------|
| `date` | `date: 2026-01-15` | Publication date, used for sorting |
| `author` | `author: Jane Smith` | Shown on essay, object, and record pages. To name an author on a card, use `byline` |
| `summary` | `summary: A brief overview...` | Short description used in cards and map popups |

### Header image fields

Add a full-width header image to any page. The `header-tier` controls visual weight; `header-filter` transforms how the image appears.

| Field | Example | What it does |
|-------|---------|--------------|
| `header-image` | `header-image: /assets/images/canyon.jpg` | Path to header image (required to show a header) |
| `header-tier` | `header-tier: section` | `hero` (full height), `section` (60vh), or `banner` (22vh) |
| `header-filter` | `header-filter: photo` | `photo`, `botanical`, `sketch`, `woodcut`, or `etching` |
| `header-title` | `header-title: River Crossings` | Title overlaid on the image |
| `header-eyebrow` | `header-eyebrow: Part One` | Small caps line above title (hero only) |
| `header-subtitle` | `header-subtitle: A story of...` | Paragraph below title (hero only) |
| `header-divider` | `header-divider: ✦` | Text between decorative lines (hero only) |
| `header-position` | `header-position: center right` | CSS `background-position` — which part of the image to show |
| `header-opacity` | `header-opacity: 0.4` | Override image opacity (0–1) |
| `header-zoom` | `header-zoom: 150%` | Zoom in; shows less of the image but larger |
| `header-height` | `header-height: 60vh` | Override the tier's default height |
| `header-caption` | `header-caption: Photo by Ana Ruiz` | A caption or credit for the picture |

### Navigation and organization fields

| Field | Example | What it does |
|-------|---------|--------------|
| `toc-section` | `toc-section: essays` | Groups the page under a section in nav-left layouts |
| `order` | `order: 3` | Controls sort order within a section |
| `thumbnail` | `thumbnail: images/thumb.jpg` | Image used in navigation cards |
| `alt-text` | `alt-text: A stone bridge` | Describes the thumbnail for readers who cannot see it |
| `thumbnail-position` | `thumbnail-position: center top` | Which part of the thumbnail a card shows |
| `thumbnail-zoom` | `thumbnail-zoom: 150%` | Enlarges the thumbnail inside its card |
| `position` | `position: 2` | Order among cards; lower numbers come first |
| `kicker` | `kicker: Oral history` | Small line above the title on a card |
| `byline` | `byline: Ana Ruiz` | Line under the title on a card |
| `published` | `published: false` | Keeps the page off the site until you delete the line |
| `tags` | `tags: [mapping, history]` | Categorizes pages; see [Tags](tags) |
| `autoscroll` | `autoscroll: true` | Enables hands-free auto-scroll (press P to start/pause); ScrollStory pages only; off by default |
| `redirect-to` | `redirect-to: /docs/scrollstories/` | Forwards an old page URL to another path on this site, including the site's base path |
| `searchable` | `searchable: false` | Leaves an alias or other utility page out of site search |

For a moved page, keep its old file with `redirect-to`, `searchable: false`, and a normal Markdown link to the destination as a fallback. Use a site-root path beginning with `/`; canonical and social URLs point to the destination too.

### Geographic fields

For pages that should appear on an [interactive map](navigation#interactive-maps):

| Field | Example | What it does |
|-------|---------|--------------|
| `geo` | `geo: [35.08, -106.65]` | Latitude and longitude coordinates |
| `placename` | `placename: Albuquerque` | Location name shown in map popup |

### Full example

```yaml
---
title: Acequia Landscapes
layout: default
date: 2026-01-20
author: Carlos Medina
summary: How community irrigation systems shaped settlement patterns in the Rio Grande Valley.
header-image: /assets/images/acequia.jpg
header-tier: section
header-filter: photo
header-title: Acequia Landscapes
header-position: center right
tags: [landscape, water, community]
geo: [34.52, -105.97]
placename: Manzano
---
```

---

## Layouts

The `layout` field determines how the page renders. Xanthan includes several:

| Layout | Use case |
|--------|----------|
| `default` | Standard page with top navbar---what most pages use |
| `scrollstory` | Full-screen scrolling narrative with background images |
| `nav-left` | Page with a left sidebar listing pages by their `toc-section` |
| `nav-profile` | Page with a profile sidebar (image, bio, links) |
| `record` | One object in a collection: its picture, title and facts, built from the front matter, with your writing underneath |

Most pages use `default`. (`xanthan` is an older name for the same layout and still works.) The other layouts are documented in [Navigation](navigation), [ScrollStories](../scrollstories/), and [Collections from a Spreadsheet](collection-from-a-spreadsheet).

---

## Writing content with Markdown

Below the front matter, you write in Markdown: ordinary text with a few marks for formatting, far simpler than HTML and turned into HTML for you. The essentials:

```markdown
# Heading 1
## Heading 2
### Heading 3

Regular paragraph text. **Bold** and *italic* work as you'd expect.

- Bulleted list item
- Another item

1. Numbered list
2. Second item

[Link text](https://example.com)

> Blockquote for quoted material
```

Markdown was designed to be readable as it stands, so a page in progress looks like a typed manuscript and not like code. If you're new to it, the [Markdown Tutorial](https://www.markdowntutorial.com/) takes about ten minutes, and the [Markdown Cheat Sheet](https://www.markdownguide.org/cheat-sheet) is worth keeping open while you write.

---

## File naming

Page filenames become URLs. A file at `projects/river-survey.md` becomes `yoursite.com/projects/river-survey`. Some guidelines:

- **Use lowercase** and **hyphens** (not spaces or underscores): `my-page.md`
- **Keep names short** but descriptive: `acequia-landscapes.md` not `my-essay-about-acequias-in-new-mexico-final-v2.md`
- **Use `index.md`** for the default page in a folder: `projects/index.md` becomes `yoursite.com/projects/`

---

## Special content: includes

Xanthan adds "includes" to Markdown. These are ready-made components for images, alerts, audio players, and more, and you place one in a page with a short block in Liquid tag syntax:

```
{% raw %}{% include images/figure.html
  image-width="40%"
  image-path="/assets/images/photo.jpg"
  caption="A descriptive caption"
%}{% endraw %}
```

See the [Component Library](component-library) for every available include with parameters and examples.

---

## Next steps

- [Images](images) --- placing and formatting images on your pages
- [Typography](typography) --- text formatting, lists, and block elements
- [Navigation](navigation) --- how pages connect through menus, cards, and sidebars

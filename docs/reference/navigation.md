---
title: Navigation
layout: default
date: 2026-02-14
example_cards:
  - title: "River Systems and Settlement"
    summary: "How waterways shaped the geography of early towns along the Rio Grande."
    link: "#"
    position: 1
  - title: "Acequia Landscapes"
    summary: "Community irrigation networks and their role in shaping land use patterns."
    link: "#"
    position: 2
  - title: "Mining Towns and Their Aftermath"
    summary: "The boom-and-bust cycles that defined the built environment of the mountain West."
    link: "#"
    position: 3
---

{% include nav/scrollspy-toc.html %}

# Navigation

As a site grows beyond a handful of pages, navigation becomes an argument about what matters and how things relate. Xanthan has several ways to get around a site: a menu bar across the top, card directories that build themselves, sidebars, and interactive maps. They can be used together. A class project might use a top navbar for site-wide structure, cards on a landing page, a left sidebar for browsing essays, and a map for geographic context.

---

## Top navigation bar

The horizontal menu at the top of every page is controlled by a single YAML file: `_data/nav-top.yml`. There is no HTML in it. It is a structured list of titles and URLs.

### Basic structure

```yaml
- title: "About"
  url: "/about"

- title: "Research"
  items:
    - title: "Overview"
      url: "/research/"
    - title: "Current Projects"
      url: "/research/current"
    - title: "Publications"
      url: "/publications"

- title: "Contact"
  url: "/contact"
```

This creates three menu entries: a direct link to About, a Research dropdown with three items, and a direct link to Contact.

### Two types of menu items

**Dropdown menus** group related pages under a label:

```yaml
- title: "Research"
  items:
    - title: "Overview"
      url: "/research/"
    - title: "Publications"
      url: "/publications"
```

**Direct links** go straight to a page with no dropdown:

```yaml
- title: "About"
  url: "/about"
```

### Adding dividers

Horizontal lines inside a dropdown help organize long menus:

```yaml
- title: "Content"
  items:
    - title: "Typography"
      url: "/reference/typography"
    - title: "Images"
      url: "/reference/images"

    - divider: true

    - title: "Previewing Locally"
      url: "/reference/working-locally"
```

### Adding headings

A heading labels a group of links inside a dropdown. It appears as a small line of capitals, and the links under it step in slightly so they read as its group. A heading is a label, not a link. The group ends at the next divider or the next heading.

```yaml
- title: "ScrollStories"
  items:
    - title: "What ScrollStories Are"
      url: "/docs/scrollstories/"

    - divider: true

    - heading: "Demos"
    - title: "Seedling: A Simple Essay"
      url: "/scrollstories/seedling"
    - title: "Trail: A Story Map"
      url: "/scrollstories/trail"
```

### Editing the menu in GitHub

The top menu is controlled by one data file, `_data/nav-top.yml`.

1. In your repository, open the `_data` folder and click `nav-top.yml`
2. Click the pencil icon (✏️) to edit it
3. Follow the pattern of the existing entries:
   ```yaml
   - title: "My New Page"
     url: "/my-new-page"
   ```
4. Click **Commit changes...**

### Common tasks

**Add a link to an existing menu** --- add another `- title:` / `url:` pair under `items:`, matching the indentation (4 spaces):

```yaml
- title: "Research"
  items:
    - title: "Overview"
      url: "/research/"
    - title: "Datasets"
      url: "/datasets"
```

**Create a new dropdown** --- add a new top-level entry with `items:`:

```yaml
- title: "Teaching"
  items:
    - title: "Courses"
      url: "/teaching/courses"
    - title: "Advising"
      url: "/teaching/advising"
```

**Remove a menu** --- delete the entire block, from `- title:` through all its `items:`.

**Rename a menu** --- change the `title:` text. The URL stays the same.

### URL guidelines

For pages on your site, always start with `/`:

```yaml
url: "/about"              # Correct
url: "/essays/tutorial"    # Correct
url: "about"               # Wrong - missing /
url: "about.md"            # Wrong - don't include .md
```

For external sites, use the full URL:

```yaml
url: "https://github.com/your-project"
```

URLs map directly to your file structure: `essays/tutorial.md` becomes `/essays/tutorial`. Folders with an `index.md` use a trailing slash: `projects/index.md` becomes `/projects/`.

### YAML syntax reminders

- **Indentation matters.** Use spaces, not tabs. Items under `items:` should be indented exactly 4 spaces.
- **Quotes are safer.** Always quote titles and URLs to avoid issues with special characters.
- **Space after colons.** `title: "Text"` works; `title:"Text"` breaks.

If your navigation disappears after an edit, paste your file into a [YAML validator](https://www.yamllint.com/) to spot syntax errors.

### Complete example

```yaml
- title: "About"
  url: "/about"

- title: "Research"
  items:
    - title: "Overview"
      url: "/research/"
    - title: "Current Projects"
      url: "/research/current"
    - title: "Publications"
      url: "/publications"

- title: "Teaching"
  items:
    - title: "Courses"
      url: "/teaching/courses"
    - title: "Advising"
      url: "/teaching/advising"

- title: "Contact"
  url: "/contact"
```

---

## Card-based navigation

Cards turn a list of items into a visual directory. Each card has a title, a summary, a link, and an image if you want one. There are four layouts and two ways to supply the data.

### Defining cards in your front matter

The most direct way to understand cards is to write the data in your page's front matter and see what each field becomes on the page.

```yaml
---
title: Readings
layout: default
cards:
  - title: "River Systems and Settlement"
    summary: "How waterways shaped the geography of early towns along the Rio Grande."
    link: "#"
    position: 1
  - title: "Acequia Landscapes"
    summary: "Community irrigation networks and their role in shaping land use patterns."
    link: "#"
    position: 2
  - title: "Mining Towns and Their Aftermath"
    summary: "The boom-and-bust cycles that defined the built environment of the mountain West."
    link: "#"
    position: 3
---
```

In the page body, assign that list to a variable and pass it to a card include:

```
{% raw %}{% assign my_cards = page.cards %}
{% include cards/card-toc.html rows = my_cards %}{% endraw %}
```

{% assign example_cards = page.example_cards %}
{% include cards/card-toc.html rows = example_cards %}

This suits a curated reading list, a set of external links, or any collection where the items don't each need a page. You decide what appears and in what order.

---

### Getting cards from a folder

If your items are actual pages on your site, you can gather them automatically from a folder instead of listing them individually:

```
{% raw %}{% assign card_pages = site.pages | where_exp: "page", "page.path contains 'essays/'" %}

{% include cards/card-toc.html rows = card_pages %}{% endraw %}
```

{% assign card_pages = site.pages | where: "layout", "scrollstory" %}

{% include cards/card-toc.html rows = card_pages %}

Change `essays/` to whatever folder your pages live in. `where_exp` collects every page whose path contains that string. As you add or edit pages in the folder, the cards update on their own.

Each page controls its own card through its front matter:

```yaml
---
title: River Towns
author: Carlos Medina
summary: How waterways shaped the geography of early towns along the Rio Grande.
thumbnail: images/river-card.jpg
position: 1
tags:
  - settlement
  - water
---
```

There is nothing to set on the cards themselves. Each one is made from its page.

---

### Card styles

The same data can render in several different collection layouts. Swap the include file to change the style.

#### TOC cards

Compact text rows with a right-arrow. No images required. Best for long lists, reading indexes, or any collection where images aren't necessary.

{% assign toc_demo = site.pages | where: "layout", "scrollstory" %}
{% include cards/card-toc.html rows = toc_demo %}

```
{% raw %}{% include cards/card-toc.html rows = card_pages %}{% endraw %}
```

#### Stack cards

Wide horizontal cards with the image on the left. Good when images help readers recognize items before clicking.

{% assign stacked_cards = site.pages | where: "layout", "scrollstory" %}
{% include cards/card-stack.html cards = stacked_cards %}

```
{% raw %}{% include cards/card-stack.html cards = card_pages %}{% endraw %}
```

#### Grid cards

Vertical cards in a grid, image on top. Works well for galleries or when the image is the primary identifier.

{% assign grid_cards = site.pages | where: "layout", "scrollstory" %}
{% include cards/card-grid.html cards = grid_cards %}

```
{% raw %}{% include cards/card-grid.html cards = card_pages %}{% endraw %}
```


#### Gallery grid

Use the gallery grid when the image is the main way readers choose where to go. It is still navigation: each tile links to a page or external item. Use `variant="uniform"` when every item should have the same visual weight; use `variant="mosaic"` only when varied tile sizes are part of the editorial design. Titles stay visible over the image, while summaries reveal on hover or keyboard focus.

{% assign gallery_cards = site.pages | where: "layout", "scrollstory" | where_exp: "p", "p.path contains 'scrollstories/'" %}
{% include nav/gallery-grid.html items = gallery_cards %}

```
{% raw %}{% include nav/gallery-grid.html items = card_pages %}{% endraw %}
```

---

### Front matter fields

These fields are read from each page or data item to populate the card:

| Field | Used by | What it does |
|-------|---------|--------------|
| `title` | All | Required. The card heading. |
| `summary` | All | Short description. Stack and Grid also try `description`, then auto-excerpt. |
| `thumbnail` | Stack, Grid, Gallery Grid | Path to the card or gallery image. |
| `position` | All | Sort order. Lower numbers appear first. |
| `tags` | Stack, Grid | Tag pills at the bottom of the card. |
| `alt-text` | Stack, Grid, Gallery Grid | Optional description of the image for screen readers. If absent, the title is used. |
| `link` | All | Override URL. Useful for external links. If absent, uses `url`. |

---

### Include parameters

**`card-toc.html`** --- text-only rows:

| Parameter | What it does |
|-----------|--------------|
| `rows` | The list of page or data objects to display |

**`card-stack.html`** --- horizontal image-left cards:

| Parameter | Default | What it does |
|-----------|---------|--------------|
| `cards` | (required) | The list of page or data objects to display |
| `show-tags` | `true` | Whether to show tag pills |
| `tag-data` | `false` | Add `data-tags` attributes for JavaScript tag filtering |
| `card-class` | — | Additional CSS class added to each card. `h-card--inset` shows the whole image instead of cropping it to fill the card's left edge, which suits screenshots and diagrams |

**`card-grid.html`** --- vertical image-top grid:

| Parameter | Default | What it does |
|-----------|---------|--------------|
| `cards` | (required) | The list of page or data objects to display |
| `show-tags` | `true` | Whether to show tag pills |
| `tag-data` | `false` | Add `data-tags` attributes for JavaScript tag filtering |
| `grid-class` | — | Additional CSS class on the grid wrapper |


**`nav/gallery-grid.html`** --- image-first linked mosaic:

| Parameter | Default | What it does |
|-----------|---------|--------------|
| `items` | (required) | The list of page or data objects to display |
| `variant` | `mosaic` | Use `mosaic` for varied tile sizes or `uniform` for equal tiles |
| `min-width` | `180px` | Minimum tile width before the grid wraps |
| `gap` | `var(--spacing-xs)` | Space between image tiles |
| `image-field` | `thumbnail` | Front matter field to use for the image |
| `show-title` | `true` | Whether to show titles over images |
| `show-summary` | `false` | Whether to show summaries over images |
| `class` | — | Additional CSS class on the gallery wrapper |

---

## Left sidebar navigation

The left sidebar provides persistent navigation for all pages in a folder, visible while reading any page in that section. Useful for course projects, documentation, or any collection where readers need to jump between related pages.

**[The left nav demo](../navigation/nav-left-demo)** shows this layout on a working page.

### Setting it up

**1.** Set the layout in each page's front matter:

```yaml
---
layout: nav-left
title: Your Page Title
---
```

**2.** Define navigation sections in `_data/nav-sections.yml`:

```yaml
sections:
  - name: essays
    display: "Student Essays"
  - name: resources
    display: "Resources"
```

**3.** Assign pages to sections using `toc-section` and `order`:

```yaml
---
layout: nav-left
title: River Towns
toc-section: essays
order: 3
---
```

Pages are automatically grouped by `toc-section` and sorted by `order`.

### Customization

Edit `assets/css/nav-left.css` to change sidebar width (default: 25vw), colors, fonts, or spacing.

### File structure

```
_layouts/nav-left.html          # Layout template
_data/nav-sections.yml          # Section configuration
assets/css/nav-left.css         # Sidebar styling
_includes/nav/nav-left.html     # Navigation component
```

---

## Profile sidebar

A profile sidebar is the plan a great many academic sites use: your photo, your name, a few lines about your work and your links down the left, and the pages on the right. Xanthan has two ways to get one, and a third way to say the same things without a sidebar at all.

### On every page

Add one line to `_config.yml`:

```yaml
profile_sidebar: true
```

On a wide screen the profile now stays at the left of every page, with the menu bar, the page headers and the text beside it. None of your pages change. Your name comes off the menu bar, since it is already in the sidebar, where it links home.

A sidebar needs room, so on a phone or a small tablet it is not shown. That is the job of the **[Profile Intro](component-library#profile-intro)**: open your homepage with it, and a phone gets the same photo, name and links as a block at the top of the homepage, while a wide screen, which has the sidebar, leaves the block out. The Portfolio template's homepage already opens this way.

The setting works with any theme. [Folio](themes#included-themes) was drawn around it.

Story pages (`layout: scrollstory`) fill the whole window and do not get the sidebar.

### On one page

To give a single page a sidebar and leave the rest of the site alone, set that page's layout:

```yaml
---
layout: nav-profile
title: Your Page Title
---
```

**[The profile sidebar demo](../navigation/nav-profile-demo)** shows this layout on a working page. It is the older of the two. A page that uses it has no page header, and on a phone the sidebar stacks above the text.

### Or at the top of the homepage

A sidebar spends a column of every page on something a reader takes in once. If you would sooner keep the column, use the **[Profile Intro](component-library#profile-intro)** by itself: the same material at full width, at the top of the homepage, and nowhere else.

All three read the same file, so you can try each without moving any content.

### What goes in it

The profile lives in `_data/nav-profile.yml`:

```yaml
settings:
  links_font_weight: normal

image_url: /assets/images/profile/profile-sample.jpg
alt_text: "Description of your photo"
name: Your Name
role: Your title, your department
description: A brief bio or tagline

links:
  - title: Website
    url: https://example.com
    icon: fas fa-globe
  - title: GitHub
    url: https://github.com/username
    icon: fab fa-github
  - title: Email
    url: mailto:you@example.com
    icon: fas fa-envelope
```

`role` is optional. The one-page layout does not show it; the other two do.

### Common icons

The sidebar uses [Font Awesome](https://fontawesome.com/icons) icons:

| Icon | Code |
|------|------|
| Website | `fas fa-globe` |
| GitHub | `fab fa-github` |
| Email | `fas fa-envelope` |
| Twitter/X | `fab fa-twitter` |
| LinkedIn | `fab fa-linkedin` |
| ORCID | `fab fa-orcid` |
| University | `fas fa-university` |

---

## Interactive maps

The map component draws a marker for any page with geographic coordinates, and builds the popup out of that page's own front matter. A page joins the map by gaining coordinates and leaves it by losing them, so the map is never a second list to keep in step with the first.

### Adding a page to the map

Include `geo` and (optionally) `placename` in the page's front matter:

```yaml
---
title: Seedling
geo: [37.88, -81.08]
placename: New River Gorge National Park
summary: Perfect for beginners getting comfortable with digital essays.
header-image: images/seedling-card.png
---
```

The popup shows the page's `thumbnail` (falling back to `header-image`), its
title as a link, the `placename`, and the `summary`.

### Displaying a map on a page

```
{% raw %}{% include nav/map.html
  height="600px"
  class="map-wrap--wide"
%}{% endraw %}
```

With no opening coordinates, the map opens on the view that fits every marker
it found — which is usually what you want, and never wrong the way a
hardcoded centre goes wrong the moment the content moves.

| Parameter | Default | What it does |
|-----------|---------|--------------|
| `folder` | every page | Map only the pages under this folder, e.g. `"objects"` |
| `fields` | --- | Front matter fields to print in the popup under the place name, comma-separated, e.g. `"object-date,medium,collection"` |
| `image-field` | `thumbnail` | Front matter field holding the popup image, falling back to `header-image` |
| `id` | `"map"` | Unique ID (needed for multiple maps on one page) |
| `height` | `700px` | CSS height |
| `width` | `100%` | CSS width |
| `class` | --- | Extra classes on the map's wrapper. `map-wrap--wide` breaks out of the text column |
| `start-coords` | fits the markers | Opening center point as `"[lat, lng]"` |
| `zoom` | `8` | With `start-coords`, the opening zoom; without it, the closest the automatic fit may go (1--18, higher = closer) |

### Mapping one part of a site

A collection site usually wants its objects on the map and not its essays.
`folder` limits the markers to one part of the site, and `fields` says which
of the catalog facts already in the front matter each popup should carry:

```
{% raw %}{% include nav/map.html
  folder="objects"
  fields="object-date,medium,collection"
  class="map-wrap--wide"
  height="70vh"
%}{% endraw %}
```

A page missing one of those fields prints the rest. If nothing under the
folder has coordinates yet, the component says so on the page rather than
rendering an empty grey box.

### Finding coordinates

1. Open [Google Maps](https://maps.google.com)
2. Right-click on the location
3. Click the coordinates at the top of the menu to copy them
4. Use the format `[lat, lng]` in your front matter

### Zoom level guide

| Level | View |
|-------|------|
| 4--6 | Country or region |
| 10--14 | City |
| 15--18 | Street level |

---

## Scrollspy table of contents

For long pages, a scrollspy table of contents creates a floating sidebar that tracks your reading position. It automatically generates links from all `h2` headings on the page.

```
{% raw %}{% include nav/scrollspy-toc.html %}{% endraw %}
```

Add this line near the top of your page content (after the front matter). The TOC will appear as a sticky panel on the right side of the page, highlighting the current section as you scroll.

---

## Breadcrumbs

Breadcrumbs show the current page's location in the site hierarchy:

```
{% raw %}{% include nav/breadcrumbs.html %}{% endraw %}
```

This renders a trail like: Home > Research > Current Projects

---

## Footer

Every page ends with a line or two of small print. Out of the box it credits Xanthan, which is generous of you but probably not what your site is about. To say something of your own, add a line to `_config.yml`:

```yaml
footer_text: "© 2026 Your Name. Photographs are mine unless a caption says otherwise."
```

Markdown works, so the line can carry a link. A small "Made with Xanthan" stays underneath it.

---

## Mixing navigation types

These systems work together. A typical class project might combine:

- **Top nav** for site-wide structure (always visible)
- **Left sidebar** on essay pages for quick navigation between student work
- **Cards** on a landing page for a visual directory
- **Map** to show geographic distribution of topics

The top nav is site-wide (controlled by `nav-top.yml`). Everything else is page-level, so you can add it to or remove it from individual pages as needed.

---

## Workshop mode

Workshop mode is a presentation feature built for instructors and students who want to walk through a page's content one bullet point at a time. When active, list items are revealed one at a time with keyboard shortcuts, which helps in a class discussion where revealing everything at once kills the conversation.

Toggle it by pressing **W** or clicking the workshop checkbox in the top navigation bar. Once active, pressing the **right arrow** or **space bar** advances to the next bullet; **left arrow** steps back. The feature works on any page and needs no configuration.

Workshop mode is not intended for end users of your site. It's a live-presentation convenience for the person running the session. The toggle does not appear in print or in exported PDFs.

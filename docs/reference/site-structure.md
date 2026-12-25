---
layout: default
title: Site Structure
author: Fred Gibbs
date: 2019-10-03
---

{% include nav/scrollspy-toc.html %}

# Site Structure

Your Xanthan site is a set of folders, and each one has a single job. On GitHub they are listed in alphabetical order, which tells you nothing about which ones matter. This page says what each is for, so you know where to find things and where to put your own.

**Note:** Depending on which template you started with (Portfolio, Essay Collection, Object Collection, Museum Exhibit, or ScrollStory), you may see some different files. But all templates share the same core structure explained below.

---

## Core Folders (In GitHub Display Order)

These folders appear in all Xanthan templates:

### `_data/`
**Site configuration files**

This folder holds YAML files with settings for the whole site. The most important file here is `nav-top.yml`, which lists the links in the menu at the top of every page. To add a page to that menu, you edit this file. Think of `_data` as your site's control panel: it changes how things work without touching what any page says.

### `_includes/`
**Reusable page components**

This folder holds small, reusable pieces of code that can appear on multiple pages. The subfolders name what each include is for: `cards/` contains public card components, `nav/` contains navigation systems like maps and sidebars, `images/` contains image display components, and `helpers/` contains internal plumbing used by other includes. When you add a component to a page, the folder path should tell you what kind of thing you are using. Because each component lives in one file, changing that file changes the component across your entire site. Most people use includes long before they edit one.

### `_layouts/`
**Page templates**

Every page on your site uses a layout, a template that decides how the page is arranged. This folder holds the choices, such as `default` (standard page), `scrollstory` (cinematic scrolling), and `nav-left` (sidebar navigation). When you create a new page, you name the layout you want in the page's header. You will almost always pick an existing layout and leave the files here alone; they hold the underlying HTML structure.

### `_site/`
**Generated website (don't edit)**

You will not see this folder on GitHub. It appears only if you preview the site on your own computer, where Jekyll writes the final HTML version of your website into it. Anything you edit here is overwritten the next time the site builds, so leave it alone. It is the "published" version, made from all your other files.

### `assets/`
**Styling, images, and resources**

Everything visual is kept here:
- `assets/css/` - Style files that control colors, fonts, spacing, and layout. You'll edit files here when you want to customize your site's appearance.
- `assets/images/` - Where you upload photos and graphics. Any images you want to use on your site should be stored here.
- `assets/js/` - JavaScript files for interactive features (you rarely need to touch these).

You will be in this folder often, mostly to add images and now and then to change a color or a font in the CSS.

### `docs/`
**Documentation and guides**

All the documentation for Xanthan, organized into sections: `getting-started/` (setup tutorials), `reference/` (this page and other lookup resources), `using-ai/` (AI assistance guides), and `scrollstories/` (scrolling narrative documentation). You can safely delete this entire folder when you no longer need the guides; it won't affect your site.

### `scrollstories/`
**StoryMaps-style example pages**

This folder contains working ScrollStory examples: Xanthan pages where text, images, maps, and media can unfold as the reader scrolls. You can open an example to study the pattern, duplicate one as a starting point, or delete the folder if your site does not need StoryMaps-style pages.

---

## Moving files into folders

To organize pages into folders (e.g. `projects/my-project.md`) from GitHub's browser editor:

1. Open the file in the editor
2. Click the filename at the top of the editor tab
3. Edit the path to include the folder --- GitHub creates the folder automatically
4. Commit and push

Remember that moving a page changes its URL, so update any links pointing at it.


## Content Folders (Varies by Template)

Depending on which template you chose, you might also see folders like:

- `essays/` - Sample essay pages (Essay Collection, Object Collection, and Museum Exhibit)
- `objects/` - One folder per object (Object Collection and Museum Exhibit)
- `exhibitions/` - One folder per exhibition room (Museum Exhibit)

These folders are examples of how you might organize your own content. Rename them, delete them, or make new ones with names that suit your project: if you're documenting historic sites, you might create a folder called `historic-sites/`. Folder names without an underscore are yours to choose.

---

## Root Directory Files

In addition to folders, you'll see several `.md` files in your main repository folder:

- `index.md` - Your homepage (this is what visitors see first)
- `about.md` - An example about page (the Portfolio starter has `research.md`, `teaching.md`, and `cv.md` instead)
- `instructions.md` - The instructions that came with your starter: setup notes in Portfolio and ScrollStory, a page for contributors in the class starters
- `tags.md` - The page that lists your tags and filters by them (see [Tags](tags))

Any `.md` file you create in the root directory becomes a page accessible at `yoursite.com/filename`. 

---

## Understanding the Underscore Convention

Some folders start with an underscore (`_data`, `_includes`, `_layouts`, `_site`) and others don't (`assets`, `docs`, `scrollstories`). The underscore means something.

**Folders with an underscore (`_`)** are special Jekyll system folders that control how your site works. You'll occasionally edit files in `_data` and rarely touch `_includes` or `_layouts`.

**Folders without one** are for your content. Rename, move, or delete them as you need. Your pages, images, and projects go here.

---

## What You Need to Know Right Now
That is a lot of folders. To get started you need four facts about them:

1. **Main pages** are `.md` files in the root directory
2. **Images** go in `assets/images/`
3. **Navigation menu** is controlled by `_data/nav-top.yml`
4. **Style customization** happens in `assets/css/`

The rest can wait until you need it. The component files, the documentation, and the ScrollStory examples will still be there.

---

## Next Steps

- **[Pages & Front Matter](pages-and-front-matter)** - Learn how individual page files are structured
- **[Make Your First Edit](../getting-started/first-edit)** - Make your first changes to your site

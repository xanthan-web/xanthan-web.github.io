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
- `assets/css/` - Style files that control colors, fonts, spacing, and layout. Your own colors and fonts go in a [theme file](colors-and-fonts), in the `themes` folder here.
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

Anything to do with folders is a job for [the editor](../getting-started/first-edit#when-to-use-the-editor). To move a page into one (e.g. `projects/my-project.md`):

1. Press **`.`** on your repository page, or change `github.com` to `github.dev` in the address bar
2. If the folder does not exist yet, right-click in the file list, choose **New Folder...**, and name it
3. Drag the page onto the folder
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

**Folders without one** are published with your site, and most of them are yours. Make as many as you like and call them what you like. Three came with Xanthan. Leave `assets` where it is and keep its name, because every page looks there for its styling; add to it freely. `docs` and `scrollstories` can be deleted when you have finished with them.

---

## Getting a newer version of Xanthan

Your site is a copy, and it stays as it was on the day you made it. When Xanthan gains a component or fixes a bug, your site does not change. It has no need to: a site that works goes on working.

If you do want something newer, you replace Xanthan's files with fresh ones and leave your own alone. This means moving folders, so do it on your own computer. [Working Locally](working-locally) explains how to get your site there, and how to preview it before anyone else sees the result.

1. Commit everything first, so that you can go back.
2. If you have made a theme file in `assets/css/themes`, or changed `base.css`, put a copy of it somewhere outside the site.
3. Open the repository of the starter you began from, such as [portfolio-template](https://github.com/xanthan-web/portfolio-template). Click the green **Code** button, then **Download ZIP**, and unzip it.
4. Replace these folders in your site with the ones from the download: `_includes`, `_layouts`, `assets/css`, `assets/js`, `assets/data`, `docs`, `scripts`, and `.github/workflows`. Replace the files `assets/search-index.json`, `_data/xanthan.yml`, `tags.md`, `Gemfile`, and `docker-compose.yaml` as well. A name that begins with a dot is hidden on a Mac until you press **Command-Shift-period**. The guides have pictures of their own, in the `gallery`, `maps`, and `site` folders of `assets/images`; copy over any you are missing. If your site has a `Gemfile.lock` or a `Dockerfile`, delete it.
5. In `scrollstories`, replace the sample stories or delete them. Keep any story of your own.
6. Put your theme file back, and preview the site.

Your pages, your images, `_config.yml`, and everything in `_data` except `xanthan.yml`, which holds the version number, stay as they are.

Now and then Xanthan renames a component, and a page that asks for it by the old name stops the site from building. The error says `Could not locate the included file` and gives the old name. Look for the component in the [Component Library](component-library) and correct the name on your page. In the Portfolio starter's early homepages, for instance, `nav/card-stack.html` is now `cards/card-stack.html`. Until it is fixed, readers go on seeing the last version that worked.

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

---
title: Building with AI
layout: default
date: 2026-02-16
summary: Prompts for AI assistants in VS Code that you can use as they stand, organized by what you are trying to do.
---

{% include nav/scrollspy-toc.html %}

# Building with AI

{: .lede}
These are prompts you can use as they stand with an AI assistant in VS Code, arranged by what you are trying to do. Each one leans on the way Xanthan is organized: the AI can read how the parts fit together, so the changes it makes fit too.

Most of these touch more than one file, so they need an assistant that can see your whole site and edit it. [Setting up an assistant](./#3-an-assistant-that-edits-your-files) has the steps. For a change to a single page, a chat in your browser will do, as in [Your First AI Edit](first-edit).

---

## Reshaping the feel of your site

These prompts change how your site looks and feels without touching its content or structure. They work because Xanthan's visual design is controlled by CSS variables: the AI changes a few values and every page follows.

> *"Give my site a warmer feel---cream or off-white background, dark brown body text, and a muted terracotta accent color. Update all the related variables (hover states, borders, card backgrounds) to stay consistent."*

> *"I want something that feels like a university press monograph---serif body text, generous margins, muted color palette, subtle headings. Think scholarly but not fussy."*

> *"Make the overall design lighter and more airy---more white space between sections, lighter borders, remove any heavy shadows or dark backgrounds."*

> *"Switch from the current palette to a cool blue-grey scheme. Something that feels calm and professional, like an architecture firm's website."*

> *"My site feels too corporate. Make it warmer and slightly more informal---maybe rounder corners, softer colors, a friendlier font."*

### Why these work

Each prompt describes a *feeling* and leaves the CSS to the AI, which turns it into colors, fonts, spacing, borders, and shadows, adjusted as a set. Ask for the changes to go in your own [theme file](../reference/colors-and-fonts#make-your-theme-file), so that they stay together and Xanthan's own files stay as they were. You judge the result by whether it *feels* right. Nobody will ask you about the hex codes.

---

## Adding pages and content

An AI can create a whole new page for your site, with its front matter, structure, and components in place. These prompts save the most time.

> *"Create a new page called 'Field Sites' at essays/field-sites.md. It should have a card grid showing six locations. Each card needs a title, a one-sentence description, and a placeholder for an image. Use the card-grid navigation include."*

> *"I have a plain-text CV. Convert it into a well-formatted Xanthan page at cv.md with proper headings, a clean layout, and the right front matter. Here's the content: [paste your CV]"*

> *"Create a page that showcases five audio interviews. For each one, include a recording using the media player include, the interviewee's name as a heading, a date, and a brief description paragraph."*

> *"Set up a new essay page at essays/water-rights.md with a header image, a figure beside the first paragraph after the introduction, and a before/after image slider halfway through. Use placeholder images for now---I'll swap them later."*

> *"Create a StoryMaps-style ScrollStory page at essays/river-crossings.md. Give it four sections with background images, short scrolling text panels, and quieter Markdown paragraphs between the visual sections. Use placeholder image paths and tell me where to replace them."*

> *"Build a resources page with three sections: Books, Articles, and Websites. Each section should have items as a simple list with titles linked to external URLs and one-line descriptions."*

### Why these work

Xanthan pages are Markdown files with YAML front matter and Liquid includes. The AI can read this structure, so when you ask for "a page with a card grid," it generates the right front matter fields, uses the correct include syntax, and follows the parameter format documented in the [Component Library](../reference/component-library).

---

## Working with components

Xanthan's components are reusable pieces you can put on any page, each with its own parameters. An AI is good at assembling them because the syntax is exact and documented.

> *"Add a before/after image slider to my essay comparing the 1920 photograph at /assets/images/main-hall-1920.jpg with the 2024 photo at /assets/images/main-hall-2024.jpg. Caption it 'Main Hall: a century apart.'"*

> *"Create an image carousel with these four images: [list your image paths]. Give the first one the title 'Construction begins' and a caption describing the groundbreaking. The others just need captions."*

> *"Add a warning alert box after the second paragraph that says 'This essay discusses topics that some readers may find difficult.' Use the alert include."*

> *"Place a pull quote in the middle of this essay. The quote is 'The archive remembers what the institution prefers to forget.' Attribute it to 'Maria Torres, Interview, 2023.'"*

> *"I want two images side by side after the introduction---left one is /assets/images/before.jpg, right one is /assets/images/after.jpg, each at 48% width with captions. Make sure text starts below both images."*

### Why these work

Every Xanthan component has a documented include path and parameter list. When you name the component (or describe what you want and the AI identifies it), the AI generates syntactically correct Liquid include tags. If you're unsure which component to use, describe the effect you want: "I want a draggable slider comparing two images" is enough for the AI to find the juxtapose include.

---

## Building ScrollStory sections

ScrollStories are Xanthan's StoryMaps-style pages: narratives where images, maps, media, and text interact as you scroll. They can live inside any Xanthan template. They are also among the most technically involved pages you can build, which is where an assistant helps most.

> *"Add a scrolling section to my essay where a background image of the desert stays fixed while three text blocks scroll over it. Each text block should have a semi-transparent background. Use the bg-sticky scrollybox include."*

> *"Create a section where the background switches between three images as the reader scrolls. The first image is the building exterior, the second is the lobby, the third is the reading room. Each should have a text overlay describing what the reader is seeing."*

> *"Build a side-scrolling section. The photograph of the valley should hold still on the right while my first two paragraphs scroll past it, and the photograph of the river should replace it for the next two. Use the bg-ss includes."*

> *"I want to start my essay with a peekaboo header---the page content should slide up over a fixed background image of the canyon. Set the height to 50vh and use /assets/images/canyon.jpg."*

### Why these work

ScrollStory components have fiddly syntax: includes nested inside includes, particular combinations of parameters, and an order that matters. This is the kind of work where an AI earns its keep. Describe the *experience* you want the reader to have, and the AI assembles the include tags and parameters. The [ScrollStories documentation](../scrollstories/) shows the main patterns and examples you can copy before asking for something more custom.

---

## Changing your site's structure

Navigation, page organization, and site-wide settings are controlled by YAML configuration files. AI can edit these directly.

> *"Add a new dropdown called 'Research' to my top navigation, between 'About' and 'Teaching.' It should have three items: 'Current Projects', 'Publications', and 'Collaborators,' pointing to pages at /research/projects, /research/publications, and /research/collaborators."*

> *"Reorganize my navigation so that 'Essays' comes before 'About,' and add a divider between 'Resources' and 'Contact' in the About dropdown."*

> *"Change my site title in _config.yml to 'Water in the West: A Digital Archive' and update the description to 'An interdisciplinary collection of essays, maps, and oral histories exploring water rights in the American Southwest.'"*

### Why these work

Xanthan's navigation is in `_data/nav-top.yml`, a list of titles and URLs that the AI can read and change directly. Site-wide settings are in `_config.yml`. There are no templates to hunt through.

---

## Understanding what you have

Sometimes the most useful thing AI can do is explain what's already there.

> *"Walk me through the file structure of this project. What are the main folders and what do they contain?"*

> *"What CSS files control the visual design of my site? Which one should I edit if I want to change colors?"*

> *"Explain what the front matter at the top of this page does. What happens if I change or remove each field?"*

> *"I see {% raw %}{% include images/figure.html ... %}{% endraw %} in my page. What does this do, and what parameters can I change?"*

> *"Why does my page look different from other pages on the site? What in the front matter or content is causing the difference?"*

### Why these work

An AI assistant can read your whole project and explain it in context. Documentation describes sites in general. The AI is looking at *your* files, so it can point to the exact line, explain how one file relates to another, and connect what you see in the browser to what is in the code.

---

## Building something you saw in the gallery

The sites in the [gallery](https://xanthan-web.github.io/docs/getting-started/gallery) are real projects, and
several were extended past what Xanthan ships. The gap is usually smaller than
it looks: the underlying structure is standard, and the distance from a starter
site to something like these is mostly arranging components you already have.

Point your assistant at the site and say what you want from it. It can read a
public page.

**An essay index with authors,** as on the [Silk Road](https://amaranth.unm.edu/silk-road/essays) essays page:

> *"Make an index page listing every essay in my essays folder, each with its
> image, title, author, and summary, using the card-stack component. Put the
> author in the byline field."*

**Records with an affiliation line,** as in the [Rio Grande farmer profiles](https://amaranth.unm.edu/farming-oral-histories/farmer-profiles):

> *"Build a profiles directory where each person's card shows their farm above
> their name and a short summary below it. Use kicker for the farm."*

**A mapped directory,** as on the [Santa Fe Trail](https://historic-trails.unm.edu/) site:

> *"Add geo coordinates to each of my location pages and put a map on the index
> that links every pin to its page."*

**An object grid,** as in the [Silk Road material objects](https://amaranth.unm.edu/silk-road/) collection:

> *"Give me a page per object with an image, date, medium and tags, and an
> image-first grid on the index that links to them."*

Ask what it used, then look at the files. That is how the gallery stops being
other people's work and starts being a parts list.

### Homepages

The front pages in the gallery tend to look like the biggest jump, because a
homepage that introduces a whole project does not look like any single page in
a starter site. It is the same move as the examples above, though: the
[landing page sections](../reference/component-library#landing-page-sections)
are components, and the copy lives in your front matter.

**A magazine-style front page,** as on the [Silk Road](https://amaranth.unm.edu/silk-road/):

> *"Build my homepage from the landing page sections: a home hero over
> assets/images/gate.jpg with two buttons, a split intro for my opening
> argument, a feature block for my strongest essay, and a picks block with the
> four essays I want people to start with. Put all the copy in front matter."*

**A calmer front page,** as on the [Farming Oral Histories](https://amaranth.unm.edu/farming-oral-histories/) site:

> *"Give my homepage a header image with a title and subtitle, a short centered
> lede under it, a row of three images linking to my main sections, and a
> four-panel grid describing what the project holds."*

That second one needs no new components at all --- it is `header-image` in
front matter, then `gallery-grid` for the three image links and `feature-grid`
for the four panels. Worth knowing before you ask for something to be built:
often the answer is that it already exists under a different name.

---

## Fixing problems

When something doesn't look right, AI can diagnose and fix it.

> *"My image isn't showing up on the page. The path is /assets/images/field-site.jpg. Can you check if the include syntax is correct and whether the file path matches?"*

> *"There's too much space between my heading and the first paragraph. What's causing it and how do I reduce it?"*

> *"My site won't build---GitHub Actions shows an error. Here's the error message: [paste it]. What's wrong and how do I fix it?"*

> *"The navigation dropdown isn't showing my new page. I added it to nav-top.yml but it's not appearing. Can you check the YAML syntax?"*

> *"On mobile, my side-by-side images are overlapping instead of stacking. How do I fix this?"*

### Why these work

Debugging is where AI assistants are most immediately useful. They can cross-reference your include syntax against the component's parameters, check YAML indentation, validate file paths, and interpret error messages. All of that is tedious for a person and quick for an AI.

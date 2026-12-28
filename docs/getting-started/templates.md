---
layout: default
title: Choose a Starter Site
date: 2026-02-14
summary: "Five starter sites, one per shape of project: a portfolio, a collection of writing, a collection of objects, a curated exhibit, or a single continuous narrative."
---

{% include nav/scrollspy-toc.html %}

# Choose a Starter Site

{: .lede}
Xanthan offers five starter sites, each a different shape of project: one person's work, a collection of writing, a collection of objects, a curated exhibit, or a single continuous narrative. Pick the closest one---you can always add features later.

Each one below has a starter, which is the nearly empty version you would begin from, and a live example, which is a real site somebody made. The pictures show the top of a page from one or the other. GitHub calls the last step "Use this template," and that is the green button you will click.

---

## Portfolio

{% capture portfolio_text %}
A site for one person's work. It comes with a profile, a CV, and pages for research, teaching, and creative work, joined by a menu across the top. Most people working alone start here. It also gives you an answer to "do you have a website?" that doesn't involve LinkedIn.

The pictures show one portfolio in three looks: Folio, Studio and Poster. The text files underneath are the same in all three, and moving from one look to another takes a line or two in a settings file. They are here for inspiration. We expect you to change the colors, the type and the layout until the site looks like yours, whether you do that by hand or tell an AI assistant what you want. [Customizing Your Site](customizing) explains both.

<div class="template-buttons">
  <div class="template-btn-row">
    <a class="template-btn" href="https://xanthan-web.github.io/portfolio-template" target="_blank">View starter site</a>
    <a class="template-btn" href="https://xanthan-web.github.io/alexandra-ruiz/" target="_blank">Live example</a>
  </div>
  <a class="template-btn primary" href="./?template=portfolio">Start with this one →</a>
</div>
{% endcapture %}

{% assign portfolio_looks =
"/assets/images/gallery/starter-portfolio-folio.jpg,
/assets/images/gallery/starter-portfolio-studio.jpg,
/assets/images/gallery/starter-portfolio-poster.jpg" | split: ','
%}

{% assign portfolio_look_names = "Folio,Studio,Poster" | split: ',' %}

{% assign portfolio_look_captions =
"is the conventional one.|
is the modern one.|
is the loud one." | split: '|'
%}

{% assign portfolio_look_alts =
"The Alexandra Ruiz portfolio in the Folio look: a dark red panel down the left with a portrait and a name, beside a route map, a project title in italic, and a numbered list of pages|
The same portfolio in the Studio look: the name very large on a band of vermilion red, the current project on an apricot card, and rounded tiles for the other pages|
The same portfolio in the Poster look: the name in black capitals on off-white, the portrait and a map printed on yellow, the current project on black, and page names in heavy capitals" | split: '|'
%}

{% include images/figure-wrap.html
  class="starter-preview"
  images=portfolio_looks
  headers=portfolio_look_names
  captions=portfolio_look_captions
  alt-texts=portfolio_look_alts
  carousel-id="portfolio-looks"
  image-position="right"
  image-width="45%"
  text=portfolio_text
%}

---

## Essay Collection

{% capture class_project_text %}
A site that gathers writing by many people around a shared theme: student essays, oral histories, reflections, a workshop archive. Each new piece gets a card on a directory page without anyone adding it by hand, so the site grows as people contribute. One person sets up the structure and the others fill it in, which makes this the usual choice for a course. Because the pages are plain text files, students can see how each other's pages were made, and the project can still be edited long after its contributors have moved on.

<div class="template-buttons">
  <div class="template-btn-row">
    <a class="template-btn" href="https://xanthan-web.github.io/class-project-template" target="_blank">View starter site</a>
    <a class="template-btn" href="https://amaranth.unm.edu/campus-history/" target="_blank">Live example</a>
  </div>
  <a class="template-btn primary" href="./?template=class-project">Start with this one →</a>
</div>
{% endcapture %}

{% include images/figure-wrap.html
  class="starter-preview"
  image-path="/assets/images/gallery/starter-essay-collection.jpg"
  image-position="right"
  image-width="45%"
  alt-text="The UNM Campus Histories homepage: the title over an old photograph of the campus, an introduction beside a quotation from one of the essays, and a featured essay on Hodgin Hall"
  caption="The live example, UNM Campus Histories."
  text=class_project_text
%}

---

## Object Collection {#object-collection}

{% capture object_collection_text %}
The same collaborative shape, built around things instead of prose: artifacts, sites, specimens, images, places. Each object gets a page holding what you would put in a catalog entry: an image, a date, a medium, tags, and `geo` coordinates if it has a place. You write that once, on the page or as a row in a spreadsheet: the starter can [build its pages from a Google Sheet]({{ site.baseurl }}/docs/reference/collection-from-a-spreadsheet). The site then makes a grid of all the objects, a table that sorts and filters, a gallery that hangs each at its own proportions, and a map of the ones with coordinates, with no second list to keep in step. Essays have a folder of their own, for arguments that run *through* several objects. Each essay names the objects it draws on, and their pictures and links appear in it.

Choose this over Essay Collection when the object *is* the entry and the writing supports it: a digital exhibit, a material-culture course, a site survey, a collection catalog.

<div class="template-buttons">
  <div class="template-btn-row">
    <a class="template-btn" href="https://xanthan-web.github.io/object-collection-template" target="_blank">View starter site</a>
    <a class="template-btn" href="https://amaranth.unm.edu/silk-road/" target="_blank">Live example</a>
  </div>
  <a class="template-btn primary" href="./?template=object-collection">Start with this one →</a>
</div>
{% endcapture %}

{% include images/figure-wrap.html
  class="starter-preview"
  image-path="/assets/images/gallery/starter-object-collection.jpg"
  image-position="right"
  image-width="45%"
  alt-text="The Silk Road homepage: the title over a photograph of a figure riding a camel, an opening argument in large type, and a featured essay on chess beside a photograph of a chess set"
  caption="The live example, Material Objects of the Silk Road."
  text=object_collection_text
%}

---

## Museum Exhibit

{% capture museum_exhibit_text %}
Objects tell different stories when you put them beside one another. This starter builds a museum around those connections: themed exhibition rooms lead visitors through selected objects, essays develop the arguments, and guided routes offer a way into the collection. A timeline, gallery, and map let readers explore on their own.

Choose this when the order in which a visitor meets things is part of the argument. Object Collection begins with a catalog; Museum Exhibit begins with the rooms and the interpretation. Both keep entries in Markdown with catalog facts written once in the front matter.

<div class="template-buttons">
  <div class="template-btn-row">
    <a class="template-btn" href="https://xanthan-web.github.io/museum-exhibit-template" target="_blank">View starter site</a>
    <a class="template-btn" href="https://allisonrlove.github.io/museum-of-energy/" target="_blank">Live example</a>
  </div>
  <a class="template-btn primary" href="./?template=museum-exhibit">Start with this one →</a>
</div>

{% endcapture %}

{% include images/figure-wrap.html
  class="starter-preview"
  image-path="/assets/images/gallery/starter-museum-exhibit.jpg"
  image-position="right"
  image-width="45%"
  alt-text="The Museum Exhibit starter's homepage: the museum's name beside a framed photograph of a brass astrolabe on a dark ground, a band of figures counting objects and rooms, a statement in large type, and the first of the exhibition rooms"
  caption="The starter site, with its sample museum."
  text=museum_exhibit_text
%}

---

## ScrollStory

{% capture scrollstory_text %}
If you have used StoryMaps, the form will be familiar: text, images, and maps that change as the reader scrolls. In this starter the whole site is one such story.

Every Xanthan site can hold ScrollStories, so you don't need this starter to make one. Choose it when the story *is* the site, and choose another when the story is one page among several. Either way the work happens in text files, which you can revise by hand or with an AI assistant.

<div class="template-buttons">
  <div class="template-btn-row">
    <a class="template-btn" href="https://xanthan-web.github.io/scrollstory-template" target="_blank">View starter site</a>
    <a class="template-btn" href="https://amaranth.unm.edu/studio/name-origins/" target="_blank">Live example</a>
  </div>
  <a class="template-btn primary" href="./?template=scrollstory">Start with this one →</a>
</div>
{% endcapture %}

{% include images/figure-wrap.html
  class="starter-preview"
  image-path="/assets/images/gallery/starter-scrollstory.jpg"
  image-position="right"
  image-width="45%"
  alt-text="Three views of the ScrollStory starter: its title over a misty forest, a box of text over a mountain lake at sunset, and a box of text over a foggy valley"
  caption="Three moments from the starter's one long page."
  text=scrollstory_text
%}

---


## Not sure?

The starters differ by a few files and some sample pages. All five include every component, ScrollStories among them, so a wrong guess costs very little. Pick the closest and adjust as the project takes shape.

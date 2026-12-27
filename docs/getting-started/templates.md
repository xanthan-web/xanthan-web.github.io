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

Each one below has a starter, which is the nearly empty version you would begin from, and a live example, which is a real site somebody made. GitHub calls the last step "Use this template," and that is the green button you will click.

---

## Portfolio

{% capture portfolio_text %}
A site for one person's work. It comes with an About page, a CV, and sample project pages, joined by a menu across the top. Most people working alone start here. It also gives you an answer to "do you have a website?" that doesn't involve LinkedIn.

<div class="template-buttons">
  <div class="template-btn-row">
    <a class="template-btn" href="https://xanthan-web.github.io/portfolio-template" target="_blank">View starter site</a>
    <a class="template-btn" href="https://xanthan-web.github.io/alexandra-ruiz/" target="_blank">Live example</a>
  </div>
  <a class="template-btn primary" href="./?template=portfolio">Start with this one →</a>
</div>
{% endcapture %}

{% include images/figure-wrap.html
  image-path="/assets/images/gallery/portfolio-screenshot.png"
  image-position="right"
  image-width="45%"
  alt-text="The Alexandra Ruiz portfolio site: a photograph, name, and links across the top of the homepage, above cards linking to research, teaching, and CV pages"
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
  image-path="/assets/images/gallery/class-project-screenshot.png"
  image-position="right"
  image-width="45%"
  alt-text="Essay Collection starter site screenshot"
  text=class_project_text
%}

---

## Object Collection {#object-collection}

{% capture object_collection_text %}
The same collaborative shape, built around things instead of prose: artefacts, sites, specimens, images, places. Each object gets a page holding what you would put in a catalogue entry: an image, a date, a medium, tags, and `geo` coordinates if it has a place. You write that once, on the page or as a row in a spreadsheet: the starter can [build its pages from a Google Sheet]({{ site.baseurl }}/docs/reference/collection-from-a-spreadsheet). The site then makes a grid of all the objects, a table that sorts and filters, a gallery that hangs each at its own proportions, and a map of the ones with coordinates, with no second list to keep in step. Essays have a folder of their own, for arguments that run *through* several objects. Each essay names the objects it draws on, and their pictures and links appear in it.

Choose this over Essay Collection when the object *is* the entry and the writing supports it: a digital exhibit, a material-culture course, a site survey, a collection catalogue.

<div class="template-buttons">
  <div class="template-btn-row">
    <a class="template-btn" href="https://xanthan-web.github.io/object-collection-template" target="_blank">View starter site</a>
    <a class="template-btn" href="https://amaranth.unm.edu/silk-road/" target="_blank">Live example</a>
  </div>
  <a class="template-btn primary" href="./?template=object-collection">Start with this one →</a>
</div>
{% endcapture %}

{% include images/figure-wrap.html
  image-path="/assets/images/gallery/silk-road.jpg"
  image-position="right"
  image-width="45%"
  alt-text="Material Objects of the Silk Road, a finished site of this shape"
  text=object_collection_text
%}

---

## Museum Exhibit

{% capture museum_exhibit_text %}
Objects tell different stories when you put them beside one another. This starter builds a museum around those connections: themed exhibition rooms lead visitors through selected objects, essays develop the arguments, and guided routes offer a way into the collection. A timeline, gallery, and map let readers explore on their own.

Choose this when the order in which a visitor meets things is part of the argument. Object Collection begins with a catalogue; Museum Exhibit begins with the rooms and the interpretation. Both keep entries in Markdown with catalogue facts written once in the front matter.

<div class="template-buttons">
  <div class="template-btn-row">
    <a class="template-btn" href="https://xanthan-web.github.io/museum-exhibit-template" target="_blank">View starter site</a>
    <a class="template-btn" href="https://allisonrlove.github.io/museum-of-energy/" target="_blank">Live example</a>
  </div>
  <a class="template-btn primary" href="./?template=museum-exhibit">Start with this one →</a>
</div>

{% endcapture %}

{% include images/figure-wrap.html
  image-path="/assets/images/gallery/museum-astrolabe.jpg"
  image-position="right"
  image-width="45%"
  alt-text="A brass planispheric astrolabe, one of the sample objects in the Museum Exhibit starter"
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
  image-path="/assets/images/gallery/forest-scroll.gif"
  image-position="right"
  image-width="45%"
  alt-text="ScrollStory starter site example"
  text=scrollstory_text
%}

---


## Not sure?

The starters differ by a few files and some sample pages. All five include every component, ScrollStories among them, so a wrong guess costs very little. Pick the closest and adjust as the project takes shape.

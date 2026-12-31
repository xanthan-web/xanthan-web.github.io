---
title: ScrollStory
layout: default
date: 2026-10-14
summary: An essay in which the pictures take part. One holds still while its passage goes by, then gives way to the next.
examples:
  - title: "Where the Name Comes From: Amaranth"
    link: "https://amaranth.unm.edu/about/name-origins/"
    thumbnail: "/assets/images/site/scrollstory-amaranth.jpg"
    alt-text: "Amaranth's naming story opens with a large red title over a botanical illustration."
    summary: "Botanical illustrations, literary history, and food connect a plant's changing meanings to the work of a humanities studio. Read it as a finished essay, and notice where a change of view makes you pause or ties one source to another."
    position: 1
  - title: "Forest: explore the possibilities"
    link: "/scrollstories/forest/"
    thumbnail: "/assets/images/site/scrollstory-forest.jpg"
    alt-text: "Forest's opening, with a large title and subtitle over a photograph of misty woodland."
    summary: "Images hold still, change, and give way to other views. Text moves beside images, and a comparison slider lets the reader inspect differences. Forest brings the toolkit together in one essay; borrow a moment that suits your argument. There is no obligation to use the whole forest."
    position: 2
  - title: "Trail: a story map"
    link: "/scrollstories/trail/"
    thumbnail: "/assets/images/site/scrollstory-trail.jpg"
    alt-text: "Trail's historic map with a highlighted route beside the passage Armijo’s crossing, 1829."
    summary: "Follow a mule route from Santa Fe to Los Angeles across an 1854 survey map. Places and paths come into focus as the argument develops. The route and the historic map tell different stories about the same country; their relationship becomes part of the interpretation."
    position: 3
  - title: "Seedling: a simple essay"
    link: "/scrollstories/seedling/"
    thumbnail: "/scrollstories/seedling/images/seedling-card.jpg"
    alt-text: "A seedling growing out of mossy ground."
    summary: "Section headings, a few images, pull quotes, and footnotes. Nothing moves behind the text. Read this one if you are new to Markdown, or if the writing should get more attention than the design."
    position: 4
---

# ScrollStory

{: .lede}
A ScrollStory is an essay in which the pictures take part. A photograph holds still while its passage goes by, a second one fades in where the argument turns, and a caption sits beside the detail it explains. It suits an argument with several sources, each of which deserves a look.

You decide what stays in view, what changes, and when. The reader sets the pace.
{% assign forest = site.pages | where: 'path', 'scrollstories/forest/index.md' | first %}
{% assign forest_opening = forest.demo-scenes | slice: 0, 1 %}
{% include scrollstory/sequence.html
  scenes=forest_opening
  heading="Let the words move"
  intro="Hold a photograph while its passage crosses the screen. Once the words clear the top, the image moves away."
  id="forest-scroll"
  show-source=true
%}

{% assign forest_changes = forest.demo-scenes | slice: 1, 2 %}
{% include scrollstory/sequence.html
  scenes=forest_changes
  heading="Change the view"
  intro="Hold the frame while the view changes. The second photograph fades in as the first text box reaches the top."
  id="forest-fade"
  transition="fade"
  show-source=true
%}

Open **See how this is made** beneath an example to inspect the words and instructions behind it. Borrow an arrangement, then replace its images and passages with your own.

---

## Let the reader linger

Use the form where looking closely matters: a painting, an archive, a field report, or a changing landscape. Ask what the reader should see while reading each passage. Keep movement that helps the argument, and let a still image linger when it needs time.

When one picture has several things worth pointing to, put an [ImageStory]({{ site.baseurl }}/docs/scrollstories/pan-zoom) inside this one. For a journey or a set of places, [use a map]({{ site.baseurl }}/docs/scrollstories/maps).

A ScrollStory can also stay simple, with generous images, captions, and footnotes.

---

## Make one

[Start Your Own Story]({{ site.baseurl }}/docs/scrollstories/start-your-story) begins with a title over a photograph, a few paragraphs, and one picture with its caption. Once that is published, borrow one of these:

- [Background Scroll Boxes]({{ site.baseurl }}/docs/scrollstories/bg-scrollbox): text passing over a full-width picture
- [Background Switching]({{ site.baseurl }}/docs/scrollstories/bg-switch): one picture changing to another behind the text
- [Side-Scrolling Text]({{ site.baseurl }}/docs/scrollstories/side-scroll): words that move beside a picture held in place
- [Peekaboo Images]({{ site.baseurl }}/docs/scrollstories/peekaboo): a picture seen through a window in the page
- [Maps in a Story]({{ site.baseurl }}/docs/scrollstories/maps): a map that travels as the reader scrolls

---

## Explore four examples

Read these first as a visitor, then borrow an arrangement that serves your story.

{% include cards/card-stack.html cards=page.examples show-tags=false card-class="h-card--inset" %}
{% assign snow_page = site.pages | where: "path", "scrollstories/milton-snow/index.md" | first %}{% if snow_page %}
[Milton Snow]({{ snow_page.url | relative_url }}) is a museum exhibit made into a ScrollStory, with an ImageStory inside it.
{% endif %}
---

## Follow an argument

### [A Cultural History of Arkham Asylum](https://hadas496.github.io/comics-and-Reaganomics-/)

Hadas Segal puts Batman comics, personal memory, and the history of psychiatric institutions into conversation. Image comparisons and close readings make the visual sources part of the interpretation.

---

## One story within a larger site

A visual essay can sit beside research and teaching in a **Portfolio**, join a class **Essay Collection**, or connect objects in an **Object Collection**. The **ScrollStory** starter puts one narrative at the site's center. Every starter supports the same storytelling tools.

The story shares your site's navigation and design. Connect it to sources, related essays, a collection, or an account of how the research was done. Readers can follow the argument and then explore the work around it.

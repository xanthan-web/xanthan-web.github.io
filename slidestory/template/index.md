---
title: TITLE
author: AUTHOR
layout: scrollstory
searchable: false
sitemap: false
opening_image: /assets/images/site/default.jpg
opening_text: INTRO
slides:
  - image-path: /assets/images/site/default.jpg
    alt-text: ALT
    area: "0 0 100 100"
    highlight: "0 0 100 100"
    side: left
    heading: SCENE
    text: TEXT
    credit: CREDIT
---

{% comment %}
  Not a page to read. SlideStory fetches it for its preview and swaps in the
  words and pictures, so the preview always uses the real component. The words
  in capitals are what it looks for.
{% endcomment %}

{% include scrollstory/slides.html
  slides=page.slides
  title=page.title
  intro=page.opening_text
  title-image=page.opening_image
%}

CLOSING

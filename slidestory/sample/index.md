---
title: "One Map, Four Looks"
author: Sample Author
layout: scrollstory
searchable: false
sitemap: false
opening_text: "What can a railroad survey tell you, if you go in *close*?"
slides:
  - image-path: /assets/images/maps/whipple-1854.webp
    alt-text: "A survey map of the country between the Rio Grande and the Pacific, printed on several joined sheets"
    heading: "The whole map"
    text: "This map was drawn for the War Department in 1854. It surveys a possible railroad route near the 35th parallel."
    credit: "Lt. A. W. Whipple, *Route Near the 35th Parallel, Map No. 2*, 1854. Pacific Railroad Survey, War Department."
  - image-path: /assets/images/maps/whipple-1854.webp
    alt-text: "The title block of the map"
    area: "72 73 24 26"
    highlight: "78 85.5 12 4"
    side: left
    heading: "Who asked for it"
    text: "The survey was made under the direction of the Secretary of War. In 1854 that was Jefferson Davis."
  - image-path: /assets/images/maps/whipple-1854.webp
    alt-text: "The middle of the map, with the names Mojaves, Tontos, and Cosninas"
    area: "36 34 39 27"
    highlight: "37.5 46.5 7.5 9, 54 46 6.5 9, 61.5 44.5 7.5 9"
    heading: "Whose country it crossed"
    text: "The map also letters in the names of peoples along the line. Mojaves, Tontos, and Cosninas are three of them."
  - image-path: /assets/images/maps/whipple-1854.webp
    alt-text: "The whole map again"
    heading: "What it leaves out"
    text: "Now look at how much of the paper is bare."
---

{% include scrollstory/slides.html
  slides=page.slides
  title=page.title
  intro=page.opening_text
%}

## Sources

The map comes from [The Old Spanish Trail]({{ site.baseurl }}/scrollstories/trail/), one of Xanthan’s demos.

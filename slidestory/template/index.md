---
title: TITLE
author: AUTHOR
layout: scrollstory
searchable: false
sitemap: false
header-image: /assets/images/site/default.jpg
header-title: TITLE
header-subtitle: SUBTITLE
story_heading: HEADING
story_intro: INTRO
story_scenes:
  - image-path: /assets/images/site/default.jpg
    alt-text: ALT
    heading: SCENE
    text: TEXT
---

{% include scrollstory/sequence.html
  id="scroll"
  scenes=page.story_scenes
  heading=page.story_heading
  intro=page.story_intro
%}

{% include scrollstory/sequence.html
  id="fade"
  scenes=page.story_scenes
  heading=page.story_heading
  intro=page.story_intro
  transition="fade"
%}

CLOSING

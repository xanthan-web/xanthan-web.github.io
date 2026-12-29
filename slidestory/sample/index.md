---
title: A Walk in the Forest
author: Sample Author
layout: scrollstory
searchable: false
sitemap: false
header-image: /assets/images/site/default.jpg
header-title: A Walk in the Forest
header-subtitle: a sample to take apart
---

{% assign forest = site.pages | where: 'path', 'scrollstories/forest/index.md' | first %}
{% assign scenes = forest.demo-scenes %}
{% include scrollstory/sequence.html
  scenes=scenes
  heading="Look around"
  intro="Three photographs from Xanthan’s Forest story. *Change anything.*"
  transition="fade"
%}

## Sources

The photographs come from [Forest]({{ site.baseurl }}/scrollstories/forest/), one of Xanthan’s demos.

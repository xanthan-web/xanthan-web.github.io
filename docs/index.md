---
title: Documentation
layout: default
date: 2026-01-01
summary: Documentation for your Xanthan site, matched to the code in this repository.
---

{::nomarkdown}<div class="docs-index">{:/nomarkdown}

# Documentation

This documentation is bundled with your site and matches the version of Xanthan code you're running{% if site.data.xanthan.version %}, which is **{{ site.data.xanthan.version }}**{% endif %}. [What's New](https://xanthan-web.github.io/whats-new) says what each version added.

---

## Getting Started

A live site in about fifteen minutes: choose a starter, create your repository, make your first edit.

- [Choose a Starter Site]({{ site.baseurl }}/docs/getting-started/templates)
- [Create Your Site]({{ site.baseurl }}/docs/getting-started/)
- [Make Your First Edit]({{ site.baseurl }}/docs/getting-started/first-edit)
- [Add an Image]({{ site.baseurl }}/docs/getting-started/add-an-image)
- [Customizing Your Site]({{ site.baseurl }}/docs/getting-started/customizing)
{% assign gallery_page = site.pages | where: "path", "docs/getting-started/gallery.md" | first %}{% if gallery_page %}- [{{ gallery_page.title }}]({{ gallery_page.url | prepend: site.baseurl }})
{% endif %}
---

{% assign class_pages = site.pages | where_exp: "pg", "pg.path contains 'docs/teaching/'" | sort: "path" %}
{% if class_pages.size > 0 %}
## Class Projects

One site, many contributors. What an instructor decides and sets up, and the steps students follow to add their work.

{% for pg in class_pages %}
- [{{ pg.title }}]({{ pg.url | prepend: site.baseurl }})
{% endfor %}

---
{% endif %}

## Visual Storytelling

Pictures, maps, and words on the screen together. Start with what you have, then try a passage of your own.

- [Overview]({{ site.baseurl }}/docs/visual-storytelling/)
- [ScrollStory]({{ site.baseurl }}/docs/scrollstories/): an essay in which the pictures take part
- [ImageStory]({{ site.baseurl }}/docs/scrollstories/pan-zoom): one picture, looked at closely
- [Maps in a Story]({{ site.baseurl }}/docs/scrollstories/maps): a map that travels as the reader scrolls
- [Start Your Own Story]({{ site.baseurl }}/docs/scrollstories/start-your-story)

Examples to read:

- [Seedling: A Simple Essay]({{ site.baseurl }}/scrollstories/seedling/)
- [Forest: Explore the Possibilities]({{ site.baseurl }}/scrollstories/forest/)
- [Trail: A Story Map]({{ site.baseurl }}/scrollstories/trail/)
{% assign snow_page = site.pages | where: "path", "scrollstories/milton-snow/index.md" | first %}{% if snow_page %}- [Milton Snow: A Museum Exhibit]({{ snow_page.url | prepend: site.baseurl }})
{% endif %}
---

## Reference

Look things up when you need them. Typography, images, colors, navigation, front matter, components, and troubleshooting.

{% assign ref = site.pages | where_exp: "pg", "pg.path contains 'docs/reference/'" | sort: "title" %}
{% for pg in ref %}{% unless pg.path contains 'index' %}
- [{{ pg.title }}]({{ pg.url | prepend: site.baseurl }})
{% endunless %}{% endfor %}

### ScrollStory technique guides

Examples, code, and settings for particular effects. The [Component Library]({{ site.baseurl }}/docs/reference/component-library#scrollstory-components) connects these guides to the reusable pieces.

- [Background Scroll Boxes]({{ site.baseurl }}/docs/scrollstories/bg-scrollbox)
- [Background Switching]({{ site.baseurl }}/docs/scrollstories/bg-switch)
- [Side-Scrolling Text]({{ site.baseurl }}/docs/scrollstories/side-scroll)
- [Peekaboo Images]({{ site.baseurl }}/docs/scrollstories/peekaboo)

---

## Using AI

Work with an AI assistant, and still be able to read your own site afterwards.

- [AI-Ready Website Building]({{ site.baseurl }}/docs/using-ai/)
- [Your First AI Edit]({{ site.baseurl }}/docs/using-ai/first-edit)
- [Building with AI]({{ site.baseurl }}/docs/using-ai/prompts)

---

{::nomarkdown}</div>{:/nomarkdown}

{: .text-muted}
You can remove the `/docs` link from your navigation whenever you like---the documentation will still be there if you need it.

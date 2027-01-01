---
title: Peekaboo Images
layout: default
date: 2026-02-27
summary: An image that stays fixed while the page scrolls down to reveal it — a cinematic pause between sections.
---

{% include nav/scrollspy-toc.html %}

# Peekaboo Images

{: .lede}
A peekaboo image stays fixed in place while the page scrolls down to reveal it. A jumbotron does the opposite and moves with the page. As the reader scrolls, the content above slides away and the image comes into view; once fully visible, the page continues scrolling normally with content passing over it.

It is a ScrollStory technique, though it works in any page layout. It earns its place in a longer narrative page, where the reader could use a pause between sections.

## Basic usage

The simplest peekaboo needs only `height` and `image-path`. The image stays fixed until fully revealed, then the page scrolls over it.

```
{% raw %}{% include scrollybox/bg.html
  height="60vh"
  image-path="/assets/images/backgrounds/pano-1.jpg"
%}{% endraw %}
```

{% include scrollybox/bg.html
  height="60vh"
  image-path="/assets/images/backgrounds/pano-1.jpg"
%}

## With a text overlay

You can add a text box that scrolls up over the image after it's revealed. Use `above-box-space` to push the box below the initial viewport, and `below-box-space` to add breathing room after it.

```
{% raw %}{% include scrollybox/bg.html
  height="80vh"
  image-path="/assets/images/backgrounds/pano-1.jpg"
  above-box-space="40vh"
  below-box-space="20vh"
  box-content="
  ### Something Worth Pausing For

  The text box scrolls up over the image, then the page continues normally.
  "
%}{% endraw %}
```

{% include scrollybox/bg.html
  height="80vh"
  image-path="/assets/images/backgrounds/pano-1.jpg"
  above-box-space="40vh"
  below-box-space="20vh"
  box-content="
  ### Something Worth Pausing For

  The text box scrolls up over the image, then the page continues normally.
  "
%}

## Parameters

| Parameter | Default | What it does |
|-----------|---------|--------------|
| `image-path` | (required) | Path to the background image |
| `height` | `100vh` | How tall the reveal area is; controls how long the pause lasts. With a text box and no height, it is as tall as the text and its spacing |
| `above-box-space` | (none) | Space above the text box; delays when it appears |
| `below-box-space` | (none) | Space below the text box; extends the pause after text has scrolled away |
| `box-content` | (none) | Markdown content for the text overlay |
| `box-align` | `center` | `left`, `center`, or `right`; where the text box sits across the image |
| `background-position` | `center` | CSS `background-position`; aim the subject |
| `title` | (none) | A page title printed on the image. It is a level 1 heading, so use it once, at the top of a page |
| `text` | (none) | A subtitle under the title |

## Peekaboo vs. jumbotron

| | Jumbotron | Peekaboo |
|--|-----------|----------|
| Scrolls with page | Yes | No — stays fixed |
| Good for | Visual breaks, section dividers | Cinematic reveals, narrative pauses |
| Text overlay | Gradient fade | Scrolling box |
| Include | `images/jumbotron.html` | `scrollybox/bg.html` |

For more scrolling narrative techniques, see the [ScrollStory page](.).

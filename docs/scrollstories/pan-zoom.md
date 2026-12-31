---
title: ImageStory
layout: default
date: 2026-12-29
summary: One picture holds still while the view moves around it, going in close on whatever the text is describing.
tour:
  - area: "0 0 100 100"
    label: "The whole map"
    text: "This map was drawn for the War Department in 1854. It surveys a possible railroad route near the 35th parallel, from the Rio Grande to the Pacific."
  - area: "72 73 24 26"
    side: left
    highlight: "78 85.5 12 4"
    label: "The title"
    text: "The survey was made under the direction of the Secretary of War. In 1854 that was Jefferson Davis."
  - area: "36 34 39 27"
    highlight: "37.5 46.5 7.5 9, 54 46 6.5 9, 61.5 44.5 7.5 9"
    label: "Along the route"
    text: "The map also letters in the names of peoples whose country the line would cross. Mojaves, Tontos, and Cosninas are three of them."
  - area: "0 0 100 100"
    label: "The whole map again"
    text: "Now look at how much of the paper is bare. What did the survey leave out?"
---

# ImageStory

{: .lede}
Some pictures are too full to take in at once. A map, a painting, or a page of a manuscript has a dozen places worth stopping, and a reader who sees it whole may not know which one you mean. An ImageStory holds the picture in place and moves the view, so the reader is always looking at what you are describing. It can fill a page, or be one passage in a [ScrollStory]({{ site.baseurl }}/docs/scrollstories/).

## See it work

Keep scrolling. The map stays where it is, and the view moves to each part as its text goes by.

{% include scrollybox/pan-zoom.html
  image-path="/assets/images/maps/whipple-1854.webp"
  alt-text="A survey map of the country between the Rio Grande and the Pacific, printed on several joined sheets. Mountain ranges are shaded, a route runs from east to west, and the title is at the lower right."
  steps=page.tour
%}

The map comes from [The Old Spanish Trail]({{ site.baseurl }}/scrollstories/trail/), where it lies over a modern map and [travels with the reader]({{ site.baseurl }}/docs/scrollstories/maps).

## How to make one

Open the [Area Finder]({{ site.baseurl }}/docs/scrollstories/area-finder), choose your picture, and draw boxes on it. It gives you two things to copy.

The first is the list of stops, called the `tour`. It goes at the top of your page, with the other settings:

```yaml
tour:
  - area: "0 0 100 100"
    label: "The whole map"
    text: "Say what the reader is looking at."
  - area: "72 73 24 26"
    side: left
    highlight: "78 85.5 12 4"
    label: "The title"
    text: "Then point to something."
```

The second goes wherever the tour should appear:

```liquid
{% raw %}{% include scrollybox/pan-zoom.html
  image-path="images/my-map.jpg"
  alt-text="Describe the whole picture."
  steps=page.tour
%}{% endraw %}
```

The four numbers are percentages of the picture: how far in from the left, how far down from the top, how wide, and how tall. `50 50 50 50` is the lower right quarter.

## Change one later

The words are easy to change in the text file. To move a box, give the Area Finder your page's web address, and it opens the published tour where you left it. Then replace the old list with the new one.

## Highlight a detail

`highlight` takes the same four numbers as `area`, and grays out everything around that spot until the reader moves on. Separate two or more spots with commas, as the third stop above does. Leave the line out when the whole view matters.

## Fade to a second picture

A stop can fade to another picture: a map redrawn, a painting before cleaning, a street forty years on. Add an `image` line to the stop where the change happens.

```yaml
  - area: "72 73 24 26"
    image: images/my-map-1890.jpg
    text: "The same corner, thirty-six years later."
```

The new picture stays until a stop without an `image` line. Make both pictures the same size and shape, so that they line up. To let readers watch the change, give the stop before it the same `area`.

## Settings

| Setting | Required | Default | What it does |
|---------|----------|---------|--------------|
| `area` | no | `0 0 100 100` | The part of the picture to show |
| `text` | yes | --- | What the box says; Markdown supported |
| `label` | no | --- | A short line above the text |
| `highlight` | no | --- | One or more spots to keep bright; `true` lights the whole area |
| `side` | no | right | `left` puts the box on the left, for a detail near the right edge |
| `image` | no | --- | A second picture to fade to |

On a phone the picture sits above the text. Readers who have asked their device for less motion see the view change without traveling. In print, the whole picture comes first and the text follows.

Use a large scan if you plan to go in close. This one is 2,000 pixels wide, and its smallest lettering is already soft.

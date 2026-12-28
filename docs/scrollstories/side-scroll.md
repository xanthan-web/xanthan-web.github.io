---
title: Side-Scrolling Text
layout: default
date: 2024-10-24
summary: Hold an image on screen while the text scrolls past it, and swap it for another partway through.
---

{% include nav/scrollspy-toc.html %}

# Side-Scrolling Text

{: .lede}
A picture holds still on the right while the text about it scrolls past on the left. The reader never has to scroll back up to check what you are describing, which makes this a good form for close reading of an image.

The demonstration comes first. The code that makes it is [underneath](#how-to-make-one).

## See it work

Keep scrolling. When the photograph on the right reaches the top of the window it will stop, and these words will go on without it.

<!-- this is an unclosed div that needs to be closed with ss-close-->
{% include scrollybox/bg-ss.html
  ss-id="ss1"
  pre-box-space="0"
%}

{% include scrollybox/bg-ss-image.html
  ss-id="ss1"
  image-path="/assets/images/backgrounds/flowers-1.jpg"
  alt-text="A dry hillside of grass and scrub, with a tall cholla cactus and a patch of purple flowers in the foreground."
%}

### Start with the whole picture

The photograph shows a dry hillside, mostly grass and scrub, with a cholla cactus standing up against the slope behind it. That much a reader takes in at a glance.

Then you can direct them. Near the bottom of the frame is a patch of purple flowers, easy to miss among the brush. Because the picture has stayed where it was, the reader can look for the flowers while still reading the sentence that mentions them.

This is what the form is for. In an ordinary layout the picture would have left the window by now, and the reader would be taking your word for it.

Write as you would if you were standing beside someone in front of the picture. Name a detail, give them a moment to find it, and then say why it matters.

Longer passages suit this better than short ones. If you have only a sentence or two to say, an ordinary figure with a caption is easier on everyone.

{% include scrollybox/bg-ss-image.html
  ss-id="ss1"
  image-path="/assets/images/backgrounds/flowers-2.jpg"
  alt-text="A single red flower close up, with the spiny branches of a cholla cactus behind it."
%}

### Then bring in the next one

A second photograph has come up to take the place of the first. It is the same kind of country seen from much closer: one red flower, with the spines of a cactus behind it.

Moving from a wide view to a near one is a common way to use the change. Others are before and after, a document and its translation, or a map and a photograph taken at one point on it.

The new picture arrives beside the text where you placed it in the file, so put it just above the paragraph that begins to discuss it.

You can add as many pictures as the passage needs. Two or three are usually enough, since each needs a few paragraphs beside it to be worth the change.

This is the last paragraph of the passage. As it leaves the window, the picture will leave with it.

{% include scrollybox/bg-ss-close.html %}

## Back to the page

The story carries on here in ordinary text, at its ordinary width.

## How to make one

Three kinds of include do the work. The first opens the section. Each `bg-ss-image` puts a picture beside the text that follows it. The last one closes the section.

```
{% raw %}{% include scrollybox/bg-ss.html
  ss-id="ss1"
  pre-box-space="0"
%}

{% include scrollybox/bg-ss-image.html
  ss-id="ss1"
  image-path="/assets/images/backgrounds/flowers-1.jpg"
  alt-text="A dry hillside of grass and scrub, with a tall cholla cactus and a patch of purple flowers in the foreground."
%}

### Start with the whole picture

Text about the first picture.

{% include scrollybox/bg-ss-image.html
  ss-id="ss1"
  image-path="/assets/images/backgrounds/flowers-2.jpg"
  alt-text="A single red flower close up, with the spiny branches of a cholla cactus behind it."
%}

### Then bring in the next one

Text about the second picture.

{% include scrollybox/bg-ss-close.html %}{% endraw %}
```

| Setting | What it does |
|---------|--------------|
| `image-path` | The picture to show beside the text |
| `ss-id` | A name for the whole section. Every picture in the section repeats it |
| `alt-text` | What the picture shows, for readers who cannot see it |
| `pre-box-space` | Empty space before the text begins, as a plain number: `0` for none, `50` for half a window |

Leave a blank line between each include and the text around it, and don't forget the closing one. Without it, the rest of your page stays inside the section.

A phone has no room for two columns. There, each picture sits above the text that goes with it and scrolls along in the usual way.

## Related techniques

- [Background Switching](bg-switch) changes a picture behind the text instead of beside it.
- [Background Scroll Boxes](bg-scrollbox) hold text over one picture that does not change.
- [Forest]({{ site.baseurl }}/scrollstories/forest/) uses all of these in one essay.

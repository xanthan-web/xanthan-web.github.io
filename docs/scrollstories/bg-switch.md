---
title: Background Switching
layout: default
date: 2024-10-24
summary: Change the background image as the reader scrolls, to mark a difference the text is describing.
---

{% include nav/scrollspy-toc.html %}

# Background Switching

{: .lede}
A photograph stays still behind a passage of text, and gives way to another when the text reaches a certain line. Use it when the words describe a difference the reader ought to see: the same street forty years apart, or a whole painting and then one corner of it.

The demonstration comes first. The code that makes it is [underneath](#how-to-make-one).

## See it work

Keep scrolling. A photograph of a coral reef in an aquarium will rise until it fills the window, and stop there. Then a box of text will travel up over it.

<!-- this is an unclosed div that needs to be closed with bg-multi-long-close-->
{% include scrollybox/bg-multi-long.html
  bg-id="bg1"
  image-path="/assets/images/backgrounds/fish-1.jpg"
  above-box-space="0"
%}

### The whole tank

The reef is holding still now, and only this box is moving. That gives you a while to talk about the picture with the picture in view.

Begin with what the reader can see for themselves. Here it is the general scene: blue water, a bank of coral, a few pale fish keeping to the edges. A wide view is a good place to start, because it tells the reader where they are before you ask them to look closely at anything.

Give them time as well. A paragraph or two before the first change is usually enough. If the picture changes too soon, the reader is still looking at the last one.

The next heading marks the change. When it is a little above the middle of the window, the reef will be replaced.

{% include scrollybox/bg-switch.html
  image-path="/assets/images/backgrounds/fish-2.jpg"
  switch-id="switch1"
  bg-id="bg1"
%}

### One animal

This is a lionfish. The text did not stop for it, and neither did you, but the subject has changed from a place to one of its residents.

A change of picture works like a paragraph break. It tells the reader that something new has begun, so put it where the argument turns and not merely where the page has gone on for a while. If you can't say what the second picture shows that the first did not, one picture will do.

Scroll back up if you like. The reef returns at the same line where it left.

{% include scrollybox/bg-switch.html
  image-path="/assets/images/backgrounds/fish-4.jpg"
  switch-id="switch2"
  bg-id="bg1"
%}

### A comparison

The third picture is another fish, seen from the side, with a pattern like a honeycomb. Coming straight after the lionfish, it invites the reader to compare the two: stripes and spines, then cells and smooth curves. You could write a sentence pointing that out. The order of the pictures has already made a start on it.

Three pictures are plenty for a passage of this length. Each one has to be read, much as a paragraph does.

This is the end of the passage. The box will leave the top of the window, and the picture will follow it.

{% include scrollybox/bg-multi-long-close.html %}

## Back to the page

The story carries on here in ordinary text, at its ordinary width.

## How to make one

Three kinds of include do the work. The first opens the section and names its opening picture. Each `bg-switch` marks a line where the picture changes. The last one closes the section.

```
{% raw %}{% include scrollybox/bg-multi-long.html
  bg-id="bg1"
  image-path="/assets/images/backgrounds/fish-1.jpg"
  above-box-space="0"
%}

### The whole tank

Text about the first picture.

{% include scrollybox/bg-switch.html
  image-path="/assets/images/backgrounds/fish-2.jpg"
  switch-id="switch1"
  bg-id="bg1"
%}

### One animal

Text about the second picture.

{% include scrollybox/bg-multi-long-close.html %}{% endraw %}
```

| Setting | What it does |
|---------|--------------|
| `image-path` | The picture to show, or to change to |
| `bg-id` | A name for the whole section. Every switch in the section repeats it |
| `switch-id` | A name for one change. Give each switch on the page a different one |
| `above-box-space` | How much of the picture passes before the text arrives. `0` brings the text in at once; `50vh` waits for half a window |
| `box-align` | `left`, `right`, or `center`. Set it on the first include, to keep the text off the subject of the picture |

Leave a blank line between each include and the text around it, and don't forget the closing one. Without it, the rest of your page stays inside the box.

## Related techniques

- [Background Scroll Boxes](bg-scrollbox) hold text over one picture that does not change.
- [Side-Scrolling Text](side-scroll) puts the picture beside the text instead of behind it.
- [Forest]({{ site.baseurl }}/scrollstories/forest/) uses all of these in one essay.

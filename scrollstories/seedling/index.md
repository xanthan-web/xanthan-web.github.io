---
title: Seedling
author: Fred Gibbs
layout: scrollstory
date: 2025-07-21
thumbnail: images/seedling-card.jpg
summary: For anyone getting used to Markdown and digital essays. Section headings, a few images, pull quotes, and footnotes. Nothing fancy, and it doesn't need to be.
header-image: images/gurau-felicia-AVu1uHyoCBg-unsplash.jpg
header-title: The Seedling
header-subtitle: a beginner scrollstory
header-caption: Photo by <a href="https://unsplash.com/@feliluci">Gurău Felicia</a> on <a href="https://unsplash.com">Unsplash</a>
header-position: 0px
geo: [37.88, -81.08]
placename: New River Gorge National Park
toc-section: first
tags:
    - history
    - campus
---

This essay is the **simplest kind of ScrollStory**. It suits anyone who is learning Markdown, and any class where the writing should get more attention than the formatting. The design stays out of the way on purpose.

A "Seedling" essay uses only the basic components: section headings, images with captions, pull quotes, alert boxes, and footnotes. Nothing switches behind the text and nothing scrolls sideways. It still looks better than a standard web page.

Most of the text below is filler, there to show how an essay flows. The parts in English point out each feature as you reach it.


## The Hero Header

When this page opened, the image above filled the whole browser window. That is a **hero header**. The site navigation bar sits inside the image instead of above it, so nothing interrupts the picture. The essay begins below the image.

Hero headers are controlled by three front matter fields at the top of this file:

```yaml
header-image: images/your-photo.jpg
header-title: Your Title Here
header-subtitle: a short description
```

With no `header-tier` set, the header is a hero by default, and the image fills 100% of the viewport height. You can also set `header-position` to adjust which part of the image is visible (useful when the focal point isn't centered).


## Images
{% capture firstimage %}
This paragraph sits next to a **right-aligned image**. The ScrollStory layout leaves room around images, so text is never squeezed against a photo. The spacing and type are meant to feel more like a magazine than a typical web page.

The caption below the image credits the photographer and links to the photograph's source. A caption is the place to credit a source without interrupting the text.

Sed efficitur leo in magna pretium, euismod malesuada risus interdum. Proin sed libero et enim pulvinar convallis non eget est. Sed ultrices dui vitae enim semper accumsan. Duis quis aliquam nulla.

{% endcapture %}

{% include images/figure-wrap.html
  image-position="right"
  image-width="48%"
  caption='Seedlings coming up through mulch at sunrise. [Photo by Pao Dayag on Unsplash](https://unsplash.com/photos/08-AAUx-WtM).'
  alt-text="Small green seedlings in mulch with a low sun behind them"
  image-path="images/pao-dayag-08-AAUx-WtM-unsplash.jpg"
  text=firstimage
%}

Footnotes work as usual in ScrollStories, and you can place them anywhere in the page flow.[^1]

[^1]: Click a footnote number to see it pop up. Click anywhere else to dismiss. The main text keeps moving, and the citation or the aside has somewhere to go.

Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vivamus pretium, nibh vel posuere pretium, neque ipsum maximus libero, ac maximus quam ante sit amet dolor. Integer pharetra semper sem sed sagittis. Curabitur mauris tortor, elementum non felis id, hendrerit efficitur metus.


## Another image
{% capture leftimage %}
Images don't have to be on the right. Here is a **left-aligned** image, with the text wrapping on the other side. A change of side gives a long essay a different look partway through.

Mixing left and right placement keeps the reader's eye moving, so the page doesn't look the same all the way down. Try alternating sides as you write.
{% endcapture %}
{% include images/figure-wrap.html
  image-position="left"
  image-width="50%"
  caption="Another seedling. [Photo by qinghill on Unsplash](https://unsplash.com/photos/x8MZ2MoEKLE)."
  alt-text="A leafy young plant growing out of a weathered tree stump"
  image-path="images/qinghill-x8MZ2MoEKLE-unsplash.jpg"
  text=leftimage
%}



## Standalone Images

Not every image needs text beside it. The **standalone figure** sits within the text flow with its own caption. Here's one centered in the page:

{% include images/figure.html image-width="80%" caption="Close up of a seedling in beautiful soil, centered, at 80% width." image-path="images/daniel-dan--FMxvHTCRmw-unsplash.jpg" %}



## Several Images at Once

When you have more than one picture of the same thing, a **carousel** shows them
in one place instead of stacking them down the page. Readers move through the
slides themselves, so three photographs take up the room of one.

Carousels need their lists defined before the include, because a list is
something Markdown cannot express inside a parameter. Define them with `split`,
then hand them over by name:

{% assign growth_images = "images/oskari-manninen-RnDXZXcfgGI-unsplash.jpg,
images/qinghill-x8MZ2MoEKLE-unsplash.jpg,
images/pao-dayag-08-AAUx-WtM-unsplash.jpg" | split: ',' %}

{% assign growth_captions = "A young rowan catching a shaft of light on the forest floor. Photo by Oskari Manninen on Unsplash.|
A young plant growing from the top of an old stump. Photo by qinghill on Unsplash.|
Seedlings coming up through mulch at sunrise. Photo by Pao Dayag on Unsplash." | split: '|' %}

{% assign growth_alts = "A slender young rowan lit by sunlight in dark woodland,
A leafy young plant growing out of a weathered tree stump,
Small green seedlings in mulch with a low sun behind them" | split: ',' %}

{% include images/carousel.html
  images=growth_images
  captions=growth_captions
  alt-texts=growth_alts
  width="85%"
%}

Captions are split on `|` rather than a comma, so a caption can contain commas
of its own — which most real captions do, once you start crediting
photographers.


## Section Headings Create Visual Breaks
Each section heading (marked with `##` in Markdown) makes a visible break in your essay. Readers use the breaks to find their way through a long piece, and you can use them to change the subject.

**Why this matters:** An essay in sections is easier to write and easier to read. Bold text can start a paragraph, as it does here, or sit inside one: put `**` at the beginning and end of the bold part, like `**Why this matters:**`

Praesent sed vehicula velit, vel hendrerit neque. Vivamus scelerisque sed nunc nec congue. Curabitur sapien risus, finibus id tincidunt iaculis, porta et ipsum. Cras eu mollis sapien. Sed a mauris finibus orci molestie mollis.


## Pull Quotes Add Emphasis
Pellentesque viverra hendrerit sapien eu consequat. Curabitur leo ante, vestibulum a tincidunt eget, placerat eu nunc. Donec ut sem mi. Vivamus commodo nec sem eget pretium. Nulla ullamcorper volutpat venenatis.

{% include typography/pullquote.html text="
This is a pull quote. It lifts a sentence or a quotation out of the text so the reader can't miss it. Place it between paragraphs, and use it sparingly." %}

The pull quote you just saw is made with an `include`, one of the reusable components that come with Xanthan. It suits a quotation, a statistic, or a phrase the argument turns on.

Duis eros odio, fringilla et pulvinar vitae, eleifend quis elit. Sed eleifend lectus in bibendum elementum. Vivamus ut velit dignissim, cursus libero nec, commodo orci. Morbi lacus metus, posuere ut pretium ac, malesuada id ligula. Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sed consequat, lacus id blandit ornare, mi nisi rutrum ante, vitae dignissim mauris nisl mattis nisl.




### Subsection Headings (Optional)
If you need more structure within a section, use subsection headings (marked with `###`). These are slightly smaller than main section headings and help organize complex topics without breaking up the flow too much.

Duis ut dui dolor. Integer eu lectus at tellus accumsan euismod eget a ligula. Morbi venenatis, elit eu varius fermentum, ligula est dictum massa, sit amet ullamcorper augue nisl ut nunc. Integer placerat vitae metus vitae faucibus.



## Alert Boxes for Key Information
Sometimes one thing has to stand out: a tip, a warning, or a piece of context the reader needs. Alert boxes do this:

{% include typography/alert.html
  class="info"
  title="Tip"
  text="Alert boxes come in several colors: **info** (blue), **warning** (yellow), **danger** (red), and **success** (green). Use them sparingly. If everything is highlighted, nothing stands out."
%}

Alert boxes support full Markdown inside, including bold, links, and lists. They're especially useful in instructional essays where you need to flag things readers should pay attention to.


## Block Quotes for Extended Quotations
Block quotes work well when you want to quote an entire paragraph or passage, while pull quotes are better for short, punchy excerpts you want to highlight visually.


> This is a block quote, created by putting a `>` symbol before your text. Use these for extended quotations from primary sources, scholarly works, or historical documents. They look different from pull quotes: a block quote spans the full text width, while a pull quote floats to the side.

Sed efficitur leo in magna pretium, euismod malesuada risus interdum. Proin sed libero et enim pulvinar convallis non eget est. Sed ultrices dui vitae enim semper accumsan. Duis quis aliquam nulla. Aenean scelerisque lacus vel pretium viverra.



## The Rhythm of a ScrollStory
By now you have scrolled through several sections and seen the **rhythm** of a ScrollStory: heading, text, image, text, pull quote, text. The variety gives the reader's eye somewhere to rest between stretches of prose.

**Think about pacing.** Where does a reader need a break? Which image carries part of the argument? Which sentence deserves a pull quote? Those choices separate an essay people finish from a wall of text.

Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vivamus pretium, nibh vel posuere pretium, neque ipsum maximus libero, ac maximus quam ante sit amet dolor. Integer pharetra semper sem sed sagittis. Aliquam in sapien mauris. Aliquam erat volutpat.


## What You've Learned So Far
If you can create this Seedling essay, you can:
- Structure content with section headings
- Add images with captions and source links (both standalone and wrapped with text)
- Place images on either side of the page (left or right)
- Include footnotes for citations
- Use pull quotes for emphasis
- Format block quotes for extended quotations
- Add alert boxes for tips and warnings
- Show several images in one place with a carousel

**That is enough for a good many projects.** The Forest essay uses more of Xanthan's components, but plenty of essays never need them, least of all a first one.

Duis eros odio, fringilla et pulvinar vitae, eleifend quis elit. Sed eleifend lectus in bibendum elementum. Vivamus ut velit dignissim, cursus libero nec, commodo orci. Morbi lacus metus, posuere ut pretium ac, malesuada id ligula.


## Ready to Create Your Own?

If you are new to Xanthan, start with the [Getting Started guide](../../docs/getting-started/) to create your own site first. Once you have a working site, you'll have your own scrollstory you can edit.

Start with this much. When you want more, copy a component out of the Forest essay and paste it into yours.

The [Forest Essay](../forest) shows the rest of them at work.
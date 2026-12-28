---
layout: default
title: Add an Image
date: 2026-02-14
summary: "Upload an image and put it on a page, using the one Xanthan workflow you will reuse everywhere: find something that works, copy it, adapt it."
---

{% include nav/scrollspy-toc.html %}

# Add an Image

{: .lede}
You've edited text. An image takes two steps more: put the file in your repository, then tell a page where to show it.

The method is the one you will use for nearly everything in Xanthan: **find something that already works, copy it, and change the details**. Nobody writes these blocks from memory.

---

## Start with a working example

For images, the thing to copy is a short block that names a component called `figure.html`. There is one [further down this page](#add-it-to-a-page), and the sample pages in your site have others. Once it is in your page, you change only these values:

- `image-path="/assets/images/..."`
- `caption="..."`
- `alt-text="..."`
- optional `image-width="..."`

Most Xanthan edits go this way, and not only when you're new.

---

## Upload the image

1. Go to your repository on GitHub
2. Navigate to the **`assets/images/`** folder
3. Click **"Add file"** then **"Upload files"**
4. Drag and drop an image from your computer (JPG or PNG work well)
5. Click **"Commit changes"**

Your image is now in your repository at `assets/images/your-image.jpg`.

---

## Add it to a page

1. In your repository, click the page where you want the image (e.g., `index.md`)
2. Click the pencil icon (✏️) to edit it
3. Paste this code where you want the image to appear:

```
{%raw%}{% include images/figure.html
  image-path="/assets/images/your-image.jpg"
  image-width="60%"
  caption="A brief description of what's shown."
  alt-text="Describe the image for screen readers"
%}{%endraw%}
```

4. Replace `your-image.jpg` with your actual filename (capitalization matters)
5. Update caption/alt text so they describe your image
6. Click **Commit changes...**, as in [Make Your First Edit](first-edit#commit-it)

If the page is a folder with its own `images` folder inside, as essays and objects are, [the editor](first-edit#when-to-use-the-editor) is easier: drag the picture onto the `images` folder, then change the page, and commit both together.

---

## See it live

Wait 1--2 minutes for GitHub Pages to rebuild, then refresh your site. Your image should appear centered at 60% width with a caption below it.

---

## Quick reference

The `figure.html` include has a few options you can adjust:

- **`image-width`** --- any percentage like `40%`, `80%`, `100%`
- **`caption`** --- text that appears below the image
- **`alt-text`** --- description for accessibility (always include this)

`figure.html` always centers the image. To place an image *beside* text instead, use `figure-wrap.html`. For the full range of image options---side-by-side layouts, carousels, full-width jumbotrons, and more---see the [Images guide](../reference/images).

---

## Next step

**[Customizing Your Site](customizing)** --- your site still looks like the starter. Here is how to make it yours.

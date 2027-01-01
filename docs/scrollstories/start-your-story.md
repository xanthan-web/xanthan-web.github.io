---
title: Start Your Own Story
layout: default
date: 2026-10-14
summary: Make a page, paste in a short story, publish it, then borrow one move at a time from the demos.
---

# Start Your Own Story

{% include nav/scrollspy-toc.html %}

{: .lede}
Start with a moment you want the reader to understand: a place that changed, a detail in a photograph, a journey with a difficult crossing. A few images and a short passage are enough to find out how the form serves your idea.

The demos are long because they show everything at once, which is useful in a demo and discouraging in a first draft. Your first version should be short: a title over a photograph, a few paragraphs, and one picture with its caption. Publish that, then add to it.

Every Xanthan site can hold a ScrollStory. If you don't have a site yet, [choose a starter]({{ site.baseurl }}/docs/getting-started/templates) and follow [Create Your Site]({{ site.baseurl }}/docs/getting-started/). Pick the **ScrollStory** starter when the story is the whole site.

## Step 1: Make a page for the story

A story is one text file in a folder of its own. The folder keeps the story's pictures beside its words.

1. Open your repository on GitHub and press the **`.`** key. If the key does nothing, replace `.com` with `.dev` in the address bar and press Enter. An editor opens, with the site's files listed down the left.
2. Right-click the `scrollstories` folder and choose **New File...**
3. Type `my-story/index.md` and press Enter. The slash makes a folder called `my-story` with an empty page inside it.

Use your own folder name in place of `my-story`: lowercase, with hyphens instead of spaces. It becomes part of the story's web address.

In the **ScrollStory** starter the front page is a story too. It is the file called `index.md` at the top level of the list, outside every folder. To make your story the front page, skip the steps above and paste the text in Step 2 over everything in that file.

## Step 2: Paste in a short story

Paste this into the empty page. It is a complete story, and it works before you change a word.

```
{%raw%}---
title: The Station
author: Your Name
layout: scrollstory
header-image: /assets/images/site/default.jpg
header-title: The Station
header-subtitle: how a railway town lost its front door
---

For sixty years the station was the first thing a visitor saw. Say here what changed, and why a reader should care.

## What the photograph shows

{% include images/figure.html
  image-path="/assets/images/site/default.jpg"
  image-width="80%"
  caption="Say what this shows, and where the picture comes from."
  alt-text="Describe the picture for a reader who cannot see it."
%}

Point to a detail in the picture. A reader who has just looked at it will follow you there.

## What came next

Plain paragraphs carry the story between pictures. Add a heading whenever the story turns.{%endraw%}
```

It has three kinds of line:

- **Settings, between the two `---` lines.** Change the text after each colon. `header-image` is the photograph that fills the window when the page opens, with `header-title` and `header-subtitle` set across it. Leave `layout: scrollstory` alone; that line is what makes the page a ScrollStory.
- **Your writing.** Ordinary paragraphs, with `##` in front of a line to make it a section heading.
- **A picture.** The block that begins `{%raw%}{% include{%endraw%}` puts one image on the page. Each line inside it is one setting: which file, how wide, the caption, and a description for readers who cannot see it.

Replace the title, the subtitle, and the paragraphs with your own.

## Step 3: Publish it and look

1. In the left sidebar, click the **Source Control** icon
2. Type a short message, such as "Start my story"
3. Click **Commit & Push**

Give GitHub a minute or two, then go to your site's address followed by `/scrollstories/my-story/`. If you made your story the front page, go to your site's address with nothing after it. You should see a photograph filling the window with your title across it, and your paragraphs below. The photograph is a stand-in: an aerial view of a campus that comes with every starter.

Unless it is the front page, nothing on your site links to the story yet. [Navigation]({{ site.baseurl }}/docs/reference/navigation#top-navigation-bar) shows how to add it to the menu. [Make Your First Edit]({{ site.baseurl }}/docs/getting-started/first-edit) has more on saving and publishing, and [Troubleshooting]({{ site.baseurl }}/docs/reference/troubleshooting) can help if the page fails to appear.

## Step 4: Put in your own picture

1. Give the image file a lowercase name with hyphens, such as `station-1962.jpg`
2. Drag it from your computer onto the `my-story` folder in the file list, or right-click the folder and choose **Upload...**
3. In `index.md`, replace `/assets/images/site/default.jpg` with the file's name. It appears twice: once for the photograph at the top, once for the picture in the text.
4. Rewrite the caption and the description, then commit and push as before

If your story is the front page, drag the file onto the `images` folder at the top level of the list instead. In step 3, put `images/` in front of its name: `images/station-1962.jpg`.

A photograph straight from a camera or phone is usually far larger than a web page needs. [Making your images smaller]({{ site.baseurl }}/docs/reference/images#making-your-images-smaller) shows how to shrink it. [Pages & Front Matter]({{ site.baseurl }}/docs/reference/pages-and-front-matter#header-image-fields) lists the other settings for the photograph at the top.

## Borrow one move at a time

Now the demos are useful. Look at the two examples on the [ScrollStory page]({{ site.baseurl }}/docs/scrollstories/), then open **See how this is made** beneath an example to inspect the passage and instructions you can borrow.

Open [Seedling]({{ site.baseurl }}/scrollstories/seedling/) for an illustrated essay, [Forest]({{ site.baseurl }}/scrollstories/forest/) for visual movement, or [Trail]({{ site.baseurl }}/scrollstories/trail/) for a story that follows a map.

Pick one moment to try. Sketch it in ordinary language: *show the whole building, linger on the entrance, then reveal what replaced it.* Then copy the block that does it from the demo's text into your own page, and change the file names and words.

If you work with an AI assistant, [set it up with your site]({{ site.baseurl }}/docs/using-ai/) and ask for one small change:

> "In `scrollstories/my-story/index.md`, put the station photograph beside the opening paragraph instead of below it. Keep its caption and description. Tell me what you changed."

Once that passage reads well, try a visual moment from Forest:

> "Keep the old station photograph in view while the next two paragraphs scroll beside it, like the text beside an image in Forest. Then return to ordinary text. Explain what you changed so I can edit this section myself."

You supply the evidence and judge the arrangement. Asking for an explanation helps you recognize the pattern, so the next change becomes easier to direct.

## Read it as a visitor

Read the passage on a computer and a phone. Is the text comfortable to read? Can you see the detail it refers to? Check the links, captions, and credits.

Revise the pacing as you would revise a paragraph. Shorten a panel that holds up the story, give a difficult image more room, and use quieter prose between visual sections. Build another section once the first one works.

When you want to adjust a particular setting, the [Component Library]({{ site.baseurl }}/docs/reference/component-library#scrollstory-components) links to the technique guides.

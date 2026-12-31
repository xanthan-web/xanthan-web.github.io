---
layout: default
title: Customizing Your Site
date: 2026-08-16
summary: You have a live site that still looks like the starter. Here is what to do next, and why the technical work is the part you can hand off.
---

{% include nav/scrollspy-toc.html %}

# Customizing Your Site

{: .lede}
You have a live website, and it looks exactly like the starter site you copied: someone else's name, someone else's sample essays, someone else's colors. That is a strange place to be standing, and there is no use pretending the hard part is over.

It is also the right place to be standing. You are not facing a blank page. Every change from here is a small edit to something that already works, which is a much easier problem than building a site from nothing and hoping it runs.

If you have used a website builder, you may be expecting a gallery of templates at this point. That way of working has a cost. You choose the closest match, and then you live with the parts that do not fit, because the design belongs to the template and you are a guest in it. The starter you copied is only where you begin. Everything about it can be changed, so you do not have to settle for a design someone else made. You can describe the one you have in mind.

---

## The technical work is the part you can hand off

Xanthan is built so that an AI assistant can work on it usefully, and that was a design decision. The colors and type are kept in named variables instead of being scattered through the files; components take documented parameters; navigation is a short list in one place; and every page is plain text an assistant can read start to finish. When you ask for a change, there is one obvious place to make it.

So you can describe what you want in ordinary language ("make the headings warmer," "add a page for my CV") and let the assistant find the file and edit it. You judge the result.

Handing the work off is also a way into understanding your own site. Ask for a change, look at what moved, then ask *why that file*. You pick up the vocabulary by using it, which is faster than learning it first and building second.

None of it is required. Every change on this page can be made by hand, and the [Reference](../reference/pages-and-front-matter) pages document how. But learning CSS syntax well enough to change a color is time spent on something that probably isn't near the top of your list, and the structure is here so you can spend it elsewhere.

---

## What to do next

**Start by replacing the words yourself.** Open a page, select the sample text, type yours over it, commit. That is the entire operation, with no prompt, no assistant, and no syntax. Do two or three pages this way before anything else, because it is the fastest way to see that these really are text files and that you are not locked out of your own site.

That division is worth learning early. You do the writing. The machinery around it is the part you can hand off, and it is where an assistant saves you something.

**Give the site its name.** The name in the menu bar, on every page, is the `title:` line in `_config.yml`. Change the words after the colon and commit.

**Change how it looks.** Color and type do more than anything else to make a site feel yours. Your choices go in a short file of their own, a theme file, and [Colors & Fonts](../reference/colors-and-fonts) shows how to make it by hand. Keeping a whole palette consistent by hand is tedious, so this is a good job to give away.

> *"Give the site a warmer feel---a cream background, dark brown text, and a muted terracotta accent. Keep the hover and border colors in step with it, and put the changes in my own theme file."*

Xanthan also comes with a handful of finished [themes](../reference/themes), each a whole look you can switch on with one line. Treat a theme the way you treat the starter, as something to copy and change.

**Add a component.** Galleries, side-by-side images, scrolling sections and maps all take named parameters. You can copy them out of the Component Library yourself; asking is faster than looking up which parameter does what.

> *"Put a two-column image gallery on my projects page, with captions under each image."*

**Reshape the whole site.** Adding a page means writing it, naming it, and adding it to the navigation: two files that have to agree on one name.

> *"Add a page for my CV with proper headings, and put it in the top menu."*
>
> *"I don't need the sample essays. Delete them and remove them from the navigation."*

**Ask what things are.** This is the one people skip, and it is the one that compounds.

> *"What does the file in _includes actually do, and when would I edit it instead of a page?"*

---

## Where to go from here

- **[AI-Ready Website Building](../using-ai/)** --- how to set up an assistant, and why the structure matters
- **[Your First AI Edit](../using-ai/first-edit)** --- a small, safe change to try first
- **[Building with AI](../using-ai/prompts)** --- worked prompts grouped by what you are trying to do
- **[Reference](../reference/pages-and-front-matter)** --- for when you would rather look it up than ask

Nothing here is irreversible. Every change is versioned, so a bad idea is one undo away, and that is what makes it safe to experiment.

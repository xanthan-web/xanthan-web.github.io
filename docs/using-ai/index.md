---
title: AI-Ready Website Building
layout: default
date: 2026-02-16
summary: Why a site built for the second day — the day after AI makes it — needs a structure both you and the assistant can read.
---

{% include nav/scrollspy-toc.html %}

# AI-Ready Website Building

{: .lede}
We have all heard that AI can make a website for you. Sometimes it can. The harder question is what happens the next day: can you understand what it made, change a sentence, swap an image, fix a broken link, show someone else how the site works, and keep improving it without going back to the AI for every comma?

Xanthan is built for that second day.

An assistant does better work inside a clear structure, and so do you. Xanthan supplies one: pages written in Markdown, the menu kept as a short list, colors and fonts under plain names, and a set of documented parts such as figures and galleries. The assistant can tell where a change belongs. You can read what it changed, revise it, or undo it.

---

## AI works better with guardrails

A blank prompt can produce an impressive website mockup. It can also produce a pile of code that only the AI understands. That may be fine for a throwaway demo. It is a problem for a course site, a public humanities project, a portfolio, or anything you expect to maintain.

Xanthan gives the assistant something to work from. It doesn't have to invent a design every time you ask for a change, because it can see where the colors are kept, how the menu is set up, how images are added, and which parts already exist.

In practice, this means prompts like these are more likely to produce useful results:

> *"Give my site a warmer, more earthy palette, but keep the existing theme structure so I can edit the colors later."*

> *"Create a StoryMaps-style ScrollStory page with four sections. Use existing Xanthan components and explain where I should replace the placeholder images."*

> *"Add a gallery-style navigation page for these projects using the existing card grid include. Do not invent a new layout unless the current components cannot do it."*

None of this limits what you can ask for. It means that what comes back is a set of files you can still read next month.

---

## What Xanthan makes legible

Xanthan is organized so both humans and AI assistants can find the right place to make a change.

- **Content lives in Markdown files.** Pages are readable text files with a small front matter section at the top.
- **Navigation lives in YAML.** The top menu is a structured list, not hidden in a template.
- **Design choices use named variables.** Colors, fonts, spacing, borders, and shadows can be changed without hunting through every page.
- **Components have documented parameters.** Figures, cards, galleries, alerts, media players, and ScrollStory sections are reusable pieces with names and options.
- **Themes are separate files.** A palette can be swapped, copied, or customized without rewriting the whole design.

The assistant can make a targeted change instead of guessing, and you can check the result with ordinary reading skills.

---

## Open files make better collaboration

A generated website can hide the work that produced it. Xanthan keeps that work in view, which matters most in a class project or a shared archive, where making the site is part of what people are there to learn.

When the files are open and readable, students can see how their pages relate to the larger project. Instructors can comment on structure as well as prose. Contributors can learn from each other's examples. A future editor can return months later and understand enough to make a small change without regenerating the whole site.

An assistant helps here too. It meets each person at their own level of confidence, and what it produces still lands in files that everyone can read.

---

## You stay in the editorial role

Working this way is closer to briefing a capable typesetter than to ordering a finished product. You say what the page should do. The assistant writes the code. You look at the result and decide whether it serves the project.

The assistant can write CSS, assemble a page, and create files. It can't tell you whether your archive should feel spare or dense, whether a moving image clarifies the evidence or distracts from it, or whether the homepage sounds like you. Those are your calls, and they are the interesting ones.

A useful habit is to ask the AI to explain what it changed after it makes an edit:

> *"Explain the files you changed, why you changed them, and what I should edit by hand if I want to adjust this later."*

Each explanation teaches you a word or two, and the right word makes the next request more exact.

---

## Getting started: three ways in

The first two need nothing but a browser, and suit a change to one page. The third takes some setting up, and is the one to use when a change touches several files.

### 1. Browser-based chat

The simplest approach is to open [ChatGPT](https://chatgpt.com), [Claude](https://claude.ai), or another AI chat interface in your browser. Describe what you want, then paste the relevant piece of your code.

Start by giving the AI a quick orientation:

> *"I'm working on a website built with the Xanthan framework. It uses Jekyll, Markdown pages, YAML navigation, CSS custom properties, and Liquid includes. I want to [describe your goal]. Here's the relevant file:"*

Then paste the file contents. This works well for focused questions: changing a color, adding an image, fixing a page that will not display, or asking what a piece of syntax means.

### 2. GitHub Copilot in your browser

GitHub has a built-in AI assistant that can read your repository. If you have a GitHub account, you can open it by clicking the Copilot icon at the top of a repository page.

Because it can see your files, it can answer questions like *"why is my nav menu not showing up?"* or *"which pages use the scrollstory layout?"* without you copying each file into the chat.

GitHub Copilot is free for students and educators through [GitHub Education](https://education.github.com/).

### 3. An assistant that edits your files

For more substantial work, an assistant inside a code editor is the most capable option. It can read and change your files directly, and you can preview the result on your own computer before publishing it.

1. Follow [Editing on your own computer](../reference/working-locally#editing-on-your-own-computer), which installs GitHub Desktop and VS Code and copies your site to your computer. Both are free.
2. Add an assistant. **GitHub Copilot** works inside VS Code: look for the chat icon and sign in with your GitHub account. **Continue** is a free and open source alternative, installed from VS Code's Extensions panel. **Cursor** is a separate editor, based on VS Code, with an assistant built in.
3. Open your whole site folder in the editor, not a single file, so that the assistant can see how the parts fit together.
4. If you like, set up a [preview](../reference/working-locally#previewing-on-your-own-computer), so that you can see a change before anyone else does.

### Tell the assistant about Xanthan

Every starter comes with `AGENTS.md`, a file written for assistants. It explains how the site is put together and has a place for your own preferences; many assistants that work on your files read it without being asked. If your site is older and has no such file, point the assistant to the `docs` folder, which describes every component and setting. For a chat that cannot see your files, the Portfolio starter also has `ai.md`, a shorter version to paste in.

---

## A strong first prompt

When you start a conversation, give the AI context and boundaries:

> *"I'm working on a Xanthan site. Please preserve the existing framework patterns. Use Markdown for content, YAML for navigation, CSS variables for visual changes, and existing includes when possible. If you need to add new code, explain where it belongs and how I can edit it later."*

Then state the task in ordinary language:

> *"I want my homepage to feel more like a serious academic project with a bold visual edge. Suggest a plan first, then make the smallest set of changes that would get me there."*

A prompt like this says what you want and also what kind of result you can live with: one that fits the site and stays editable.

---

## What to ask AI to do

Start small if you are new to this. Ask the AI to change one visible thing, then ask it to explain the change.

Good early requests include:

- Change the color palette while preserving the theme file structure.
- Add an image to a page and explain how image paths work.
- Create a new page with the right front matter.
- Add a card grid, figure, media player, or alert using an existing include.
- Build a StoryMaps-style ScrollStory section from a short outline.
- Explain why something on the page looks different than expected.

See [Your First AI Edit](first-edit) for a gentle first pass, and [Building with AI](prompts) for more ambitious examples.

---

## Privacy note

When you use an AI assistant, the text you provide may be sent to that AI service for processing. Do not paste passwords, API keys, private student information, unpublished sensitive research, or anything you are not allowed to share with that service.

For most academic portfolios, course project sites, and public humanities pages, the files are already intended to be public. Still, it is worth noticing what you are sharing before you ask for help.

---

## Next steps

[Your First AI Edit](first-edit) is the place to begin if you haven't done this before. [Building with AI](prompts) has larger examples, arranged by what you are trying to do.

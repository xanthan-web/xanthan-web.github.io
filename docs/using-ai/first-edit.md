---
title: Your First AI Edit
layout: default
date: 2026-02-16
summary: "Your first few AI edits: change a color, swap a font, ask what a line does. Enough to see how the conversation goes before you try anything ambitious."
---

{% include nav/scrollspy-toc.html %}

# Your First AI Edit

{: .lede}
If you have never asked an AI to change anything technical, start here. Three small edits follow: change a color, swap a font, and ask the AI to explain what it is looking at. They are enough to show how the conversation goes before you try anything ambitious.

You'll need VS Code open with your Xanthan site and an AI assistant installed. If you haven't set that up yet, see the [setup instructions](./).

---

## How it works

AI assistants in VS Code have a chat panel where you type requests in plain language. You describe what you want; the AI reads your project files and suggests changes. You review the suggestion, accept or reject it, save the file, and refresh your browser to see the result.

That is the whole cycle: **ask, review, save, refresh.** Everything below is a variation on it.

---

## Try it: change a color

Open the AI chat panel in VS Code and type:

> *"Change the main highlight color on my site to a deep teal. Put the change in my own theme file, and make one if I don't have one."*

The second sentence is worth keeping. It has the AI leave Xanthan's own files alone, so your choices stay in one place that is easy to find and easy to undo. Beyond that, you don't need to know what the color is called in the code, or how colors work on websites. Finding that out is the AI's job.

The AI will find the name your site uses for its highlight color, a variable called something like `--accent-primary`. It will set that name to a teal in a small file in `assets/css/themes`, and if the file is new it will add a line to `_config.yml` that switches it on. It should adjust the related colors too (links when you hover over them, borders, button backgrounds) so that everything still goes together. You'll see a preview of the changes. Accept them, save the file, and refresh your browser.

**What you just learned, without studying anything:** your site's colors are named variables. Change one, and the new color appears on every page. You didn't need to know that going in. Now that you do, your next request can be more exact.

**If it's not quite right,** say so: "That's too green---more blue-teal, like the ocean." It usually takes a few rounds. That is how choosing a color goes, with or without an AI.

---

## Try it: swap a font

> *"Change my heading font to something that feels academic but not stuffy---a serif typeface, maybe something like what you'd see in a university press book."*

You are describing a *feeling* here, which is a perfectly good way to ask. You don't need to know font names, how fonts get loaded onto websites, or which file controls typography. "Academic but not stuffy" is enough to go on.

The AI does two things with that. It loads a new font (probably from Google Fonts, a free library of web typefaces) and sets the variable that controls heading fonts across your site. Both belong in your theme file. Accept the changes, save, and refresh.

**You may not like the first suggestion.** Treat it as a starting point. "That's too formal, something a little more modern" or "I like it but can we try one with a bit more personality?" is the kind of reply that gets you closer. The AI will offer alternatives, and you pick the one that fits.

---

## Try it: ask the AI to explain something

Open `assets/css/base.css`, where Xanthan keeps its defaults, and highlight a chunk that looks unfamiliar, such as the section with all the `--spacing` or `--radius` variables. Then ask:

> *"What does this section do? Explain it like I've never seen CSS before."*

The AI might say something like: *"These are spacing variables. `--spacing-sm` is a small gap, `--spacing-md` is a medium one, and `--spacing-lg` is a large one. Whenever the site needs space between elements---between a heading and a paragraph, between cards in a grid---it uses one of these instead of a raw number. That way you can make the whole site feel more spacious or more compact by adjusting a few values here."*

Now you know what "spacing variables" are, and you know the names. Next time you want to tighten up the space between sections, you can tell the AI *"reduce `--spacing-lg` a bit"* instead of *"make things less spread out."* Both will work, but the first gets you exactly what you want on the first try.

**Asking for explanations is how you learn the vocabulary.** Each term you pick up (*variable*, *accent color*, *media query*, *front matter*) makes your next prompt more exact and gives you more control over the result. There is no need to study them in advance. You pick them up by working with the materials and asking as questions come up.

You don't have to memorize anything. It is enough to know that you *can* ask and get a clear, patient answer. Before long the code stops being a black box, and you are making editorial decisions knowing what you are choosing between.

---

## How to ask well

The more specific the request, the better the result. Compare:

| Vague | Specific |
|-------|----------|
| "Change the colors" | "Give my site a warm palette---cream background, dark brown text, rust-colored accents" |
| "Make text bigger" | "Increase the body font size slightly and add more line spacing for readability" |
| "Fix the spacing" | "There's too much space between the navigation bar and the page title---reduce it" |
| "Add an image" | "Add a right-aligned image with a caption in my about page, using the figure include" |

The specific versions tell the AI *what*, *where*, and *what feeling you're after*. The vague versions force the AI to guess, and it will often guess wrong.

**Xanthan's own terms help too.** If you know you're working with a "card grid" or a "jumbotron" or "front matter," use those terms. The AI will recognize them and make changes in the right place. But if you don't know the term, describe what you see: "the big image at the top of the page" works fine.

---

## When things don't look right

It will happen, and it is easy to fix:

- **Undo** --- press `Cmd+Z` (Mac) or `Ctrl+Z` (Windows) to reverse the change instantly
- **Be more specific** --- "That's too dark, make the background lighter" or "I meant only the headings, not all the text"
- **Ask for alternatives** --- "What are other ways to do this?" often surfaces better approaches
- **Ask why** --- "Why does it look different on this page?" helps diagnose when a change doesn't apply the way you expected

The AI doesn't get offended by feedback. Tell it what's wrong, and it'll adjust.

---

## What you're learning without trying

After a few of these conversations you will start to notice things, because you have been working with the materials:

- That colors and fonts are variables with names like `--accent-primary`: Xanthan's defaults in `base.css`, and your choices in a theme file
- That spacing uses a consistent system (`--spacing-sm`, `--spacing-md`, `--spacing-lg`)
- That components are included with `{% raw %}{% include ... %}{% endraw %}` tags and have parameters
- That your site's navigation is a YAML file listing page titles and URLs

None of this is required knowledge. It builds up as you go, and each piece makes your next request more exact.

---

## Next step

That is the cycle: ask, review, save, refresh. [Building with AI](prompts) applies it to larger changes, with examples arranged by what you are trying to do, from a new look for the whole site to entire new pages.

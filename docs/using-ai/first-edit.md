---
title: Your First AI Edit
layout: default
date: 2026-02-16
summary: "Two ways to begin. In your browser, with one page and any AI chat. Then on your own computer, where the assistant can change the files itself."
---

{% include nav/scrollspy-toc.html %}

# Your First AI Edit

{: .lede}
If you have never asked an AI to change anything technical, start here. The first edit needs only your browser: one page of your site, and whichever AI chat you already use. The three after it are for an assistant that can work on your files directly, which takes some setting up and is worth it if you mean to do this often.

---

## In your browser: one page

An AI chat such as [ChatGPT](https://chatgpt.com) or [Claude](https://claude.ai) cannot see your site. You show it one page, it hands you back a changed version, and you decide whether to use it. This suits any change to a single file.

### Ask it to explain the page

1. In your repository on GitHub, click **`index.md`**, then the pencil icon (✏️)
2. Select everything in the file and copy it
3. Paste it into the chat, with this above it:

> *"This is the homepage of my website. It is a Markdown page built with Jekyll, using a framework called Xanthan. Explain what each part does, for someone who has never seen one of these files. Don't change anything yet."*

Read the answer beside the file. You will find out which lines are settings, which are your words, and which put something on the page, such as a row of cards.

### Ask for one change

> *"Add a section near the end with the heading 'Current Projects' and a list of three projects, each with its name in bold and one sentence about it. Use placeholder text that I can replace. Leave everything else exactly as it is, and give me the whole file back in a code block."*

The last sentence matters. Without "exactly as it is," an assistant may tidy up things you wanted left alone. Without "in a code block," you may get a nicely formatted page instead of the text file behind it.

### Put it in your site

1. Copy the whole of the code block
2. Back on GitHub, select everything in the file and paste over it
3. Look it over. The top should still begin with a line of three dashes, and any line that begins with `{% raw %}{%{% endraw %}` should still be there
4. Replace the placeholder text with your own, and click **Commit changes...**

A minute or two later the new section is on your homepage. If it went wrong, nothing is lost: GitHub keeps the earlier version, under **History** at the top of the file.

---

## On your own computer: an assistant that edits the files

A chat in the browser is awkward once a change touches more than one file, and changing how a site looks usually does. For that, use an assistant inside a code editor. It can read the whole site, make the change where it belongs, and show you what it did.

[Setting up an assistant](./#3-an-assistant-that-edits-your-files) has the steps. The rest of this page assumes you have VS Code open with your site and an assistant in it.

You type requests in plain language in the assistant's chat panel. It reads your files and suggests changes; you accept them or turn them down. To see the result, save the files and refresh your [local preview](../reference/working-locally#previewing-on-your-own-computer). If you haven't set up a preview, commit and push, and look at your live site a minute or two later.

That is the whole cycle: **ask, review, save, look.** Everything below is a variation on it.

---

### Change a color

Open the AI chat panel in VS Code and type:

> *"Change the main highlight color on my site to a deep teal. Put the change in my own theme file, and make one if I don't have one."*

The second sentence is worth keeping. It has the AI leave Xanthan's own files alone, so your choices stay in one place that is easy to find and easy to undo. Beyond that, you don't need to know what the color is called in the code, or how colors work on websites. Finding that out is the AI's job.

The AI will find the name your site uses for its highlight color, a variable called something like `--accent-primary`. It will set that name to a teal in a small file in `assets/css/themes`, and if the file is new it will add a line to `_config.yml` that switches it on. It should adjust the related colors too (links when you hover over them, borders, button backgrounds) so that everything still goes together. You'll see a preview of the changes. Accept them, save, and look.

**What you just learned, without studying anything:** your site's colors are named variables. Change one, and the new color appears on every page. You didn't need to know that going in. Now that you do, your next request can be more exact.

**If it's not quite right,** say so: "That's too green---more blue-teal, like the ocean." It usually takes a few rounds. That is how choosing a color goes, with or without an AI.

---

### Swap a font

> *"Change my heading font to something that feels academic but not stuffy---a serif typeface, maybe something like what you'd see in a university press book."*

You are describing a *feeling* here, which is a perfectly good way to ask. You don't need to know font names, how fonts get loaded onto websites, or which file controls typography. "Academic but not stuffy" is enough to go on.

The AI does two things with that. It loads a new font (probably from Google Fonts, a free library of web typefaces) and sets the variable that controls heading fonts across your site. Both belong in your theme file. Accept the changes, save, and look.

**You may not like the first suggestion.** Treat it as a starting point. "That's too formal, something a little more modern" or "I like it but can we try one with a bit more personality?" is the kind of reply that gets you closer. The AI will offer alternatives, and you pick the one that fits.

---

### Ask for an explanation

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
| "Add an image" | "Put an image with a caption to the right of the first paragraph on my research page, using the figure-wrap include" |

The specific versions tell the AI *what*, *where*, and *what feeling you're after*. The vague versions force the AI to guess, and it will often guess wrong.

**Xanthan's own terms help too.** If you know you're working with a "card grid" or a "jumbotron" or "front matter," use those terms. The AI will recognize them and make changes in the right place. But if you don't know the term, describe what you see: "the big image at the top of the page" works fine.

---

## When things don't look right

It will happen, and it is easy to fix:

- **Undo** --- press `Cmd+Z` (Mac) or `Ctrl+Z` (Windows) to reverse the change before you commit it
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

[Building with AI](prompts) goes on to larger changes, with examples arranged by what you are trying to do, from a new look for the whole site to entire new pages.

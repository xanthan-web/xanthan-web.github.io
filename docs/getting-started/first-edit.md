---
layout: default
title: Make Your First Edit
date: 2026-02-14
summary: Edit a file, save it, and watch the change appear on your live site — the full cycle, once, so you can see how it works.
---

{% include nav/scrollspy-toc.html %}

# Make Your First Edit

{: .lede}
Your site is live, and for the moment it says what the sample says. Change one thing now, to see the whole cycle once: edit a file, save it, and watch the change turn up on the site.

---

## Make a change

1. Go to your repository on GitHub (e.g., `github.com/YOUR-USERNAME/YOUR-REPO`)
2. In the list of files, click **`index.md`**. That is your homepage.
3. Click the pencil icon (✏️) near the top right of the file
4. Find the `title:` line in the front matter (the section between the `---` markers at the top), and change it to your name, your project's name, or whatever fits
5. Below the front matter, add a sentence or two of your own

For example, if the front matter says:
```yaml
title: My Portfolio
```
Change it to:
```yaml
title: Sarah Martinez
```

And below the closing `---`, add something like:
```markdown
I study medieval cartography at UNM and I'm interested in how maps shape political imagination.
```

The title shows on the browser's tab. The sentence shows on the page.

---

## Commit it

1. Click the green **Commit changes...** button
2. Type a short message describing what you changed (e.g., "Update homepage title")
3. Click **Commit changes**

To commit is to save, with a note to yourself about why. There is no separate step to publish it.

---

## See it live

GitHub Pages will rebuild your site automatically. This takes about 1--2 minutes.

1. Click the **Actions** tab, in the row of tabs across the top of your repository, to watch the build
2. When the yellow dot turns green, refresh your live site

Your change is live on the open web.

---

## What just happened

You edited a file and committed the change, which saved a snapshot you can go back to, and GitHub rebuilt the site. Every edit you ever make will be that same cycle. There is nothing else behind it: text files, and a service that publishes them. The files can be hosted anywhere, and if you ignore the site for ten years it should still be working when you come back.

---

## When to use the editor

What you just did works for one file at a time. It is the right tool for fixing a date or adding a paragraph. It has no way to copy a folder or rename one, and much of a website is folders: a new essay is a folder, and so is an object with its pictures.

For that, GitHub has an editor. It opens in your browser, so there is still nothing to install.

| What you are doing | Use |
|---|---|
| Changing the words on one page | GitHub's own page and the pencil, as above |
| Adding, copying, renaming, or moving a folder | The editor |
| Changing several files at once | The editor |
| Working on a class site | The editor, from the start. The first thing you do is copy a folder |
{: .auto-table}

The editor takes an afternoon to get used to. After that it is the easier of the two, and there is no reason to go back to the pencil unless you want to.

### Open the editor

1. Go to your repository on GitHub
2. Press the **`.`** key on your keyboard

   Sometimes the key does nothing; it depends on your browser and keyboard layout. If so, replace `.com` with `.dev` in the address bar, so `github.com/YOUR-USERNAME/YOUR-REPO` becomes `github.dev/YOUR-USERNAME/YOUR-REPO`, and press Enter. It opens the same editor.

The screen that opens looks like something a programmer would use, because it is. You need two parts of it: the list of your files down the left, and the large area on the right where a file opens when you click it. Right-click a file or a folder to copy, rename, or delete it.

### Save and publish

Nothing you do in the editor reaches your site until you commit it.

1. In the left sidebar, click the **Source Control** icon (it looks like a branch, and should show a badge with the number of changed files)
2. You'll see your changed files listed
3. Type a short message describing what you changed
4. Click **Commit & Push**

That one click saves your changes and sends them to GitHub, which rebuilds the site as before.

If you come to work on the site most days, you can also [edit on your own computer](../reference/working-locally), where a change shows as soon as you save it.

---

## Next step

**[Add an Image](add-an-image)** --- put a photo on your site.

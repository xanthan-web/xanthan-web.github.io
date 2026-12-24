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

## Open the code editor

GitHub has an editor built in. It runs in your browser, so there is nothing to install.

1. Go to your repository on GitHub (e.g., `github.com/YOUR-USERNAME/YOUR-REPO`)
2. Press the **`.`** key on your keyboard

   Sometimes the key does nothing; it depends on your browser and keyboard layout. If so, replace `.com` with `.dev` in the address bar, so `github.com/YOUR-USERNAME/YOUR-REPO` becomes `github.dev/YOUR-USERNAME/YOUR-REPO`, and press Enter. It opens the same editor.

The screen that opens looks like something a programmer would use, because it is. You need two parts of it: the list of your files down the left, and the large area on the right where a file opens when you click it.

---

## Make a change

1. In the file tree on the left, click **`index.md`** to open your homepage
2. Find the `title:` line in the front matter (the section between the `---` markers at the top)
3. Change the title to something of your own---your name, your project name, whatever fits
4. Below the front matter, add a sentence or two of your own text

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

---

## Save and publish

1. In the left sidebar, click the **Source Control** icon (it looks like a branch, and should show a badge with the number of changed files)
2. You'll see your changed file listed
3. Type a short message describing what you changed (e.g., "Update homepage title")
4. Click **Commit & Push**

That one click saves your change and sends it to GitHub. There is no separate step to publish it.

---

## See it live

GitHub Pages will rebuild your site automatically. This takes about 1--2 minutes.

1. Go to your repository page on GitHub (press the GitHub icon in the bottom-left of the editor, or navigate to `github.com/YOUR-USERNAME/YOUR-REPO`)
2. Click the **Actions** tab to watch the build progress
3. When the yellow dot turns green, refresh your live site

Your change is live on the open web.

---

## What just happened

You edited a file, committed the change (which saves a snapshot you can go back to), and pushed it to GitHub, which rebuilt the site. Every edit you ever make will be that same cycle. There is nothing else behind it: text files, and a service that publishes them. The files can be hosted anywhere, and if you ignore the site for ten years it should still be working when you come back.

---

## Next step

**[Add an Image](add-an-image)** --- put a photo on your site.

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

The pictures show GitHub on a computer screen, with a ring around the part to look for. If yours has a dark background, that is only a setting, and everything is in the same place.

---

## Make a change

1. Go to your repository on GitHub (e.g., `github.com/YOUR-USERNAME/YOUR-REPO`)
2. In the list of files, click **`index.md`**. That is your homepage. You may need to scroll down, since the folders come first.

   ![The list of files in a repository, with index.md circled.]({{ site.baseurl }}/assets/images/site/first-edit/file-list.png){: .screenshot width="710"}

3. The file opens in a preview. Click the pencil icon, at the right-hand end of the bar above it.

   ![The bar above a file on GitHub. The pencil icon at its right-hand end is circled.]({{ site.baseurl }}/assets/images/site/first-edit/pencil.png){: .screenshot width="729"}

4. Find the `title:` line in the front matter (the section between the `---` markers at the top), and change it to your name, your project's name, or whatever fits.

   ![The file open for editing. The title line, second from the top, is circled and now reads Sarah Martinez.]({{ site.baseurl }}/assets/images/site/first-edit/title-line.png){: .screenshot width="725"}

5. Below the front matter, add a sentence or two of your own

For example, if the front matter says:
```yaml
title: Your Name
```
Change it to:
```yaml
title: Sarah Martinez
```

And below the closing `---`, add something like:
```markdown
I study medieval cartography at UNM and I'm interested in how maps shape political imagination.
```

The title shows on the browser's tab. The sentence shows on the page. If your title has a colon in it, put quotation marks around the whole of it: `title: "Maps: A History"`.

The name in the menu bar is kept somewhere else, in a file called `_config.yml`. Open it the same way when you are ready, and change the words after `title:`.

---

## Commit it

1. Click the green **Commit changes...** button, above the top right corner of the file. It stays pale until you have changed something.

   ![The green Commit changes button, circled, above the top right corner of the file.]({{ site.baseurl }}/assets/images/site/first-edit/commit-button.png){: .screenshot width="733"}

2. A box opens. Under **Commit message**, type a few words about what you changed (e.g., "Update homepage title")
3. Leave the other choices as they are, and click **Commit changes** at the bottom of the box.

   ![The Commit changes box, with a short message typed at the top and the green Commit changes button circled at the bottom.]({{ site.baseurl }}/assets/images/site/first-edit/commit-box.png){: .screenshot width="480"}

To commit is to save, with a note to yourself about why. There is no separate step to publish it.

---

## See it live

GitHub Pages will rebuild your site automatically. This takes about 1--2 minutes.

1. Click the **Actions** tab, in the row of tabs across the top of your repository, to watch the build

   ![The row of tabs across the top of a repository, with Actions circled.]({{ site.baseurl }}/assets/images/site/first-edit/actions-tab.png){: .screenshot width="600"}

2. Look at the top line of the list. A yellow dot means the site is still being built. When it becomes a green check mark, refresh your live site.

   ![One line from the Actions page: a green check mark beside the words pages build and deployment.]({{ site.baseurl }}/assets/images/site/first-edit/build-done.png){: .screenshot width="640"}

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

3. The first time, a box may ask whether "GitHub Repositories" can sign in using GitHub. That is the editor asking to open your files. Click **Allow**.

   ![A box reading: The extension GitHub Repositories wants to sign in using GitHub. Its buttons are Cancel and Allow.]({{ site.baseurl }}/assets/images/site/first-edit/editor-sign-in.png){: .screenshot width="450"}

The screen that opens looks like something a programmer would use, because it is. You need two parts of it: the list of your files down the left, and the large area on the right where a file opens when you click it.

![The editor. The list of files on the left and the open file on the right are each circled.]({{ site.baseurl }}/assets/images/site/first-edit/editor-screen.png){: .screenshot width="720"}

Right-click a file or a folder to copy, rename, or delete it. On a Mac trackpad, that is a click with two fingers.

![The menu that opens when you right-click a folder. Copy and Rename are circled.]({{ site.baseurl }}/assets/images/site/first-edit/editor-menu.png){: .screenshot width="380"}

To make a copy, choose **Copy**, then right-click the name of the folder it should go in and choose **Paste**.

### Save and publish

Nothing you do in the editor reaches your site until you commit it.

1. At the far left, click the **Source Control** icon. It looks like a branch, and shows the number of files you have changed.
2. You'll see your changed files listed
3. In the box at the top, type a short message describing what you changed
4. Click **Commit & Push**. If a blue-green note is covering the button, close it with its **×**, or click an empty part of the panel.

   ![The Source Control panel. Its icon, showing the number 1, and the blue Commit and Push button are circled. A typed message sits above the button and the changed file is listed below it.]({{ site.baseurl }}/assets/images/site/first-edit/editor-commit.png){: .screenshot width="312"}

That one click saves your changes and sends them to GitHub, which rebuilds the site as before.

If you come to work on the site most days, you can also [edit on your own computer](../reference/working-locally), where a change shows as soon as you save it.

---

## Next step

**[Add an Image](add-an-image)** --- put a photo on your site.

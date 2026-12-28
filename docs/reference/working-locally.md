---
title: Working Locally
layout: default
date: 2025-01-01
---

# Working Locally

{% include nav/scrollspy-toc.html %}

{: .lede}
**You do not need any of this.** You can build, edit, and publish an entire Xanthan site from your browser and never install a thing. This page is here for when you want to work faster, not because the work requires it.

Two things change once a site gets busy. Every push to GitHub means waiting a minute or two to see whether an edit worked, and the browser editor gets awkward when you're moving many files at once. Working on your own computer removes both problems: edit, save, refresh, see it immediately.

There are two halves to this, and they are independent. You can set up local *editing* without local *previewing*, or the reverse.

---

## Editing on your own computer

For frequent editing, working on your own computer is faster and more flexible. You'll need two free tools.

### 1. Install the tools

- **[GitHub Desktop](https://desktop.github.com)** --- keeps your local files and GitHub repository in sync
- **[Visual Studio Code](https://code.visualstudio.com)** --- a proper code editor with file management, search/replace, and AI assistant support

### 2. Clone your repository

1. In GitHub Desktop, go to **File > Clone Repository**
2. Find your site's repository in the GitHub.com tab
3. Select it and click **Clone**
4. Choose where on your computer you want the files

### 3. Edit in VS Code

1. In GitHub Desktop, click **"Open in Visual Studio Code"**
2. VS Code opens with your full project loaded
3. Edit files, add images, rename and move things---all with a real file manager

### 4. Commit and push

When you save a file, GitHub Desktop notices the change automatically:

1. Switch to GitHub Desktop
2. Your changed files appear in the left sidebar
3. Add a short summary of what you changed
4. Click **"Commit to main"**
5. Click **"Push origin"** to send changes to GitHub

Your site rebuilds automatically in about a minute.

### Before you commit

A quick checklist to prevent common errors:

- Matching quotes in include blocks (`"..."` not `"...'`)
- File paths that match actual file locations exactly
- Include blocks with proper delimiters (`{%raw%}{% ... %}{%endraw%}`)
- Front matter properly formatted between `---` markers

---

## Three ways to edit

| | GitHub's own page | GitHub's editor | Your own computer |
|---|---|---|---|
| **How you open it** | The pencil on any file | The `.` key | GitHub Desktop, then VS Code |
| **Setup** | None | None | Install 2 apps |
| **Best for** | Changing one page | Anything with folders, or several files | Working on the site most days |
| **Copy, rename, and move folders** | No | Yes | Yes |
| **Works offline** | No | No | Yes |
| **AI assistants that edit your files** | No | Limited | Yes (Copilot, Cursor, etc.) |
| **See a change before publishing** | No | No | Yes (see below) |
{: .auto-table}

The editor and VS Code are nearly the same program, so what you learn in one carries over to the other. [When to use the editor](../getting-started/first-edit#when-to-use-the-editor) introduces it.

---

## Previewing on your own computer

The rest of this page covers instant local preview. It is the more involved half, and the one you are least likely to need early on.

Every push to GitHub means a minute or two of waiting while the site rebuilds. A local preview builds the site on your own computer instead: save a file, refresh the browser, and the change is there. Nothing is published until you push.

It takes one app, Docker Desktop, and one command. Docker runs software in a sealed box of its own, so nothing has to be installed on your computer piece by piece. Here the box holds Jekyll, the program GitHub Pages uses to build your site, at the version GitHub uses. That is why a preview on your computer matches what GitHub will publish.

Two small files in your site folder tell Docker what to do. You never need to open either.

- **`docker-compose.yaml`** starts the preview.
- **`Gemfile`** lists the software that builds the site, at the same versions GitHub Pages uses.

---

## Install Docker Desktop

You do this once.

1. Download [Docker Desktop](https://www.docker.com/products/docker-desktop) and install it, accepting the default settings. It is [free for personal and educational use](https://docs.docker.com/subscription/desktop-license/).
2. Open it. When it is running, a whale icon appears in the menu bar (Mac) or the system tray (Windows).

Docker Desktop has to be open whenever you want a preview. Leave room for it, too: the app takes nearly 2 GB, and the first preview downloads about 1.6 GB more. On a nearly full disk, Docker fails in confusing ways.

---

## Open a terminal in your site folder

The preview starts from a terminal that is "in" your site folder.

1. Open a terminal. On a Mac, press `Command + Space`, type "Terminal", and press Enter. On Windows, press the Windows key, type "PowerShell", and press Enter.
2. Type `cd ` (the letters "cd" and a space) but do not press Enter yet.
3. Drag your site folder from Finder or File Explorer into the terminal window. Its full path appears after `cd `.
4. Press Enter.

```bash
cd /Users/yourname/Documents/my-site
```

To check that you are in the right place, type `ls` (Mac) or `dir` (Windows). You should see `_config.yml`, `docker-compose.yaml`, and folders such as `assets` and `docs`.

---

## Start the preview

1. Make sure Docker Desktop is open.
2. In the terminal, type:

   ```bash
   docker compose up
   ```

3. Wait for these lines:

   ```
   Server address: http://0.0.0.0:4000
   Server running... press ctrl-c to stop.
   ```

4. Open `http://localhost:4000` in your browser. If your `_config.yml` sets a `baseurl`, add it to the address: a site with `baseurl: /medieval-maps` is at `http://localhost:4000/medieval-maps/`.

Edit a file, save it, and refresh the browser to see the change. Press `Ctrl + C` in the terminal when you are done.

The first run takes a few minutes, because Docker downloads Ruby, the language Jekyll is written in, and the handful of libraries the `Gemfile` lists. It keeps both, so later runs start in a few seconds and need no internet connection.

---

## A typical session

1. Open Docker Desktop, then a terminal in your site folder, and run `docker compose up`.
2. Edit in VS Code. Save, refresh the browser, look.
3. Stop the preview with `Ctrl + C`.
4. Commit and push from GitHub Desktop (see [Editing on your own computer](#editing-on-your-own-computer)).

A preview earns its keep when you are changing layout, colors, or many pages at once, and when you want to catch a mistake before it is published. For fixing a typo, the browser editor is still quicker.

---

## If something goes wrong

### "Cannot connect to the Docker daemon"

Docker Desktop is not running. Open it, wait for the whale icon, and try again.

### "Could not reach host index.rubygems.org"

The first run needs an internet connection, and so does the first run after the `Gemfile` changes. Connect, then run `docker compose up` again.

### "Port is already allocated"

Another preview is already running on port 4000, perhaps in a terminal window you forgot about. Stop that one, or use a different port: in `docker-compose.yaml`, change `"4000:4000"` to `"4001:4000"`, then visit `http://localhost:4001`.

### The browser says "Not Found"

Your site has a `baseurl`, and the preview lives under it. Look in the terminal for the line beginning `Server address:`. It ends with the path to add, such as `/medieval-maps/`.

### A change does not appear

1. Check that you saved the file.
2. Look at the terminal. If a page has an error, Jekyll says so there and names the file.
3. Refresh the browser. If the page still looks stale, do a hard refresh: `Cmd + Shift + R` (Mac) or `Ctrl + Shift + R` (Windows).
4. Changes to `_config.yml` are only read when the preview starts. Stop it and start it again.

### There is no `docker-compose.yaml` in my folder

Your site was made before Xanthan included one. Copy [`docker-compose.yaml`](https://github.com/xanthan-web/xanthan-web.github.io/blob/main/docker-compose.yaml) and [`Gemfile`](https://github.com/xanthan-web/xanthan-web.github.io/blob/main/Gemfile) from the Xanthan repository into your site folder, replacing the old `Gemfile`. If the folder has a `Gemfile.lock` or a `Dockerfile`, delete them. They belong to the old setup, and GitHub does not use either to publish your site.

---

## If you already have Ruby

You can skip Docker. With Ruby 3.3 or newer, run `bundle install` once, then `bundle exec jekyll serve` whenever you want a preview. It reads the same `Gemfile`, so it builds the same site at the same address. If you are not sure whether you have Ruby, use Docker.

---

## Next steps

- **[Using AI](../using-ai/)** --- assistants do their best work with the whole site folder open on your computer.
- **[Colors & Fonts](colors-and-fonts)** --- easier to experiment with when every change shows at once.
- **[Typography](typography) and [Images](images)** --- try a layout locally before you publish it.

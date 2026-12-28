---
layout: default
title: Add Your Work to a Class Site
date: 2026-12-24
summary: "Make your own copy of the class site, build your page in it, and send the finished page back: the website steps for a class project, from the first click to the last."
---

{% include nav/scrollspy-toc.html %}

# Add Your Work to a Class Site

{: .lede}
By the end you will have a page of your own on your class's website, on the open web. You build it in your own copy of the site, where nothing you do can disturb anyone else's work, and send it to the class site when it is ready.

These are the website steps only. What to write, when it is due, and how it is graded are in your syllabus and on your class's own instructions page.

---

## Step 1: Get your own copy

You need a free [GitHub](https://github.com/signup) account and a laptop or desktop computer, not a phone. The editor depends on right-clicking. On a Mac trackpad, that is a click with two fingers.

### Fork the class repository

A fork is your own complete copy of the class site's files, kept under your account. You can change anything in it without touching the class site.

1. Sign in to GitHub and open the class repository, at the address on your instructor's page. You should see a list of files and folders, not the website.
2. Click **Fork**, near the top right.
3. Keep the default settings, including the name, and click **Create fork**.
4. Check the address bar. It should now show your username: `github.com/YOUR-USERNAME/CLASS-SITE`.

Do not rename the fork, now or later. On some class sites the settings include the original name, and a renamed copy loses its styling and images.

### Turn on your preview site

Your fork holds the files. GitHub Pages turns them into a website of your own, where you can see your page as readers will.

1. In your fork, click **Settings**.
2. Click **Pages** in the left sidebar.
3. Under **Build and deployment**, set **Source** to **Deploy from a branch**.
4. Under **Branch**, change **None** to **main**, leave the folder as **/ (root)**, and click **Save**. If the list offers `master` and no `main`, choose `master`.
5. Wait a minute or two, then go back to **Settings**, then **Pages**. Your preview address appears near the top.

Bookmark two addresses.

- **Your copy of the files**, where you work: `https://github.com/YOUR-USERNAME/CLASS-SITE`
- **Your preview site**, where you look: `https://YOUR-USERNAME.github.io/CLASS-SITE/`

---

## Step 2: Make your page

### Copy the starter folder

Every contribution is a folder with a page inside it. Yours begins as a copy of a starter folder, and your instructor's page says which one.

1. Open your fork, and check that the address shows your username.
2. Press the **`.`** key. If the key does nothing, replace `.com` with `.dev` in the address bar and press Enter. An editor opens, with the site's files listed down the left. This is where you will do all your work. GitHub's ordinary pages also have a pencil for editing, but they cannot copy a folder.
3. Right-click the starter folder and choose **Copy**. Nothing visible happens.
4. Right-click the name of the folder that contains it, not anything inside it, and choose **Paste**. A new folder appears with `copy` in its name.
5. Right-click that copy, choose **Rename**, type your folder name, and press Enter.

A folder name is lowercase, with hyphens instead of spaces, and unlike anyone else's: `water-rights-1907`, not `Water Rights copy`. It becomes part of your page's web address. If your instructor's page sets a pattern for the name, follow it.

### Write

Open `index.md` in your folder. The lines between the two `---` lines at the top are the page's settings. Change only the text after each colon; your instructor's page says which lines, and whether any must be typed a particular way. Below them, replace the sample text with your own.

Images go inside your own folder; your instructor's page says exactly where. Name each file in lowercase with hyphens, then drag it onto the folder in the file list, or right-click the folder and choose **Upload...**. To place one, copy an image block from the sample and change the file name, caption, and credit. The name in the page must match the file exactly, capitals and ending included.

### Commit, then check

One rule matters more than any other: **nothing you change reaches your copy on GitHub, or your preview site, until you commit it.** Until then, your typing exists only in your browser.

1. Click the **Source Control** icon in the bar on the far left, the one with a number on it.
2. Read the list of changes. Every file should be inside your own folder. If one is not, stop and ask your instructor.
3. Type a short message saying what you did, and click **Commit & Push**. [Save and publish](../getting-started/first-edit#save-and-publish) has more detail.
4. On GitHub, open your fork and click the **Actions** tab. The top line is your change. A yellow dot means the site is rebuilding, a green checkmark means it is done, and a red X means the build failed. If the tab says workflows are off for your fork, click the green button to turn them on.
5. Once it is green, open your preview address, followed by the path to your folder, such as `essays/your-folder-name/`, and reload.

Do this after every round of work, not once at the end.

### If something goes wrong

Before you commit, you can always start over. In Source Control, hover over **Changes**, click the curved arrow (**Discard All Changes**), and confirm. Everything returns to your last commit.

- **The copy landed in the wrong folder.** Discard, copy again, and this time paste onto the name of the folder that holds the starter.
- **The starter has disappeared.** You renamed the sample instead of the copy. Discard and start again.
- **Your page did not change.** You have not committed (Source Control still lists files), or the build is still running (wait for green, then reload), or it failed (a red X). A failed build is nearly always one small typo, and [Site not updating](../reference/troubleshooting#site-not-updating) shows how to find it.
- **You already committed a mistake.** Fix it in the editor and commit again. Only the end result is handed in.

---

## Step 3: Hand it in

### Check your work

Open your page at your preview address and go down this list.

- Your folder has its own lowercase, hyphenated name, and the starter folder is untouched.
- The lines at the top of `index.md` are filled in.
- No placeholder text is left over from the starter.
- Every image appears, with a caption and a credit.
- The page looks right from top to bottom.
- Source Control shows no uncommitted changes.

### Open a pull request

A pull request asks the class site to take in your work. Your instructor reviews it and publishes it.

1. Go to your fork on GitHub.
2. Click **Contribute**, just above the list of files, then **Open pull request**. If there is no **Contribute** button, click the **Pull requests** tab, then **New pull request**.
3. Check where it is going. At the top, the left side (the base) should be the class repository, and the right side (the head) your own copy.
4. Check what it contains. Scroll down to the list of changed files. Every one should be inside your folder. If any is not, stop and ask your instructor.
5. Add a title and a short note (your instructor's page says what to include), and click **Create pull request**.

Then hand in the address of your page wherever your instructor asks for it.

### Revise, and keep your copy current

If your instructor asks for changes, do not open a second pull request. Edit and commit in your copy as before, and the open pull request updates by itself. Leave a comment on it to say what you changed.

Once the pull request is merged, your page is on the class site. Before you change anything else, open your fork and click **Sync fork**, then **Update branch**. That brings your copy up to date with the class site, so your next pull request carries only new work.

Fork, commit, pull request: this is how most open projects on the web take in contributions, and you have now done all three.

---

## Next step

**[Troubleshooting](../reference/troubleshooting)** --- for the image that will not show and the site that will not update.

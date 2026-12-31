---
layout: default
title: Run a Class Project
date: 2026-12-24
summary: "What to decide, set up, and write so that a whole class can add work to one site: how students get their own copy, how their pages reach the class site, and how to review them first."
---

{% include nav/scrollspy-toc.html %}

# Run a Class Project

{: .lede}
A class site asks a room of people who have never used GitHub to add work to one website without overwriting each other's. The procedure that makes that possible is the same for every class, so it is written down once: here for you, and in [Add Your Work to a Class Site](students) for your students. What is left for you to write is one short page about your own assignment.

---

## Decide before the first class

Four decisions shape everything that follows. Write the answers down, because they become your class page.

- **Who can see it.** A free GitHub Pages site is public. So is each student's working copy, drafts included.
- **Whose names appear.** Decide whether pages carry students' names, and find out what permission your institution requires before student work is published. A GitHub username appears in the address of a student's working copy and in the site's public history, so a student who should not be identifiable needs a username that is not their name.
- **What each student contributes.** One essay, four objects, an essay and the objects it argues from. Whatever it is, each contribution is its own folder, holding its page and its images. Folders are what keep thirty people out of each other's way: when each student stays in their own, no two ever edit the same file.
- **What students leave alone.** Everything outside their own folders: the homepage, the menus, `_config.yml`, the sample entries, and each other's work.

---

## Set up the site

1. **Make the site** from the Essay Collection, Object Collection, or Museum Exhibit starter. [Choose a Starter Site](../getting-started/templates) compares them, and [Create Your Site](../getting-started/) takes about fifteen minutes. Pick a repository name you can keep: every student's copy inherits it.
2. **Make one entry for students to copy.** Turn a sample folder into a starter, with placeholder text that says what belongs in its place and notes that say what to change. In the block at the top of the file, a line that begins with `#` is a note the site ignores. Leave a finished example beside it, so students can see where the starter leads.
3. **Fix the lists.** If students choose a category or tags, settle the choices now and print them on your class page exactly as they should be typed. A list that changes in week three means reopening every entry.
4. **Decide how unfinished work stays hidden.** With the route described next, that is built in: nothing appears on the class site until you approve it. To hold back a page that is already there, add the line `published: false` to the block at the top of its file, and the site is built without it.

---

## How students work

Nearly every class site built on Xanthan so far has taken the same route. It has three parts.

1. Each student **forks** the class site, which means making a complete copy of it under their own GitHub account.
2. They work in that copy. It has its own web address, so they can see their page as readers will, as often as they like.
3. When the work is ready, they send it back as a **pull request**: a request that the class site take in their changes. You read it, and if it is right, you merge it.

The reasons are practical. A student cannot break the class site or anyone else's work, because nothing they do touches either. And you see every change before it is published.

They do all of it in GitHub's editor, which opens in the browser with nothing to install. GitHub's own pages can change a file but cannot copy a folder, and copying a folder is the first thing a student does. The student page starts them in the editor, and it is kinder to keep them there.

The alternative is to add students as collaborators on the class repository itself (**Settings**, then **Collaborators**, then **Add people**), so that everyone edits the one site. That is fewer steps, and it suits a small group you trust to stay inside their own folders. But every commit is published at once, and there is no review.

---

## Write your class page

The starter comes with an `instructions.md` page, already in the menu. Replace what is there with the part only you can write:

- What to make, and how long it should be
- The address of the class repository on GitHub, which is not the address of the website
- The folder to copy, and how to name the new one
- The fields to fill in at the top of the file, and any values that must be typed a fixed way
- Image rules: where the files go, and what a caption and credit must say
- When it is due, and where to hand in the address of the finished page
- Who to ask for help

Keep the assignment itself, the research and the grading, in your syllabus. For the GitHub steps, link to the student page instead of rewriting it. It is already part of your site, at `/docs/teaching/students`, and instructions written twice drift apart.

---

## Plan the weeks

Allow about four weeks from the first fork to the due date. With less, students never get fluent. With much more, they set the work aside and need teaching again. The middle of the semester suits it better than the end, when an unfamiliar tool meets everything else that is due.

Set a small, graded first edit for the end of week one: a fork, a working preview, a renamed folder, a title, and one image. It brings account and access problems to the surface while there is time to fix them. It also stops students from drafting the whole thing in a word processor and meeting the site for the first time the night before.

If students present work in progress, expect to merge twice: once before the presentations and once after the deadline.

---

## Try it as a student first

Before the first class, go through the whole route yourself, from a second GitHub account or a colleague's. Fork the site, turn on the preview, copy the starter, commit, open a pull request, and merge it. The account that owns the site does not see what a student sees. Wherever you hesitate, someone in the class will stop, and that is a line to add to your class page.

---

## Review and merge

Pull requests arrive on the class repository's **Pull requests** tab. Each shows exactly what one student wants to add. Check two things before you merge it.

- **Where it is going.** The pull request should target the `main` branch of the class repository.
- **What it changes.** Open **Files changed**. Every file should be inside that student's own folder.

On two class sites, half the pull requests touched more than one folder, and a quarter changed files outside the essays folder altogether. Pull requests that stay inside their own folders cannot collide with each other. One that strays can overwrite your menus or another student's page.

When something needs fixing, say so in a comment on the pull request and leave it open. The student commits again in their copy, and the same pull request updates. A second pull request only gives you two to reconcile.

---

## After the semester

- **Take the instructions page out of the menu.** [Navigation](../reference/navigation) shows how. The page itself can stay.
- **Tidy the entries.** Remove the starter and the samples, or hide them with `published: false` if another class will need them. Then even out titles, categories, and captions.
- **Run the image job, if your site has it.** Look under **Actions** for **Optimize Images**. [Making your images smaller](../reference/images#making-your-images-smaller) walks through it. Set **Folder** to where the pictures are, such as `essays` or `objects`.
- **Leave the forks alone.** Each one belongs to the student who made it. They can keep it as a record of the work or delete it, and neither affects the class site.

---

## Next step

**[Add Your Work to a Class Site](students)** --- the page to send your students to.

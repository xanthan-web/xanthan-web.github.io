---
layout: base
title: Template Sync
date: 2025-12-23
---

# Template Sync

For people maintaining Xanthan. This is how a change made here reaches the five starters: portfolio, scrollstory, class-project, object-collection and museum-exhibit. It does not reach sites that people have already made from a starter; those are copies, and stay as they are.

## What syncs

`scripts/sync-core-files.sh` is the only definition of what is copied, and its comments give the reason for each line. Read it there and not from a list kept here, because a list kept here goes out of date. In outline:

- **Copied:** the includes, layouts, styles, scripts and documentation; the sample stories; the pictures and data those need; `tags.md`; the image and import tools; and the files that build a site.
- **Left alone:** each starter's own `_config.yml`, menu, pages, `README.md` and `instructions.md`. To change one of those, open a pull request in that starter's repository.
- **Different for some starters:** `docs/teaching/` does not go to portfolio or scrollstory, which have one author. The scrollstory starter's front page is a copy of Forest.

## When it runs

`.github/workflows/sync-templates.yml` runs when a push to `main` touches one of the paths listed at the top of that file. It has one job for each starter, and each job runs the script and pushes the result as a commit.

You can also start it by hand, from **Actions**, then **Sync Core Files to Templates**, then **Run workflow**. Set `dry_run` to `true` to see the changes without pushing them, or name one starter to sync only that.

To see what a sync would do before you push, run the script against a local copy of a starter:

```bash
scripts/sync-core-files.sh . ../class-project-template class-project
```

Let one sync finish before you merge something else that starts another. Two at once can collide, and the second push is refused.

## The token

The workflow pushes with a personal access token, kept as a repository secret named `SYNC_TOKEN`. It needs the `repo` and `workflow` scopes and write access to all five starters. It expires. When it does, every job fails at checkout with `Bad credentials`.

## After a sync

A green sync means the files were pushed. Whether each starter's site then builds is a separate matter:

```bash
gh run list --repo xanthan-web/portfolio-template --limit 3
```

If a build fails, look for a page in the starter that uses a component by an old name. Renaming anything here means fixing every starter in the same session.

## Adding a starter

1. Create the repository, with its own `_config.yml`, `_data/nav-top.yml`, `index.md`, `README.md` and `instructions.md`. Leave `url` and `baseurl` out of the config; GitHub supplies both.
2. Copy an existing job in `sync-templates.yml` and change the names.
3. Decide in the script whether it is for one author or a class.
4. Add it to the starter chooser, Create Your Site, and the root README.

The section on templates and syncing in `AGENTS.md` records what has gone wrong before, and why the script does some things the long way round.

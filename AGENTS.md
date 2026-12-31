# Xanthan Development Notes

Internal development reference for AI assistants and contributors working on the Xanthan framework. This is the canonical source of project guidance; tool-specific files should point here rather than duplicating these instructions.

---

## What Xanthan is

Xanthan is a Jekyll framework for building academic websites, with its own CSS and no outside CSS framework. It's designed for people who have intellectual and editorial ambitions for their web presence but no interest in becoming web developers. The primary audience is academics, students, and digital humanities practitioners.

The framework has five templates (Portfolio, Essay Collection, Object Collection, Museum Exhibit, ScrollStory) and a modular design system built on CSS custom properties, Liquid includes with documented parameters, and YAML configuration.

A core architectural claim: Xanthan is designed to be legible not just to humans but to AI assistants. Named variables, modular components, clear file organization, and YAML config mean that AI can make targeted, predictable changes. This is a genuine technical feature, not marketing.

---

## Templates vs. the base repo

Users never interact with the xanthan base repo directly. They use one of five
templates. The repository names and the names readers see are not the same, and
the chooser pages use the reader-facing ones:
- **portfolio** — "Portfolio", for personal/professional sites and academic portfolios
- **class-project** — "Essay Collection", for course websites and collaborative class projects
- **object-collection** — "Object Collection", for collections built around things rather than prose
- **museum-exhibit** — "Museum Exhibit", for exhibition rooms that lead visitors through selected objects
- **scrollstory** — "ScrollStory", for scroll-driven narrative pages

The xanthan base repo is the source of truth. GitHub Actions sync core files to the templates on every push to main.

**What syncs is defined once, in `scripts/sync-core-files.sh`.** The workflow calls that script per template; do not add rsync lines to the workflow itself. The script is runnable locally, which is the way to check what a sync would do before pushing:

```bash
scripts/sync-core-files.sh . ../class-project-template class-project
```

Template-specific files (`_config.yml`, `_data/nav-top.yml`, `_data/nav-sections.yml`, and everything at the repo root) are NOT synced.

**Not every starter gets every docs page.** `portfolio` and `scrollstory` are sites with one author, so the sync leaves `docs/teaching/` out of them: those pages are addressed to an instructor and to students, and the owner of a portfolio is neither. Every other starter receives the whole of `docs/`. The rule is one `case` near the top of the script.

**Implication for development:** When you make a change to xanthan, ask whether it should affect all templates or just the xanthan demo site. Changes to synced directories affect everyone.

---

## Dependencies and local preview

**The `Gemfile` is the only definition of what a Xanthan site needs to build.** It is read by a local `bundle exec jekyll serve`, by `docker-compose.yaml` (for people without Ruby), and by core's deploy workflow, and it is synced to every template. GitHub's own branch builder, which publishes the templates and every site made from them, ignores it and uses its own fixed gem set. The Gemfile therefore pins the same versions GitHub uses (Jekyll, kramdown, the GFM parser) and lists the five small plugins GitHub switches on for every site, so all four ways of building give the same pages.

That was measured, not assumed: on 2026-12-23, core and four templates were each built with the old `github-pages` gem and with this Gemfile, and the output differed only by the unused Primer stylesheet GitHub adds and by blank lines in two generated files. A from-scratch install and build was also run in clean `ruby:3.3`, `ruby:3.4` and `ruby:4.0` containers.

Rules that keep it that way:

- **Do not bring back the `github-pages` gem.** It installs about a hundred gems to deliver the dozen that matter, including several that compile against system libraries. One of those (`openssl`) is what stopped local previews in November 2026.
- **Do not commit a `Gemfile.lock`.** It is gitignored, and the sync deletes it from templates. A committed lock goes stale against the gems on each computer, which stops `bundle exec` from starting, and it draws Dependabot alerts on core and on any site made from a template that has them switched on. Everything that affects the output is already pinned in the Gemfile.
- **Do not use a Jekyll feature the Gemfile does not provide,** even though GitHub would accept it: `site.github` (jekyll-github-metadata), `{% raw %}{% seo %}{% endraw %}`, `{% raw %}{% feed_meta %}{% endraw %}`, jekyll-sitemap, `redirect_from`, emoji shortcodes. It would work when published and fail in every local preview.
- **Add a gem only when a page cannot render without it,** and prefer one with no native extension. Each line is something that can fail to install on a beginner's computer.
- **When GitHub Pages changes its versions** (see pages.github.com/versions), change the pins to match, then repeat the comparison build.
- **The docs teach one route, Docker.** Working Locally and the README walk readers through `docker compose up` and nothing else, with a short note that `bundle exec jekyll serve` does the same for anyone who already has Ruby. Keep it to a note. Installing Ruby is where newcomers get stuck, and two sets of instructions are two things to keep correct. The Ruby route still has to work: the maintainer previews with it every day, and core's deploy builds with it.
- **After any change to the Gemfile, check all three routes in the same session:** `bundle install && bundle exec jekyll build` on the host, `docker compose up`, and a clean container:
  ```bash
  docker run --rm -v "$PWD":/site:ro -w /site -e BUNDLE_GEMFILE=/tmp/Gemfile ruby:3.3 \
    sh -c 'cp Gemfile /tmp/Gemfile && bundle install --quiet && bundle exec jekyll build -d /tmp/out'
  ```

One difference from GitHub remains on purpose: GitHub turns any Markdown file without front matter into a page (`README.md`, a notes file under `assets/`). The Gemfile reproduces that locally, so templates that loop over `site.pages` must expect pages they did not write. `assets/search-index.json` was invalid JSON on every published site for that reason until its comma handling was fixed.

---

## Git and pull request workflow

Keep `main` as the clean, current source of truth. Each focused change should happen on a fresh branch created from updated `main`, then be merged through its own pull request.

### Before starting implementation work

1. Check the worktree:
   ```bash
   git status --short --branch
   ```
2. Return to `main`:
   ```bash
   git switch main
   ```
3. Fetch and fast-forward local `main`:
   ```bash
   git fetch origin
   git merge --ff-only origin/main
   ```
4. Create a new branch with the `codex/` prefix and a descriptive name:
   ```bash
   git switch -c codex/descriptive-change-name
   ```

Do not start new work from an old feature branch, even if it is clean. A merged pull request is finished; later commits to that branch will not reopen the PR.

### While a PR is open

- Keep related commits on the PR branch.
- If the user asks for follow-up work that belongs with the same review, commit it to the same branch and push.
- If the PR has already merged, stop using that branch. Sync `main`, create a new branch, and open a new PR.

### After the user merges a PR

1. Fetch and update local `main`:
   ```bash
   git switch main
   git fetch origin
   git merge --ff-only origin/main
   ```
2. Confirm the old branch is merged:
   ```bash
   git branch --merged main
   ```
3. Delete the merged local branch:
   ```bash
   git branch -d codex/descriptive-change-name
   ```
4. Delete the merged remote branch:
   ```bash
   git push origin --delete codex/descriptive-change-name
   ```
5. Confirm there are no unexpected open PRs or dirty files:
   ```bash
   gh pr list --state open
   git status --short --branch
   ```

### Why this matters

A pull request compares one branch to `main`. Once the PR is merged, GitHub considers that PR complete. If we keep committing to the old branch afterward, those commits can sit outside `main` with no open PR, which makes it look like the work disappeared. The reliable rhythm is: merge, return to `main`, update `main`, delete the temporary branch, then start the next change from a fresh branch.

---

## Voice and tone

**Write like a knowledgeable colleague walking someone through unfamiliar territory.** Respectful of the reader's intelligence, occasionally wry, grounded in *why this matters* rather than cheerleading. The audience has an instinct against corporate polish and startup-onboarding energy.

**The register is warm and inviting, with dry humor.** The reader is an academic who is smart but insecure about technology. A page should welcome a newcomer and still read as intelligent to a digital humanities person who is deciding whether to try Xanthan. Humor is sparing, one or two lines a page, and never perky. The FAQ's "Where did Xanthan come from?" is the model.

### Do

- Lead with *why*, not *what* or *how*. Open pages with the intellectual or human case, then let practical details follow.
- Trust the reader. They're smart people working outside their technical comfort zone. Acknowledge that without condescending.
- Be direct. Short sentences. Say what you mean.
- Use concrete examples. Show what a prompt looks like, what the AI will do, what the result looks like.
- Frame the user as the editor, the decision-maker. AI and the framework are tools; the vision is theirs.
- Use analogies from scholarly and creative work (author/typesetter, director/camera operator) rather than tech industry metaphors.

### Don't

- Don't use SaaS onboarding energy ("You've got this!", "Let's get started!", "Congratulations!"). Warmth through substance, not enthusiasm.
- Don't use FAQ-style headings ("Why not Squarespace?"). Make arguments positively.
- Don't write meta-descriptions ("This page explains..."). Just make the argument.
- Don't use service language ("We have everything you need"). Frame as collaboration and capability.
- Don't front-load technical vocabulary. Use plain language first, then introduce terms naturally as the reader encounters the materials. Technical terms are learned through use, not through definitions.
- Don't assume CSS/HTML/Git knowledge unless the page is explicitly a reference page. Even then, explain *why* before *how*.
- Don't sound machine-written. Before showing a draft, check it for these patterns and rewrite any you find:
  - reversals that knock down a claim nobody made ("not just a tool, it's a learning environment"; "The point is not X. The point is Y.")
  - mirrored slogans ("StoryMaps trades control for convenience. Xanthan trades convenience for control.")
  - strings of abstract nouns ("openness, collaboration, flexibility, and sustainability") where one concrete fact would do
  - bold-label bullet lists standing in for an argument that a paragraph would make better
  - a short quotable line closing every paragraph
  - exclamation marks and stock reassurance ("Don't worry", "Don't stress", "That's it!")
- Don't reassure by cheering. Reassure by saying what is true: what a step can and cannot break, how long it takes, and what to ignore on a screen that was built for programmers.

### The trust gradient

Many users are completely new to AI-assisted technical work. They need to see it work on something small (change a color, swap a font) before they'll trust it with something ambitious (build a ScrollStory, generate a CV page from a Word file). Documentation should honor this gradient:

1. **On-ramp**: Simple, concrete, immediately rewarding, and possible with nothing installed (Your First AI Edit)
2. **Building confidence**: More substantial tasks organized by intent (Building with AI)
3. **Reference**: Look things up when you know what you need (Component Library, Pages & Front Matter)

The key insight: asking the AI to explain things builds vocabulary, and vocabulary builds precision and control. This feedback loop---use plain language, learn a term, use the term next time---is the real pedagogy of the framework.

---

## Documentation structure

Docs are organized by **user intent**, not by technology. `docs/index.md` and `_data/nav-top.yml` hold the current list of pages; this section says what each group is for and who reads it.

| Group | The reader is thinking | Who that is |
|---|---|---|
| Getting Started | "I just want to get going" | Someone with no site yet, in a browser, with nothing installed |
| Class Projects | "A whole class is adding work to one site" | One page for the instructor, one for students |
| ScrollStories | "I want to build a scroll narrative" | A site owner with a story in mind |
| Reference | "I need to look something up" | A site owner who knows what they want to change |
| Using AI | "I want to use AI to help" | A site owner, from first try to confident |
| FAQs | "Is this for me?" | Someone still deciding |

The root `README.md` is also for someone still deciding. Anything about maintaining this repository belongs in `CONTRIBUTING.md`, here, or in `.github/TEMPLATE_SYNC.md`. A starter's README and `instructions.md` are for the person who has just made a copy of it, except in the class starters, where `instructions.md` is for students.

### Three answers every page gives the same way

- **Which editor.** GitHub's own page and the pencil for a change to one file; GitHub's editor (the `.` key) for anything with folders or several files; the editor from the start on a class site. VS Code on one's own computer is the optional step after that. Make Your First Edit explains the choice, and other pages link to it.
- **Where colors and fonts go.** In a theme file of the owner's own, never in `base.css`, and never in a theme that ships with Xanthan. Colors & Fonts explains how to make one.
- **How a class works.** Each student forks the site and sends a pull request. Adding students as collaborators is the option for a small, trusted group.

Two smaller ones: creating a site takes "about fifteen minutes", and `baseurl` is never something a reader is asked to set.

### Getting Started
- Choose a Starter Site → Create Your Site → Make Your First Edit → Add an Image → Customizing Your Site
- Each page is self-contained and short. No conceptual detours.

### Reference (look things up)
- Colors & Fonts (making a theme file and changing a few variables) and Themes (whole looks) are separate on purpose: different cognitive tasks.
- Component Library is a single long page with scrollspy-toc, everyday components first and the ones only Xanthan's own site uses last. Reference pages should be long and Ctrl-F friendly.
- The technique pages in `docs/scrollstories/` show an effect first and its code second. Their sample text describes what the reader is seeing. No lorem ipsum.

### Using AI
- Overview (architectural argument + editorial model + setup)
- Your First AI Edit (on-ramp: one page in a browser chat, then a color, a font and an explanation with an assistant that edits files)
- Building with AI (ambitious examples organized by intent, with scrollspy-toc)

### Class Projects (one site, many contributors)
- Run a Class Project (the instructor: decisions, setup, the fork and pull request route, review)
- Add Your Work to a Class Site (students: get your own copy, make your page, hand it in)
- These hold the GitHub steps every class shares, once. A class's own `instructions.md` says only what differs: the assignment, the folder to copy, the fields, the due date. Do not restate the steps there.
- They live in `docs/teaching/`, which two starters do not receive. **No page outside that folder may link into it**, apart from `docs/index.md`, which lists the pages only where they exist. The sync refuses to run for those starters if another page does.

### Visual Storytelling (the kinds of story)
- The formats are ScrollStory (an argument with several sources) and ImageStory (one picture, looked at closely). SlideStory joins the menu and the overview when it is ready for the public.
- A map is something a story uses, not a format, so it has a guide (`docs/scrollstories/maps.md`) among the ScrollStory techniques and no menu entry. The overview shows it under ScrollStory, so that someone who arrives with a route or a set of places still finds it.
- The names are for readers. In the code an ImageStory is still `scrollybox/pan-zoom.html`, its list of stops is still `tour`, and its guide keeps its old address. Do not rename them: published sites use them.

### The sample essays (2 tiers, not 3)

`scrollstories/` ships **Seedling** — plain typography, images, footnotes, pull
quotes — and **Forest**, which uses every scrollybox and background component
there is. `trail/` sits alongside them as the story-map demo rather than as a
step in the sequence. `milton-snow/` is a museum exhibit made into a
scrollstory. It is on the Xanthan site only and never goes to the starters, so
a synced page may link to it only after checking that it exists, as
`docs/index.md` does.

There used to be a middle essay, Sapling, and it was cut. A ladder of three
asks the reader to decide where on it they belong before they know what any of
the rungs do, and the middle rung had no argument of its own: everything it
demonstrated was either already in Seedling or shown better in Forest. Two
tiers say the useful thing plainly — start plain, or see the whole toolkit.
**Do not reintroduce an intermediate essay.** A new component belongs in
Forest, or in a technique page under `docs/scrollstories/`.

---

## Architecture decisions

### CSS design system

Where things live. A stylesheet is named for what it styles; if you cannot
guess the file, the answer is in the header block at the top of each one.

| File | Styles |
|------|--------|
| `base.css` | tokens, reset, `.container` grid, section bands, accessibility |
| `typography.css` | prose, headings, tables, code, footnotes, alerts |
| `buttons.css` | buttons and the feature row |
| `feature-grid.css` | short titled points side by side |
| `jumbotron.css` | full-bleed image band with text over it |
| `images.css` | figures, image-plus-text, image grid, carousel |
| `media.css` | the media player: sound, video, YouTube and Vimeo frames, the PDF button |
| `footer.css` | site footer |
| `cards.css` | image-and-text cards, vertical and horizontal |
| `gallery.css` | image-first tiles, caption over the picture |
| `collection.css` | the record layout's picture and facts, previous and next links, and the collection table |
| `people.css` | the list of people behind a site (`layout/people.html`) |
| `expandable.css` | panels the reader opens (`layout/expandable.html`) |
| `toc.css` | table-of-contents rows |
| `tags.css` | tag pills and the tag filter UI |
| `home.css` | landing page bands: hero, profile intro, split intro, feature block, picks, link index |
| `nav.css` | top nav and breadcrumbs |
| `nav-left.css`, `nav-profile.css` | the two sidebar navigations |
| `page-header.css` | the front-matter header studio |
| `backgrounds.css`, `scrollstory.css` | scrollybox backgrounds and scrollstory type |
| `slides.css` | picture stories read a slide at a time (`scrollstory/slides.html`) |
| `pan-zoom.css`, `area-finder.css` | ImageStories (`scrollybox/pan-zoom.html`), and the page that plans them |
| `visual-storytelling.css` | the moving previews on the Visual Storytelling overview |
| `story-map.css` | historic map overlays, pinned or as a figure (`maps/`) |
| `map.css` | the collection map and its popups (`nav/map.html`) |
| `search.css`, `docs.css`, `workshop.css` | conditionally loaded, page-type scoped |

- All visual design controlled by CSS custom properties in `assets/css/base.css`
- Variables use semantic names: `--accent-primary`, `--spacing-md`, `--text-body`, `--bg-card`
- Themes are separate CSS files that override base variables
- Typography scale uses `clamp()` for responsive sizing
- Every stylesheet carries a header block saying what it styles, when it loads,
  what consumes it, and what belongs elsewhere. Read it before editing; the
  filename alone does not always tell you (see Coding standards → CSS)

### Components
- All reusable components live in `_includes/` with subdirectories (images/, nav/, scrollstory/, maps/)
- Each include has documented parameters
- Components are used with Liquid include tags in Markdown pages

There are two different maps and they are not interchangeable:

| | `nav/map.html` | `maps/` |
|---|---|---|
| Draws | pages that have `geo:` front matter, optionally one folder of them | a GeoJSON file you supply |
| Base | OpenStreetMap | a scanned historic map on given corner coordinates |
| For | "where are the things on this site" | "here is a place, as somebody once drew it" |
| Styles | `map.css` | `story-map.css` |

A request to put a historic or hand-drawn map behind some routes wants `maps/`.
A request to map the site's own content wants `nav/map.html`.

### Collections from a spreadsheet

`scripts/import-collection.rb` reads a Google Sheet or a CSV and writes one
page per row into `objects/<id>/index.md`. `.github/workflows/import-collection.yml`
runs it from the Actions tab; `_layouts/record.html` displays the pages;
`nav/collection-table.html` lists them; `media/player.html` plays whatever a
page's `media` field names. The guide is
`docs/reference/collection-from-a-spreadsheet.md`.

- **The page is split in two, and the split is the whole contract.** Front
  matter between the `# From the collection sheet` and `# Yours` comment lines
  is the sheet's, regenerated on every import. Everything after `# Yours`,
  and the body, is the person's, and the script copies it back byte for byte.
  Never write a default, a fix or a tidy-up into the person's half.
- **It never deletes writing.** A page whose row has gone is reported. With
  `--prune` it is removed only if its body is empty. Keep it that way: the
  promise that an import cannot lose anyone's prose is why people will run it.
- **Preview is the default in the workflow**, as with Optimize Images, and a
  preview must not write a single file.
- **Standard library only, and nothing newer than Ruby 2.6**, which is what
  macOS ships. No gems, no `filter_map`, no pattern matching.
- **Messages are for someone who has never seen a stack trace.** Each names
  the row, says what was wrong in the sheet's terms, and says what was done
  about it. A new check needs a message in the same shape.
- **The column table in the guide is the spec.** A heading added to `ALIASES`
  needs a row there, and the starter's `instructions.md` lists the front
  matter fields.
- **The sheet makes the pages; the site keeps them.** The import is the only
  thing that ever reads the sheet. Whatever a row points to (a picture, a sound
  file, a video file, a PDF) is downloaded into the object's folder, so the
  site builds from its own files and would not notice the sheet being deleted.
  A YouTube or Vimeo link is the one deliberate exception. Do not add anything
  that reads the sheet at build time or in the reader's browser, and say this
  plainly wherever the import is described.
- **File names are compared letter by letter** (`exact_file?`). A Mac says
  `bowl.jpg` exists when the file is `Bowl.JPG`; GitHub Pages does not.
- **`link` is not written to front matter.** The cards and the gallery read a
  page's `link` as "send the reader here instead", so the sheet's Link column
  is stored as `record-url`.
- `scripts/test-import-collection.rb` runs the import against awkward sheets
  in temporary folders. Run it with both `ruby` and `/usr/bin/ruby` after any
  change to the script. It is core's own and does not sync.
- `collection.csv` sits at the root of a site, so the sync never touches it,
  and the Object Collection starter's copy is that starter's own content.

### Navigation
- Top nav configured in `_data/nav-top.yml` (YAML list of titles, URLs, dividers)
- Supports dropdowns, dividers, and direct links
- Left-nav and profile-nav are alternative layouts (nav-left, nav-profile) with their own data files
- A profile has three presentations, all reading `_data/nav-profile.yml`:
  - The rail: `profile_sidebar: true` in `_config.yml` makes `base.html` and `default.html` add `layout/profile-rail.html`, fixed at the left of every page at 992px and up and hidden below. It is a layout-level include, never placed by a page. Its width is `--profile-rail-width`; its styles are the PROFILE RAIL section of `nav-profile.css`. `scrollstory`, `map`, `xanthan` and the two `nav-*` layouts do not get it
  - `layout/profile-intro.html`: the full-width opening block of a homepage. With the rail on it is hidden at 992px and up, so it is the rail's stand-in on small screens. When a page's `h1` is the intro's name, the layout passes `heading=true` to the rail so the page keeps exactly one visible `h1` at every width
  - `layout: nav-profile`: the older per-page sidebar layout, kept with its demo. It has no page header and does not show `role`
- `footer_text` in `_config.yml` (Markdown) replaces the footer's Xanthan credit with the site's own line, followed by a small "Made with Xanthan". Without it the footer is unchanged
- Nav demos live as unlisted pages in `docs/navigation/`

### SlideStory (in testing)

`slidestory/` is a page that builds a picture story: add pictures, zoom in on them, write a few words for each, preview, and download a folder holding `index.md` and its images. The page it writes uses `scrollstory/slides.html` and nothing else, so no finished story depends on the builder. It is off the menus, the search index and the sitemap, and it sits at the root with its own script and stylesheet so that the sync does not carry it to the starters. When it is ready to ship, move it under `docs/` and `assets/`.

- The preview fetches `slidestory/template/`, a real page, and swaps in the words and pictures. It never writes the component's markup itself. If `scrollstory/slides.html` changes its class names, check the preview and the "Go back to a story" reader in `slidestory.js`
- It may read and write one page. It keeps drafts in the reader's own browser, and it does not sign in, publish, or edit menus and settings. That line is what keeps it a helper and not an admin tool

### Workshop mode

Workshop mode is a live-presentation feature that highlights bullet points one at a time using keyboard shortcuts. Not documented in public-facing docs — it's an internal feature for instructors and grad students doing presentations. Styles live in `assets/css/workshop.css`; the JS is inline in `_includes/html/html-js.html`.

**It is currently unreachable, and this description used to say otherwise.** There is no `assets/js/workshop.js`, and no workshop checkbox in `nav-top.html` — the CSS for that toggle was dead and has been removed. The script is gated on `page.url contains '/guides/'` or `page.workshop_mode`; there is no `guides/` directory any more (docs moved to `/docs/`) and no page sets the flag, so nothing activates it. Setting `workshop_mode: true` in a page's front matter still works. Decide whether to restore a toggle, repoint the gate at `/docs/`, or retire the feature.

### Templates and syncing
- Five template repos (portfolio, scrollstory, class-project, object-collection, museum-exhibit) are synced from xanthan via `.github/workflows/sync-templates.yml`, which calls `scripts/sync-core-files.sh`
- The script is the spec. It copies `_includes/`, `_layouts/`, `assets/css/`, `assets/js/`, `assets/search-index.json`, `scrollstories/`, `docs/` (including its root index.md), Gemfile, docker-compose.yaml, .gitignore and CHANGELOG. It also copies `scripts/import-collection.rb` and, with the workflow file switched on, `.github/workflows/import-collection.yml`, to every starter: the guide to them is in `docs/`, which every starter receives. It deletes `Gemfile.lock` and the old `Dockerfile` from each template
- It also copies the assets the shipped docs depend on: `assets/images/backgrounds/`, `assets/images/site/`, and the sample headshot. **A doc page that gains a data or image dependency needs a line here, or every template breaks on the next sync** — that has happened once already
- `docs/getting-started/gallery.md` and `_data/gallery.yml` are deleted from the destination rather than copied. The gallery is core's argument for choosing Xanthan, aimed at someone still deciding, and it cost 11MB of screenshots in every template. The handful of gallery images that *other* shipped docs use are copied by reading the references back out of the synced `docs/`, so the list cannot rot
- Does NOT sync: `_config.yml`, `nav-top.yml`, `nav-sections.yml`, or any root content page (template-specific)
- Two root pages are the exception. `tags.md` goes to every template, because it is a tool the shipped Tags guide describes and links to; it names no folders, so it gathers whatever tagged pages the template has. And the scrollstory template's `index.md` is a copy of `scrollstories/forest/index.md`, rewritten on every sync, so a fix to Forest reaches that front page without anyone touching the template
- `_data/xanthan.yml`, the version number, goes to every template. `whats-new.md` and `_data/releases.yml`, the account of each version, stay on core
- `_data/nav-profile.yml` syncs everywhere except portfolio, where the file is the user's own profile rather than core's sample
- `docs/teaching/` is deleted from portfolio and scrollstory after the docs sync, because those starters have one author and the pages are for a class. Before it writes anything, the script greps the docs and the sample stories for links into that folder and exits with the page's name if it finds one, so a failed check leaves the starter untouched
- `scrollstories/milton-snow/` is excluded *and* deleted from the destination. Excluding alone is not enough: rsync protects excluded paths from `--delete`, so an old copy would sit there forever
- All five jobs are live. The object-collection job was held back while that repository was empty; it has been syncing since the repository was filled, and the sync bot's commits are in its history

**A file that sits outside the synced directories needs its own line.**
`assets/search-index.json` is the case that proves it: the search index is a
Liquid template rendered per site, but it lives at the root of `assets/`
rather than inside `assets/js/`, so no template ever received it and every
template with `search: true` fetched a 404. When you add a file core owns,
ask which rsync line would carry it — and if the answer is none, write one.

**A path the sync stops writing has to be deleted, not just skipped.** rsync's `--delete` only tidies directories it is actually syncing, and it *protects* excluded paths from deletion — so when a file moves or a directory is retired, the old copy sits in every template forever. This has bitten twice: `scrollstories/milton-snow/` was frozen in two templates from before it was excluded, and `your-story/` survived the scrollstory demo moving to the repository root, still calling an include core no longer shipped, which broke that template's site. Both are now removed explicitly in the script. Do the same for the next one.

### What the sync does not carry

The sync owns framework files. A template's own content it never touches, which means **those files change only when someone pushes them to that template's repository.** Pushing core does not move them, and re-running the sync never will.

Files that live only in the template repo:

`_config.yml` · `_data/nav-top.yml` · `_data/nav-sections.yml` · `index.md` · `about.md` · `instructions.md` · `README.md` · anything else at the repository root

Two consequences worth planning for.

**Renaming anything in core is a multi-repo change.** When the card includes moved from `_includes/nav/` to `_includes/cards/`, the sync duly replaced `_includes` and removed the old path — while `index.md` and `essays/index.md` in two templates went on calling it. Their builds failed the moment the sync finally ran, months later. Grep every template for the old name and push the fix to each repo in the same session, or you have armed a trap that springs for someone else.

**Restructuring a template is the same problem in reverse.** Moving the scrollstory demo to the repository root changed core, and the sync moved the essay — but that template's nav still linked to `/your-story` and its `instructions.md` named the folder nine times. Both had been fixed locally; neither had been pushed. Whenever a change to core alters what a template *looks like*, ask which of the files above now describe something that no longer exists.

### A green sync is not a deployed site

They are different jobs in different repositories. The sync workflow reports success once it has pushed; whether the template's site then builds is a separate Pages run in the template's own repo, and it can fail on the very content the sync just delivered. Check both:

```bash
gh run list --repo xanthan-web/<template> --limit 3
```

The templates are also published by a different builder from core. Core deploys through its own Actions workflow, which reads the Gemfile; the templates use GitHub's branch builder, which runs Jekyll in safe mode with its own fixed gem set. The Gemfile pins the same versions (see Dependencies and local preview), so the two produce the same pages from the same files. What still differs is the files: each template has its own root pages, config and navigation. **A clean local build of core is not evidence that a template will deploy** — verify against the live site, not the repository contents.

Two more traps worth ruling out before blaming the code:

- **A PAT cannot push workflow files without the `workflow` scope.** GitHub
  rejects the entire push, not just that file, so a sync that starts carrying
  anything under `.github/workflows/` fails on all five templates at once. That
  is why `optimize-images.yml` sits behind `SYNC_WORKFLOW_FILE`: off by default
  in the script, switched on in `sync-templates.yml` once the token had the scope.
  If every template job starts failing at the push, check that scope first.
- **The `SYNC_TOKEN` secret expires.** When it does, every job fails at *checkout* with `Bad credentials`, long before the sync script runs. That went unnoticed for five months once, which is why several templates had drifted so far. If the failure is at checkout, it is the token.
- **`site.url` and `site.baseurl` come from GitHub Pages.** Neither needs setting in a template's `_config.yml`, and a hardcoded `url` is worse than none: the portfolio starter shipped one pointing at the Xanthan site, so every copy of it advertised Xanthan's address as its own canonical.

---

## Writing new documentation

When adding or revising documentation:

1. **Check the tone.** Read the section above. If a draft sounds like a SaaS onboarding flow or a technical manual, revise.
2. **Lead with the user's goal.** "You want to change how your site looks" not "CSS custom properties allow you to..."
3. **Use plain-language prompts in examples.** Don't write `"In assets/css/base.css, change the --accent-primary variable"`. Write `"Change my main highlight color to a deep teal"`. When the request changes how a site looks, have the prompt ask for the change to go in the owner's own theme file. Explain the technical details *after* showing what happened.
4. **Include the "why this works" payoff.** After showing a task, briefly explain what the user just learned and why it matters for their next task.
5. **Keep reference pages long and scannable.** Use scrollspy-toc for pages with many sections. Reference users want Ctrl-F, not click-through.
6. **Don't add features to documentation pages.** Card layouts for hero content feel dated. Prefer large sections with images. Single-color dividers, not multi-color borders.

---

## Writing new features

When adding new includes, components, or framework features:

1. **Use semantic CSS variable names.** Follow the existing patterns in `base.css`.
2. **Document parameters.** Every include should have a clear parameter list. Add it to the Component Library page.
3. **Make it work with AI.** Named parameters, clear defaults, predictable behavior. If an AI assistant can't figure out how to use the component from its code and comments, it's not documented well enough.
4. **Test across templates.** Changes to `_includes/`, `_layouts/`, and `assets/` propagate to all templates via sync. Make sure they don't break template-specific configurations.
5. **Respect the design system.** Use existing variables for colors, spacing, radii, and typography. Don't hardcode values.

---

## Common pitfalls

- **Editing xanthan vs. amaranth**: The Amaranth site at UNM is a separate project that *uses* Xanthan. Changes to the framework go in xanthan; changes to that specific site go in amaranth.
- **scrollspy-toc heading level**: the component tracks `h2` by default. On pages whose sections are `h3` (e.g. `faqs.md`, where each question is a question-sized heading), pass `headings="h3"` or the TOC comes up empty.
- **scrollspy-toc reserves its column via `:has()`**: from 992px up, `.container:has(.scrollspy-toc)` redefines the container's `grid-template-columns` to add a sidebar column and narrow the text column. 992px is the top navigation's own breakpoint (`nav.css`), so the menu and the sidebar change together; keep the two numbers the same. The nav must therefore be absent from the DOM — not merely hidden — when it has nothing to show, or the page keeps an empty column. The include's JS removes itself when no headings match. It is grid-based, not floated; don't reintroduce float/clear workarounds.
- **rsync exclude depth**: `--exclude='index.md'` matches at all depths. Use `--exclude='/index.md'` to match only the root.
- **Navbar centering**: Brand + nav are centered as a group via CSS (`justify-content: center` on container-fluid + `flex-grow: 0` on navbar-collapse), not via Bootstrap margin utilities.

---

## Coding standards

These rules govern all additions to the framework. They exist to keep the codebase consistent and AI-legible.

### CSS

**Token discipline.** This is why the variable layer has stayed healthy; keep it that way.

- **No hardcoded hex colors or raw rgba values** outside of `:root` palette definitions.
- **No raw palette variable names** (like `--sage`, `--golden-clay`, `--amber`) used in rules outside `:root`. Always use semantic variables (`--accent-primary`, `--interactive-hover`, `--text-body`).
- **No hardcoded spacing, radius, or shadow values.** Use `--spacing-*`, `--radius-*`, `--shadow-*`.
- New semantic variables go in `base.css` `:root`, named `--{category}-{purpose}` (e.g., `--bg-footer`, `--text-footer-link`).
- New named palette colors go in `base.css` `:root` palette block and must immediately be mapped to a semantic variable.
- Themes override semantic variables only, never raw palette names.

**Breakpoints.** Three widths. A media query cannot read a variable, so these
are a convention kept by hand:

- **992px: the page changes arrangement.** Below it (`max-width: 991px`) the
  top menu is a button, and the "On this page" sidebar, the side-by-side
  editors and the landing-page bands fold with it. Nothing should take its
  small-screen form while the full menu is still showing; that mismatch is
  what a reader notices.
- **768px: a component folds.** Cards, grids, and figures beside text.
- **600px: phones.** Padding and type sizes.

A new width needs a comment saying what breaks without it. `themes/museum.css`
keeps its own scale in rem; it is a separate layout.

**Class naming.** The framework uses one convention, and it is not full BEM:

```
.block                 the component            .home-hero, .toc-row, .card
.block-element         a part of it, hyphens    .home-hero-content, .card-body
.block--modifier       a variant, two hyphens   .home-hero--center, .card--wide
```

Elements get a single hyphen; only variants get the double hyphen. This is
"BEM-lite" — the marker is spent where it carries information (is this a
different thing, or the same thing styled differently?) and saved everywhere
else. Do not introduce `__`; 162 framework classes already follow the hyphen
form and eight stylesheets already use `--` for variants.

State classes are always compound, never bare: write `.tag-badge.active`, not a
standalone `.active` that could mean anything. A bare state class in a
stylesheet gives a reader no way to know what it modifies.

Third-party class names are never renamed to match — `splide__slide`,
`littlefoot__button` and `leaflet-popup` belong to their libraries.

**One file per component.** A stylesheet is named for the thing it styles, and
an AI asked to restyle that thing should be able to guess the filename. Do not
add a component's styles to `base.css` because it is already open — that is how
`base.css` once grew to 1,000 lines with six components inside it, and how
`cards.css` ended up holding four unrelated families.

- A new component gets a new stylesheet, loaded unconditionally in
  `html/html-head.html` alongside the others. Many small files cost nothing on
  HTTP/2 and are worth far more than a saved request.
- Load conditionally only when a stylesheet is genuinely page-type scoped
  (`docs.css`, `scrollstory.css`, `page-header.css`, `search.css`). If you do,
  the header must say so — a conditionally loaded file's selectors look
  site-wide and are not.
- Split on components, not on variants. Two things belong in separate files when
  they share no selectors and no base — a gallery tile and a ToC row have
  nothing in common but a folder listing. Two *shapes of one component* stay
  together: `.v-card` and `.h-card` are each smaller than the `.card` base they
  build on, and separating them would mean editing three files to change one
  hover state. The test is whether the split removes a dependency or creates
  one.
- Inside a file, use section banners to separate the shared base from its
  variants. Scrolling is a navigation problem, not a reason to make a new file.

**Every stylesheet opens with a header block** in this shape. It is the first
thing anyone — person or model — reads before editing, and it is the cheapest
place to prevent an edit landing in the wrong file:

```
/*****************************************************
NAME

What this file is for, in a sentence or two. If several distinct families
share the file, list them.

Loads:    every page | only when <condition>
Used by:  the includes and layouts that consume these classes
Needs:    the tokens or files this depends on
Not here: the adjacent thing someone would plausibly look for here, and the
          file it actually lives in
*****************************************************/
```

The `Not here:` line is the one that does the real work. Write it for the
mistake you can see someone making, not as a formality.

**Explain the non-obvious in place.** A rule that looks wrong until you know
why gets a comment saying why — see the `overflow` note on `.home-pick img` in
`home.css`, or the container-indent note on `.section-alt:has(> .container)` in
`base.css`. Comments that restate the property (`/* Typography */` above a
`font-family`) are noise; delete them when you touch that code.

### Includes / components
- **Parameter names are hyphenated**: `image-path`, `box-align`, `alt-text`. Never camelCase or underscore.
- **The same thing has the same name everywhere.** A picture is `image-path`, its description `alt-text`, the space over a text box `above-box-space` with a CSS length, and a closing include ends in `-end`. When a name changes, keep reading the old one, because sites made earlier use it, and say so in the comment block.
- **Every include has a `{% raw %}{% comment %}{% endraw %}` block** at the top listing all parameters with types, defaults, and a one-line description.
- **Every include is documented in the Component Library** before it ships.
- Components must fail visibly, not silently. If a required parameter is missing, emit a visible warning (e.g., a placeholder div with a descriptive message).
- **Run `ruby scripts/check-includes.rb` after changing an include or a page that uses one.** It also runs on every pull request. If it is wrong about something, fix the script rather than working around it.
- Test a captured path with `!= ''`. In Liquid an empty string counts as true, so `{% raw %}{% if img_url %}{% endraw %}` never reaches its warning.
- End every `alt` with `| escape` or `| escape_once`.
- Parameters should be thematically grouped in the comment block: image params together, layout params together.

### Page content

- **Pages should not contain raw HTML.** If a page needs structure the Markdown
  cannot express, that is a missing component, not a licence to open a `div`.
  A page full of `{::nomarkdown}` blocks cannot be edited by someone who only
  knows Markdown, which is most of the audience.
- **Wrapping structure comes as an open/close include pair**, named `x.html`
  and `x-end.html` (see `layout/section.html`). Document the pairing in the
  comment block — an unclosed wrapper swallows the rest of the page.
- **A component that breaks out of the text column renders its own heading**
  rather than expecting one above the include. A heading written in the page
  body sits on the text column and will not line up (see `nav/gallery-grid.html`).

### Layouts
- The default layout is `default.html`. Other layouts extend or parallel it: `scrollstory.html`, `nav-left.html`, `nav-profile.html`.
- `record.html` is the page for one object in a collection, in any look. `object.html`, `essay.html` and `exhibition.html` belong to the Museum look and need `theme_css: museum`, or a copy of that theme whose name contains `museum`.
- All layouts include `html/html-head.html`, `nav/nav-top.html`, and `layout/footer.html`.

### JavaScript
- Inline scripts in includes must be wrapped in an IIFE to avoid polluting global scope.
- Check for library existence before using it (`if (typeof L === 'undefined') return;`).
- Use `console.warn()` for user-facing errors, not silent failures.
- Touch events and mobile behavior must be tested.

### Accessibility

These are requirements, not aspirations. The project's argument is that a site
should be readable by the people who use, teach, and inherit it; readers using
a screen reader or a keyboard are part of that claim, not an edge case.

- **Every component that renders an image takes an alt parameter.** Falling
  back to a caption or title is acceptable; rendering no `alt` attribute at all
  is not.
- **Never hard-code a heading level in a component.** A component cannot know
  what section it sits in, so a fixed level creates gaps in the document
  outline. Take a `heading-level` parameter with a sensible default (see
  `typography/alert.html`).
- **Anything interactive must work from the keyboard.** If you give an element
  `role="button"`, it has to respond to Space as well as Enter — anchors only
  give you Enter for free. Menus and overlays close on Escape.
- **Every form control has a label**, `.visually-hidden` if the design has no
  room for a visible one. A placeholder is not a label.
- **Contrast: 4.5:1 for body text, 3:1 for large text**, checked against the
  themes the component will actually appear on, not just the default one.
- **Respect `prefers-reduced-motion`.** `base.css` neutralises CSS transitions
  and animations globally; components that animate in JavaScript must check the
  query themselves (see `images/carousel.html`).
- **Motion the user did not start must be pausable.** `scrollybox/auto-scroll.html`
  is the reference: opt-in, pausable from the keyboard, with a visible state.
- **Use the semantic element before reaching for a role.** `<aside>`, `<nav>`,
  `<main>` carry meaning that a div plus ARIA only approximates. Reserve
  `role="alert"` for content that genuinely changes after load — it interrupts
  screen readers.

Layouts supply `<main id="main">` and the skip link (`nav/skip-link.html`); a
new layout needs both.

### Documentation pages
- Lead with the user's goal, not the technical mechanism.
- Use plain-language prompts in AI examples, not technical descriptions.
- No FAQ-style headings — make arguments positively.
- Reference pages are long and Ctrl-F friendly. Task pages are short and self-contained.
- Every new include gets an entry in the Component Library with: description, copy-paste example, parameter table, and a real-world usage example.

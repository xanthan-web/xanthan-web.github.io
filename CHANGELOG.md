# Changelog

All notable changes to Xanthan will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

For a short account of each version, see [What's New](https://xanthan-web.github.io/whats-new).
Versions 1.3 to 1.5 were sorted out of this file and the commit history at the end
of 2026, and are dated by the last change in each.

## [Unreleased]

### Added
- Visual Storytelling, an overview of the ways to put pictures, maps and words
  together, and Maps in a Story, a guide to maps that move as the reader scrolls.
- `images/jumbotron.html` takes `heading-level` for its title, and
  `nav/gallery-grid.html` takes `section-level` for the heading above the tiles.
- The component check reports settings that the Component Library leaves out.

### Changed
- The menu's ScrollStories heading is now Visual Storytelling, with a page each
  for ScrollStory and ImageStory. ImageStory was called Pan and Zoom. Only the
  name changed: the includes, their settings, and every web address are what
  they were.
- A page's lead paragraph is no longer justified on phones, where the short lines
  left wide gaps between words. Wider screens are unchanged.
- The compact card list is now `cards/card-toc.html` with `compact=true`.
  `cards/card-toc-compact.html` still works.
- A picture is `image-path` and its description `alt-text` in Picks, Home Hero
  and Feature Block too, and a story map's panels and steps take
  `overlay-image` and `overlay-opacity`, as the map does. The old names
  (`image`, `alt`, `overlay`, `opacity`) still work.

### Fixed
- Links in the `nav-profile` sidebar work on a site whose address includes the
  repository name, and only links to other sites open in a new tab.
- Titles in `cards/card-toc.html` keep their size and color at any `heading-level`.
- The Component Library lists settings it had left out of Card: Grid, Card: Table
  of Contents, Card: Stacked, Peekaboo and the Before/After Slider.
- Start Your Own Story says where to look, and where the picture goes, when the
  story is the site's front page.

## [2.0.0] - 2026-12-31

A handful of new things, among them pan and zoom and collections from a
spreadsheet, and a thorough cleanup.

### Added
- `images/image-grid.html`: two or more pictures set side by side as one captioned
  group. The list is written at the top of the page.
- `layout/expandable.html` and `layout/expandable-end.html`: a titled panel the
  reader opens, for sources, a transcript, or a note on method.
- `nav/previous-next.html`: links to the pages on either side in a folder. It is
  the record layout's own code, moved where any page can use it.
- `layout/people.html`: the people behind a site, from a data file.
- `images/figure.html` takes `link`, for a picture that leads somewhere.
- A table wider than its column scrolls in a box of its own, with a line saying
  so, and the page no longer scrolls sideways (`assets/js/tables.js`).
- What's New, a page with a few highlights from each version. The Documentation
  page of every site says which version it came from.
- Milton Snow, a museum exhibit made into a ScrollStory, is among the demos on the
  Xanthan site. It uses pan and zoom, a fading sequence, and Peekaboo Images.
- `layout/feature-row.html` takes `heading-level`.
- Every starter has an `AGENTS.md` that tells an AI assistant how that site is
  put together, with a section at the top for the owner's own preferences.
- Slides, `scrollstory/slides.html`: a picture story read one slide at a time,
  with buttons, the arrow keys, or a swipe. Slides that share a picture move
  around it, and each can carry its own highlight and credit. The Component
  Library has the entry.
- Pan and zoom, `scrollybox/pan-zoom.html`: one picture stays in place while
  the view moves around it, going in close on whatever the text is describing.
  A stop can gray out everything but a highlight, or fade to a second picture.
  The stops are a list at the top of the page. Pan and Zoom is the guide, and
  the Component Library has the entry.
- The Area Finder, a page that writes that list. Draw boxes on a picture,
  preview the tour, and copy the lines. It can reopen a published tour from its
  web address, or stops pasted from a text file. The picture stays on the
  reader's computer, and no page depends on the finder to work.
- `images/jumbotron.html` takes `alt-text`, and `scrollybox/bg.html` takes
  `background-position`, which its guide already described.
- A check on the components, for maintainers. It runs on every pull request and
  in the monthly review, and finds settings that do nothing, settings with no
  explanation, and starters that no longer match. See CONTRIBUTING.
- A monthly check on the pictures of GitHub in the guides. It watches the
  wording on GitHub's help pages, asks for a look by eye before each semester,
  and opens an issue when either needs attention. For maintainers; it is not
  copied to the starters.
- A collection can be built from a spreadsheet. The new **Import Collection**
  job in the Actions tab reads a Google Sheet, or a CSV file, and writes one
  page for each row into `objects/`. The facts at the top of each page come
  from the sheet and are rewritten on every import; whatever is written
  underneath belongs to the page and is never touched. It previews before it
  changes anything, downloads pictures the sheet links to, reports rows it
  could not make sense of in plain words, and keeps a copy of the sheet as
  `collection.csv`. A column it does not know becomes a fact under its own
  heading, and a column whose heading starts with an underscore stays private.
  The script is `scripts/import-collection.rb`, which also runs on a laptop.
  Collections from a Spreadsheet is the guide.
- A media player, `media/player.html`: one include for a sound file, a video
  file, a PDF, or a video on YouTube or Vimeo. It works out which from the
  file's name or the link, so a YouTube video needs only its address and no
  embed code. It takes a caption, a captions file for video, and a poster
  picture, and says so on the page when it is given something it cannot show.
  The Component Library has the entry.
- A collection's sheet can name a recording, a video or a PDF for each object
  in a **Media** column. A file given as a web address is downloaded into the
  object's folder, as pictures are, so the site holds its own copy; a YouTube
  or Vimeo link is kept as a link. The object's page shows it under the
  picture and the facts.
- `layout: record`, the page for one object in a collection. It builds the
  picture, the title and the list of facts from the front matter, leaves the
  body for writing, and links to the previous and next object. It works in
  every look; the Museum look keeps its own `layout: object`.
- `nav/collection-table.html`, a table of the pages in a folder. Readers sort
  it by any column and narrow it by typing, and it can offer the collection's
  data file as a download. The Component Library has the entry.
- The Object Collection starter's sample is now a collection of twenty-six
  objects, twenty-five of them made from the `collection.csv` it ships with.
- A feature grid can set its points on panels. `style="panels"` on
  `layout/feature-grid.html` gives each point a raised surface in the page's
  own color, for a grid on a tinted band where plain text looked flat. The
  homepage's "Why Xanthan?" band uses it.
- Three themes drawn for a portfolio, from conventional to loud: Folio,
  Studio and Poster. Folio is the standard one, set like a book from a
  university press: the profile is a cover in oxblood cloth, made to stay at
  the left of every page with `profile_sidebar`, a page's title sits over
  its header picture, which becomes a mounted plate, and the cards are a
  contents list. Studio is the modern one: an opening band of vermilion,
  the name set very large, apricot and amber, round corners, cards as tiles
  of different sizes, and each page's header picture as a rounded card hung
  off the red. Poster is the one for people who care about design: black
  on off-white, the name in condensed capitals as wide as the window, yellow
  behind the portrait and the lead picture, and page titles on black labels. All
  three show a header picture in its own colors or a deliberate two, with
  no tint laid over it. They restyle the same includes and change no page,
  so one site can be switched from one to another with `theme_css`. Themes
  lists all three.
- `profile_sidebar: true` in `_config.yml` keeps the profile at the left of
  every page on a wide screen: photo, name, role, bio and links from
  `_data/nav-profile.yml`, with the menu bar, page headers and text beside
  it. No page changes. Below 992px the sidebar is not shown, and a homepage
  that opens with the profile intro shows that block there instead, so a
  phone sees the profile once. Navigation has the entry. The older
  `layout: nav-profile` page is unchanged.
- `footer_text` in `_config.yml` puts a site's own line at the foot of every
  page in place of the credit to Xanthan's maintainers, with a small "Made
  with Xanthan" under it. Markdown works. A site without the setting keeps
  the footer it had.
- `--link-underline-width` and `--link-underline-style` set the line under a
  text link. A theme can now change that line without writing a rule on `a`,
  which also reached every card, button and menu item built from a link. The
  defaults are the 1px dotted line links already had.
- `images/figure-wrap.html` can show several pictures beside its text. Give
  it a list in `images` and the pictures become a carousel in the image
  column. It also takes `class`, for extra classes on its wrapper.
- `images/carousel.html` takes `height`. The default is the 420px it always
  had; `height="auto"` shows each picture whole at its own height and puts
  the arrows and dots in a row underneath, where they cover nothing.
- `.statement`, a class for the one sentence a section turns on. It sets the
  sentence large, in the serif, under a heading marked `.kicker`, which
  shrinks to a small label. Typography has the entry.
- `layout/section.html` takes `style="plain"`: a band's spacing and width
  with no color, for a stretch of page between two bands that should start
  on the same left edge as they do.
- `images/jumbotron.html` takes `width="wide"`, which starts its text on the
  same left edge as a wide band above or below it.
- `gallery-grid--strip`, a class for `nav/gallery-grid.html`. Each title sits
  on a tinted strip along the bottom of its picture, and the strip grows on
  hover to show the description. The pictures are a little muted until
  hovered, and in full color on a touch screen, which has no hover. A theme
  can set `--gallery-strip-bg` and `--gallery-strip-text`.
- Every starter now has a tags page. The sync sends `tags.md` to all five, so
  the Tags guide's links to it work in a starter as they do here. It is the
  one root page the sync writes besides the ScrollStory starter's front page.
- The homepage demonstration has a fourth view, Change the fonts. It shows
  the two lines of a theme stylesheet that set the heading and body fonts,
  and editing a font name restyles the sample passage. The editor accepts
  only those two settings and lists of font names, and applies them to that
  one preview. Below 992px the four buttons sit two by two.
- The FAQ answers "What if GitHub goes away?". The site promised that the same
  files publish from another host but never said how to keep a copy, and
  someone who edits only in the browser has their only copy on GitHub. The
  entry gives the three clicks that download every file, points to the
  Wayback Machine for a snapshot of the published pages, names other hosts
  that build Jekyll sites, and says what does not move: the `github.io`
  address.
- The homepage says why text files last. A sentence in the opening promises a
  site that still looks the way you left it after ten years alone, and the
  "Built to last" card explains pages assembled once instead of for each
  visitor. The FAQ gains "How does this compare to WordPress?", covering
  upkeep, who the site depends on, moving it, and what a static site gives up.
  Promises nobody can keep ("no cost, ever", "still work in 2050") give way to
  what is true now: hosting is free, and the same files publish from another
  host. Getting Started suggests having a few of your own images to hand, and
  the README lists all five starter sites under the names the site uses.
- Headings inside top-menu dropdowns. `- heading: "Demos"` in
  `_data/nav-top.yml` prints a small line of capitals above a group of links,
  and the links under it step in until the next divider or heading. The
  ScrollStories menu uses one for its three demonstration stories.
- `layout/editorial-demo.html` takes `part="opening"` or `part="demo"`, so the
  introduction and the demonstration band can sit apart with other sections
  between them. Without `part` it renders both, as before. `intro-link-url`
  and `intro-link-label` put one link under the introduction, so a reader can
  still reach a demonstration that sits further down the page.
- `layout/section.html` takes `width="wide"`. Headings and grids in the band
  run out to the landing-page width and line up with a wide opening or
  gallery beside it; paragraphs keep the text column's width.
- Stack and grid cards read an optional `alt-text` for their image, the field
  the gallery grid already uses; without it the title is used, as before.
  `card-class="h-card--inset"` on `cards/card-stack.html` shows the whole
  image instead of cropping it, for screenshots and diagrams.
- Two pages for class projects, in `docs/teaching/`. **Run a Class Project**
  is for the instructor: what to decide before the first class, how to set the
  site up, how students work (each forks the site and sends a pull request),
  what to write on the class's own page, and what to check before merging.
  **Add Your Work to a Class Site** is for students: get your own copy, make
  your page, hand it in. These are the steps class sites had each been writing
  for themselves, so a class now writes only a short page about its own
  assignment. The documentation index lists both under "Class Projects", and
  core's Getting Started menu links to them.

### Changed
- `scripts/sync-core-files.sh` runs on a computer that has no `rsync`.
- The title in `layout/feature-row.html` is an `h3`, where it was an `h5` that
  skipped levels. It looks the same.
- Some settings now share a name with the same setting elsewhere. In
  `essay/figure.html` and `essay/look-closer.html`, `image` and `alt` are
  `image-path` and `alt-text`. In `scrollybox/bg-ss.html`, `pre-box-space="50"`
  is `above-box-space="50vh"`. `bg-ss-close.html` and `bg-multi-long-close.html`
  are `bg-ss-end.html` and `bg-multi-long-end.html`. The old names still work.
- The scrollybox components show a warning when a required setting is missing.
- Pictures of museum objects are described by `alt-text`, as on every other page.
  `image-alt` still works, and the shared grids and the map now read it too.
- The title over a full-screen header is a little smaller on phones, so a long
  word stays clear of the screen's edge.
- The homepage no longer has a button in its opening that skips down to the
  demonstration, past the reasons for using Xanthan.
- Create Your Site and the student guide for class sites have pictures of each
  place to click. Both name GitHub's buttons as they now read, and the student
  guide explains the second step of sending a pull request.
- Make Your First Edit has a picture for each place to click, and mentions the
  sign-in box that GitHub's editor shows the first time.
- Your First AI Edit begins in the browser, with one page and any AI chat.
  An assistant that edits files is the second half, with steps for setting
  one up.
- Background Switching, Side-Scrolling Text and Background Scroll Boxes have
  sample text that describes the effect as it happens, in place of filler.
  The first two gain a table of settings.
- The Component Library starts with the everyday components. The ones
  Xanthan's own website uses to show its source come last.
- The Documentation page lists Getting Started in reading order and includes
  Create Your Site. Collections from a Spreadsheet is in the Reference menu.
- The guides agree on which editor to use: GitHub's own page for a change to
  one file, the editor (the `.` key) for anything with folders, and the editor
  from the start on a class site. Make Your First Edit explains the choice.
- The guides agree on where colors and fonts go: a theme file of your own,
  never `base.css`. Colors & Fonts begins with making one.
- The Museum look's scripts load for any theme with `museum` in its name, so
  the theme can be copied and changed. Before, a renamed copy lost them.
- Create Your Site no longer has a step for setting `baseurl`. GitHub Pages
  supplies the address when there is no such line, so the starters now leave
  it out and there is nothing to match to the repository's name. A site that
  already has the line keeps working as it is.
- Site Structure says which folders can be renamed or deleted (`assets`
  cannot), and explains how to bring a newer version of Xanthan into a site
  that was made from a starter.
- What ScrollStories Are says at the top what they are for: the kind of story
  ArcGIS StoryMaps tells, made in an open and sustainable way. It also says
  what they leave out (layers of spatial data, analysis), that most stories do
  not need those, and that a ScrollStory shows simple maps but is mostly about
  visual storytelling. The comparison used to wait until halfway down.
- Customizing Your Site speaks to a reader who expects to pick a template.
  The opening says what that costs (the closest match, and living with the
  parts that do not fit) and that a starter site is only where you begin: you
  describe the design you have in mind instead of choosing one. "Change how it
  looks" now points to the ready-made themes, as something to change too.
- The FAQ answers "How does this compare to CollectionBuilder?", beside its
  answers for StoryMaps and WordPress. It says what each does better:
  CollectionBuilder for large collections, more kinds of item and more ways
  to look across a collection; Xanthan for writing about the objects, and
  for a collection that is one part of a larger site.
- The homepage, after a readthrough. Every section heading starts on one left
  edge and uses one heading font at every width; the AI band, the
  demonstration, the gallery and the last two sections each had their own.
  The label above the headline is gone, and "Why Xanthan?" opens with one
  sentence set large over four panels. The opening says a page can be edited
  by hand or with an AI assistant, and the card "You learn by working" gives
  way to "You can read and edit every page directly", here and in the README.
  The demonstration is headed "A quick demo", and its page and its text are
  two boxes of one size in all four views; the note view's two menus moved
  below the text box to allow it. The gallery shows the sites four across,
  with titles on green strips. "Who is Xanthan for?" is three columns, and
  the closing section sits on a tinted band beside a picture of the example
  portfolio.
- Choose a Starter Site shows a tall picture of each starter in place of the
  short ones: the upper part of a whole page, so more of the design is on
  view. The Portfolio's picture is a carousel of one portfolio in the Folio,
  Studio and Poster looks, and its text says the looks are there for
  inspiration, to be changed by hand or with an AI assistant. The ScrollStory
  picture is three moments from the starter. It replaces an animation of
  nearly ten megabytes that every starter carried.
- Feature grid titles sit above their rule, in bold capitals, and the rules
  stay level across a row when one title runs to a second line. Every
  feature grid changes.
- A heading inside a jumbotron is the size of any other second-level
  heading. It had a scale of its own, a little smaller at tablet widths.
- The reveal under a ScrollStory example or a source example is labelled
  "See how this is made" in place of "See the text". A page that passes its
  own `label` is unchanged.
- On Choose a Starter Site and in the Getting Started chooser, "View starter
  site" comes before "Live example": the starter is what the reader is
  choosing.
- Seedling's two photo credits beside the text are links to the photographs
  on Unsplash, so the essay's remark about a source link in the caption is
  true again. Both images also have alt text of their own, which keeps the
  link's address out of what a screen reader says.
- The tags page no longer needs to be told where to look. With no
  `tag-folders` line it gathers every page on the site that has tags, which
  is what lets one file serve every starter. `tag-folders` still limits it to
  the folders named. On this site the page shows the same four stories as
  before.
- The rest of the pages get the voice pass the entry pages had: the reference
  pages, the two other Using AI pages, Customizing, the gallery, the class
  pages, the ScrollStory guides, the Seedling and Forest demonstrations, the
  map page, and CONTRIBUTING. The same patterns come out (reversals, mirrored
  slogans, bold-label lists standing in for an argument, exclamation marks,
  stock reassurance), and Site Structure and Troubleshooting now say what a
  newcomer can ignore and that nothing is lost when a page breaks. Headings,
  code, links, and include parameters are unchanged. Trail and the Milton
  Snow essay are untouched.
- The homepage explains its name in the caption under the photograph of
  xanthan gum, where the question comes up, and no longer gives it a section
  of its own near the bottom of the page.
- The pages a newcomer reads first are rewritten in a warmer, plainer voice:
  the homepage, About, the FAQ, the Documentation index, Create Your Site,
  Choose a Starter Site, Make Your First Edit, Add an Image, Start Your Own
  Story, the Using AI overview, and the README. Gone are the reversals ("not
  just a tool, it's a learning environment"), the mirrored slogans, the
  strings of abstract nouns, and the exclamation marks. Create Your Site and
  Make Your First Edit now say that GitHub's screens were built for
  programmers and that most of what is on them can be ignored. The homepage's
  "You learn by working" card says you pick up HTML, CSS, and Git as you meet
  them. About and the README name the approach as minimal computing. The
  FAQ's StoryMaps answer no longer says colleagues cannot contribute to a
  StoryMap. `AGENTS.md` describes the voice and lists the patterns to check a
  draft for.
- Start Your Own Story is a numbered path around a story short enough to
  paste: make a page, paste in twenty-five lines, publish, then put in your
  own picture. It used to tell readers to copy Forest, 370 lines that use
  every component, and delete what they did not need, without saying how to
  copy a folder in the browser editor. The pasted story uses a photograph
  every starter already has, so it works before a word is changed. The
  first AI prompt now asks for one small change to the page the reader has
  just made. The demos and the advice to read as a visitor follow the steps.
- The homepage's "Built for AI collaboration" section opens with what the
  reader gains: an author doesn't set their own type, and an assistant lets
  your hours go to the argument and the sources instead of the layout code.
  It used to open with the mechanism, a shared vocabulary of named parts,
  which is now the second paragraph's explanation of why the request works.
  The closing line says the code is there to learn from when you want it and
  no longer has to come first.
- Previewing a site on your own computer takes two files, `Gemfile` and
  `docker-compose.yaml`, and both now sync to every starter site. The Gemfile
  names eleven gems, with Jekyll, kramdown and the plugins pinned to the
  versions GitHub Pages builds with. It replaces the `github-pages` gem, which
  installed about a hundred to produce the same pages and stopped previews
  whenever one of them failed to compile.
  `docker compose up` runs the same Gemfile in a stock Ruby image, for anyone
  without Ruby, and after the first run it needs no internet connection.
  Working Locally now teaches that one route, with a short note for people
  who already have Ruby; it had been recommending a Jekyll 4 image, which is
  not what GitHub builds with.
- The three examples on the ScrollStories introduction are cards: the
  screenshot at left, the title and description beside it, and the whole card
  a link. They replace a heading, a full-width figure and two paragraphs each.
- The homepage gives its reasons before its demonstration. "Why Xanthan?"
  now follows the opening, "Built for AI collaboration" follows that, and the
  page-and-text comparison comes after both: the overview first, then the
  detail. A link under the opening leads straight to the comparison. "Why
  Xanthan?" is a wide band, so its left edge agrees with the sections around
  it. The opening's two paragraphs run closer to the headline's width, so
  the gap between the text and the illustration narrows from 240px to 161px
  on a 1200px screen.
- The "On this page" list becomes a sidebar at 992px, the width at which the
  top menu stops being a button, instead of 1100px. Between the two widths a
  page used to show the full menu above a boxed list that belonged to the
  small-screen arrangement. The text column narrows to make room where the
  window is too small for both at full width, and a card grid beside the
  sidebar stays at two columns until three would each be at least 14rem.
- Screen widths at which things change are down to three: 992px (the page's
  arrangement: menu, sidebar, side-by-side editors, landing bands), 768px
  (a component folds) and 600px (phones). Strays at 640, 850, 960 and 1024px
  moved to the nearest of these. The opening's illustration now folds at
  768px with other figures beside text. The Museum theme keeps its own scale.
- Make Your First Edit gives the `github.dev` fallback inside the step that
  asks for the `.` key, which is where a reader is when the key does nothing.
  It used to come after the steps had ended.
  Its commit steps name the button the browser editor shows, **Commit &
  Push**, in place of a checkmark and a "Sync Changes" prompt that the editor
  does not have.
- The sync sends class documentation only where there is a class. `portfolio`
  and `scrollstory` are sites with one author and no longer receive
  `docs/teaching/`; every other starter does. The documentation index shows
  its "Class Projects" section only where those pages exist. Before it writes
  anything, the sync checks that no other shipped page links into the folder
  and stops with that page's name if one does, so neither starter can be
  handed a dead link.
- The homepage's "Built to last" card says what the alternative is and what it
  costs. A WordPress or Omeka site is a program that builds each page from a
  database on every visit, and it needs updating for as long as the site is
  online; a Xanthan site is built once, each time you change it. The card used
  to say that many websites are "assembled afresh for each visitor", which
  named nothing a reader could picture, and it promised "nothing to patch"
  where the honest claim is far less to look after.
- The starter that is one scrolling narrative is called **ScrollStory** on the
  chooser pages and in the docs, where it was "Single Story". The repository,
  its address and the starter's own Instructions page already used that name,
  so the label was one more thing to match up. Where it sits beside the
  format's name, the sentence says "the ScrollStory starter".

### Removed
- Workshop mode is no longer in the Navigation guide, which described controls
  that do not exist.
- `nav/nav-footer.html`, a grid of footer links that no page or starter used, and
  its styles. To change the line at the foot of a site, set `footer_text` in
  `_config.yml`.
- The committed `Gemfile.lock`, and the `Dockerfile` the old Docker setup was
  built from. The lock is now gitignored and written by Bundler on each
  computer. A shared copy went stale against the gems people had installed,
  which stopped `bundle exec` from starting. The sync deletes both files from
  the starter sites.

### Fixed
- A page with the heading "Map" no longer has its map drawn inside the heading.
  `nav/map.html` calls its map `site-map` unless it is given an `id`.
- Two before/after sliders on a page no longer share an id.
- A link in a caption is shown at full strength. At half strength it was too pale
  to read easily.
- Links in `layout/feature-row.html` and files in `media/audio.html` work on a site
  with a `baseurl`, which is any site at an address like
  `username.github.io/my-site`.
- The last photograph in a fading ScrollStory sequence leaves with its text. It
  stayed for one more window and covered whatever came next.
- A feature row stacks on a phone, with the button under the text.
- A full web address works in the top menu. On a site with a `baseurl` it was
  joined to the end of the site's own address.
- `show-tags=false` hides the tags on `cards/card-grid.html` and
  `cards/card-stack.html`. It had no effect.
- A jumbotron with neither words nor a height is `40vh` tall. On a wide screen it
  was invisible.
- The photo on a `nav-profile` page can be a web address, or a path without a
  slash at the front.
- Pages ask for a `favicon.ico` only if the site has one.
- The guides give the real defaults for jumbotrons, page headers and map zoom,
  say where the name in the menu bar is kept, list the front matter fields they
  had left out, and send changes in style to a theme file, where a newer
  version of Xanthan leaves them alone.
- An `essay/figure.html` with no `size` is the normal size again. It was picking
  up a number by mistake.
- The opening of The Old Spanish Trail is darker, so its title and subtitle can
  be read over the map. The small line above the title is gone.
- A background switch no longer prints a thin colored line across the text at
  the point where the picture changes.
- Tables in the guides no longer print a long first column over the one
  beside it.
- A map placed in a page with `maps/figure-map.html` no longer slides over
  the menu bar as the page scrolls. The map's layers were numbered above the
  bar; the map now keeps them to itself.
- The picture in a figure no longer has a link's underline beneath it. The
  picture links to its full-size file, and the line every text link carries
  was showing under it.
- On a phone, the text in a homepage band lines up with the picture and the
  button beside it. The profile intro, the feature block and the other
  homepage bands were indenting their text twice, once for the band and once
  for the page, so a heading began further in than the image above it.
- The tags page stopped with a script error whenever a tag was chosen: it
  wrote to a heading and a summary line that were not on the page. Both are
  there now, so a filtered view is headed "Tagged: music" with a count under
  it, and a tag that matches nothing shows the "No pages match" message. The
  count says "pages", since the folders it reads are set per site.
- Statements in the docs that did not match the site are corrected:
  - CONTRIBUTING named a repository that does not exist in its clone command
    and pull request target.
  - Themes said a theme is linked in the site header and switched by
    commenting lines; the setting is `theme_css` in `_config.yml`. It now
    lists the Museum theme, and says a change needs a commit and a rebuild
    where it said "Save and refresh".
  - Colors & Fonts says to check for an active theme first, because a theme
    overrides `base.css`.
  - Site Structure names the five starters, says `_site/` is never seen on
    GitHub, and lists the content folders and top-level files the starters
    have (it listed `projects/`, `cv/`, `bibliography/`, and `faqs.md`, which
    none of them has).
  - Pages & Front Matter said most pages use the `xanthan` layout; every page
    uses `default`, which is the same layout under its current name.
  - The Tags reference pointed to `cards.css` for tag styles (they are in
    `tags.css`), claimed the page filters without reloading, and used links
    that break when a site's address includes the repository name. It now
    says that starters do not ship `tags.md` and where to copy it from.
  - Navigation counted three card layouts and showed four.
  - On Images & Media, three troubleshooting lists sat under "Embed codes
    from other services"; Troubleshooting is now the last section and holds
    them.
- In the Seedling and Forest demonstrations, captions, titles and alt text
  that described other pictures now describe the ones shown (the "garden
  path" is seedlings at sunrise; "Autumn Canopy" is a trail under conifers).
  Seedling's link to Getting Started climbed one folder too many, and a code
  example in Forest showed stray backslashes.
- Three reference pages told readers to "Commit and sync"; the button is
  **Commit & Push**. Navigation, Pages & Front Matter, and Site Structure now
  say "Commit and push". Several typos in the ScrollStory guides and the
  Seedling captions ("seeding", "metadat", "labled") are corrected.
- The three examples in the homepage's "A page, and the text behind it" are
  chosen with buttons: an outline for each, filled for the one on show. They
  were underlined words on the band, which read as labels, so the second and
  third examples went unseen.
- The About page and the contributing guide send questions and feature ideas
  to the issue tracker. Both linked to GitHub Discussions, which is not
  switched on for this repository, so the links ended at "page not found".
- Site search works on published sites. `assets/search-index.json` wrote a
  comma after every entry except the loop's last, so when the last page in the
  loop was one the index leaves out, the entry before it kept its comma, the
  file was not valid JSON, and search stopped working. GitHub Pages sets that
  up unprompted, by turning Markdown files without front matter into pages.
  The index was invalid on core and on all five starter sites. The comma now
  goes before each entry after the first.
- The before/after slider and the carousel on the Images reference page
  pointed at four photographs that are no longer in the repository, so both
  demonstrations showed broken images. They use Forest's photographs now.
- Links to Xanthan's repository and documentation go to their current
  addresses. The repository moved from `xanthan-web/xanthan` to
  `xanthan-web/xanthan-web.github.io`, which moved the site from
  `xanthan-web.github.io/xanthan/` to `xanthan-web.github.io/`, and the old
  addresses return 404. That broke the footer links on every Xanthan site, the
  README's documentation links, and the repository icon in core's top menu.
  Getting Started used core's old address to show how a repository name
  becomes a web address; it now uses the Portfolio starter's.

## [1.5.0] - 2026-11-06

The Museum Exhibit starter, and ScrollStories that show how they are made.

### Added
- The **Museum Exhibit** starter: objects gathered into rooms, with essays, a
  timeline, a map, and guided routes. Its components are in `museum/` and
  `essay/`, with the `object`, `essay` and `exhibition` layouts and the Museum
  theme.
- `docs/scrollstories/start-your-story.md`, a guide to a first ScrollStory.
- Screenshots illustrate Amaranth's naming story and the Forest and Trail examples on the
  ScrollStories introduction, using the existing figure component.
- Three short reading patterns on the ScrollStories introduction: a photograph
  that leaves after its text, a shared frame that fades as its first passage reaches the top,
  and two stops on the Old Spanish Trail map. Each has a “See how this is made” reveal.
- `layout/source-example.html`, a keyboard-operable disclosure for escaped,
  copyable source that wraps and grows with the page.
- Story maps accept an optional heading and introduction. `interactive=false`
  also disables route tooltips and marker interactions for passive reading.
- `scrollstory/sequence.html` presents photographs and text as part of ordinary
  page scrolling. Images stay in view for their passages; reduced-motion and
  print views show each photograph above its text.
- `scrollstory/source-demo.html`, an optional editor for teaching pages, with
  editable prose, image order, and text position. It reveals copyable source
  beside a scrolling preview and keeps a static fallback without JavaScript.
- Callout type and heading-level selectors in the homepage editor, synchronized
  with its text file. All six heading levels now have visibly different sizes.

### Changed
- The homepage opens with an editable page beside the text behind it.
- The image scripts are safer on a site whose owner never opens a terminal: they
  refuse a bad size, keep each picture's color profile, and update every
  reference to a picture whose name changed.
- The `etching` header filter prints dark ink on paper.
- The guides give `github.dev` for when the `.` key does nothing.
- The ScrollStories introduction keeps the demonstrations and source reveals
  together, with shorter supporting prose. The separate Try page leaves the
  navigation; its old address forwards to the introduction.
- ScrollStory demonstration passages explain how holding an image, changing
  a view, and arranging a sequence shape the reading. The homepage introduces
  its editable examples before the tabs; its Why Xanthan and AI sections use
  distinct pale-green and page-colored backgrounds.
- ScrollStory sequence cards travel from below the screen all the way past the
  top before a scrolling photograph moves away. Optional fade mode changes
  to the following image when the current card reaches the top of the reading area; reduced
  motion keeps an ordinary stacked layout.
- The homepage opens with "Academic websites, shaped by you," a serif headline,
  a distinct lead paragraph, and shorter supporting text. A CC0 photograph of
  xanthan gum sits alongside it, using the existing figure component.
- The ScrollStories overview puts a short Forest sequence in the page's own
  flow, so readers can scroll directly through the story into the rest of the
  introduction, without a contents sidebar. The separate editing exercise uses
  the same passages and photographs, kept together in Forest's front matter. Both pages
  link to Amaranth's naming story and Hadas Segal's Arkham Asylum essay.
- The homepage example band uses the same green as the later warm section.
- Callouts have explicit type labels, stronger tints, and distinct blue, amber,
  red, and green accents. Their heading-level parameter supports levels 1–6.
  Shared scrolling text panels use the theme's readable card surface.
- Both visual source editors share a restricted source reader; visitor Liquid
  and HTML are never executed.
- The homepage connects its named, documented parts to AI collaboration in
  one band. A plain-language request shows how those parts support focused
  changes that the author can inspect and revise.

### Fixed
- The GitHub link in the top menu goes to the site's repository.
- Story maps follow the last passage reached during fast scrolling and page
  jumps. Going back restores earlier overlay images and opacity as well as
  the map's position and scale.
- Background image changes follow the last marker passed, including during
  fast scrolling, keyboard navigation, and jumps to an anchor. A one-pixel
  marker could previously skip the observer's narrow trigger band.

## [1.4.0] - 2026-08-23

Story maps, the Object Collection starter, and a homepage kit.

### Added
- **Story maps**, `maps/story-map.html` and `maps/figure-map.html`: a historic map
  laid over a modern one, with routes, that moves as the reader scrolls. The Old
  Spanish Trail shows them at work.
- The **Object Collection** starter.
- **Optimize Images**, a job in the Actions tab that shrinks pictures without a
  command line. Every starter has it.
- `layout/section.html`, for bands of color across the page, and
  `layout/feature-grid.html`, for short points side by side.
- A skip link, a main landmark on every page, and accessibility rules in the
  project's standards.
- Colored code in the guides' examples.
- Customizing Your Site, a guide for after the first edit.
- `headings` on the "On this page" list, for pages whose sections are `h3`.
- Cards can say who wrote the page.
- `layout/profile-intro.html`, a photograph beside a name, a bio, and a row of
  links, as the opening block of a personal homepage. It is the successor to
  the profile sidebar and reads the same `_data/nav-profile.yml`, so a site can
  switch without moving any content. Takes an optional `role:` line, a `circle`
  shape for anyone who wants the sidebar's crop, and `level=2` for a page that
  already has an `h1`. Styles live with the other landing bands in `home.css`.
- `nav/gallery-grid.html` takes `variant="masonry"`, which lays tiles out in
  columns and lets each image keep its own proportions instead of cropping
  everything to a square — the difference between a wall of screenshots and a
  wall of photographs of things. A `gallery-grid--bleed` class runs the wall
  the full width of the page, for a page that is the gallery rather than a page
  with one on it.
- **Landing page sections**: five components for a homepage that introduces a
  whole project rather than opening a single argument — `layout/home-hero.html`,
  `layout/split-intro.html`, `layout/feature-block.html`, `layout/picks.html`,
  and `layout/link-index.html`, with styles in the new `assets/css/home.css`.
  Each is a full-width band that takes its content from front matter. Documented
  under Landing Page Sections in the component library.
- `layout/picks.html` selects named items from a collection by slug, in the
  order given, in three variants (`strip`, `tiles`, `feature`). Items resolve
  against a declared Jekyll collection, a folder page, or a flat file, so it
  works whatever shape a site's content already has.
- `helpers/find-item.html`, an internal helper for resolving a collection name
  and slug to a page.
- Homepage prompts in the AI documentation, covering both the composed
  magazine-style front page and the plainer header-image-and-grids kind.
- `nav/map.html` takes `folder`, to map one part of a site rather than every
  page that has coordinates, and `fields`, which prints named front matter
  fields in each popup — so a collection's catalogue facts reach the map
  without being retyped. It also takes `image-field`, and a `map-wrap--wide`
  class that breaks the map out of the text column.

### Changed
- The homepage, the FAQ and the Getting Started pages are rewritten, and the
  gallery of sites built with Xanthan is on the homepage.
- The stylesheets are split by component, each with a header saying what it holds.
- The jumbotron has two modes and takes a text color.
- The ScrollStory starter opens on the story itself.
- The sync to the starters is one script, `scripts/sync-core-files.sh`.
- The Portfolio screenshot on the starter chooser is a fresh capture of the
  live example, which now opens with the profile block rather than the
  sidebar. Its alt text describes the live site rather than calling it the
  starter site, which it never was. Resized to the 1600px the project's own
  `optimize-images.sh` uses, taking it from 2.1MB to 237KB — a saving every
  template inherits, since the sync copies the gallery images the docs name.
- "Others can build on it" is now "Built for collaboration", and makes the
  argument through plain documents rather than through a platform. Naming
  GitHub there explained collaboration as a mechanism the reader has no model
  for; the tile now says what changes for the people involved.
- "Who is Xanthan for?" moves below the AI section, which is where the new
  band needed to sit. It still lands before the closing pair, so the gum
  section and the call to action stay together.
- The Portfolio starter site opens with `layout/profile-intro.html` rather than
  the `nav-profile` sidebar. The sidebar's only page was the homepage, so it
  was paying for a permanent column it never used, and on a phone it stacked
  above the content and pushed the homepage text below the fold. The sidebar,
  its layout, and its demo page all remain for sites that want them.
- The Object Collection starter site is selectable on both chooser pages. It
  was listed but disabled while its repository was empty; the repository is
  filled, published, and syncing, so the "coming soon" label, the disabled
  button, and the `comingSoon` flag are gone. Its description now names the
  gallery and the essays folder alongside the grid and the map.
- The collection map opens on the view that fits its markers unless
  `start-coords` says otherwise, rather than defaulting to a point in South
  Dakota. `start-coords` replaces `start_coords`, which is still read.
- Popups are built from `thumbnail` before `header-image`, and their text is
  escaped rather than written into markup as-is.
- `map.css` is linked from `html/html-head.html` with every other component
  stylesheet, and holds the popup styles that `nav/map.html` had been
  duplicating in an inline `<style>` block. The map layout no longer links it,
  and a map now looks the same on any layout.

### Removed
- The **Sapling** sample ScrollStory. The examples now come in two tiers —
  Seedling for a plain typographic essay, Forest for the whole scrollybox
  toolkit — with the story map (Trail) alongside them rather than as a step in
  a sequence. A middle rung asked readers to place themselves on a ladder
  before they knew what the rungs did, and demonstrated nothing the other two
  did not. Seedling's closing links now point at Forest.

### Fixed
- Canonical addresses, social previews and the sitemap include the `baseurl`.
- Side-scroll sections keep their pictures inside the section.
- A summary written by hand is no longer cut short on a card.
- A doubled phrase in the homepage's AI section ("That's impressive, but
  impressive but opaque").
- The `nav-profile` layout no longer reserves a column for a sidebar that is
  not there. It rendered `.left-bar` unconditionally while the include inside
  it checked for data, so a site with an empty `_data/nav-profile.yml` got a
  fixed, bordered 25vw column with nothing in it — and `.main-content` still
  pushed the page clear of it. Both are now gated on the profile existing.
- Site search works in the starter templates. `assets/search-index.json` sits
  outside the `assets/css/` and `assets/js/` directories the sync copies, so no
  template had ever received it and `search.js` was fetching a 404 on every one
  of them that had search switched on. `scripts/sync-core-files.sh` now copies
  it by name.
- Leaflet loads once per page rather than once per map. `nav/map.html` and the
  `maps/` components now share one guard, so a page carrying both kinds of map
  no longer runs the library twice.
- A collection map with nothing to draw says so on the page instead of
  rendering an empty grey box, and a page whose `geo` is not a usable
  coordinate pair is named in the console rather than silently dropped.
- A `baseurl` written with a trailing slash (`/my-site/`) no longer produces
  doubled separators in every path resolved through `helpers/image-path.html`
  and `helpers/link-path.html`. Both forms are natural to write in `_config.yml`
  and both now work.
- `helpers/image-path.html` no longer treats an internal path as an external URL
  just because the filename contains the letters `http`.

## [1.3.0] - 2026-07-25

Search, themes, and picture galleries.

### Added
- **Site search**, in the browser, with `search: true` in `_config.yml`.
- **Themes**: `theme_css` in `_config.yml` names a stylesheet that restyles the
  site. Canyon Wall is the first made for it.
- `nav/gallery-grid.html`, a grid of pictures that link to pages.
- Captions and credits on page headers.
- Automatic scrolling for ScrollStories, off unless a page asks for it.
- `thumbnail-position` and `thumbnail-zoom`, to choose which part of a picture a
  card shows.
- `text-shadow` on the jumbotron.
- Utility classes for longer editorial pages.

### Changed
- The `xanthan` layout is called `default`. The old name still works.
- Colors and type sizes are named variables, and headings scale with the screen.
- `images/figure.html` takes `image-width` and is always centered.
- Includes check their required settings and show a warning on the page when one
  is missing.
- Includes are grouped in folders by what they do.

### Removed
- `typography/blockquote.html`. Markdown's own `>` does the same.

### Fixed
- Cards no longer come out as blocks of code.
- Carousels start properly in ScrollStories.

## [1.2.0] - 2026-03-04

### Added
- New gallery component and docs updates to support richer visual examples
- Expanded AI-focused documentation and onboarding guidance
- Optional Google Analytics support with safer config patterns for local/private setup
- New docs styling support and layout refinements for `/docs/` pages

### Changed
- Migrated core layout patterns away from Bootstrap toward CSS Grid-based structure
- Renamed `header-image` usage to `page-header` in layout styling patterns
- Improved getting-started workflow, docs index readability, and navigation organization
- Updated template sync/workflow behavior and supporting automation metadata

### Fixed
- Improved link handling with better `baseurl` behavior
- Multiple navigation and docs-link consistency fixes
- Additional styling/spacing cleanup across typography and page sections

## [1.1.0] - 2026-01-04

### Added
- **Documentation auto-sync to templates**: All Xanthan documentation now automatically syncs to template repositories, ensuring docs always match code version
- **Centralized `/docs/` folder**: All documentation organized in clean `/docs/` structure (getting-started, content-design, navigation, scrollstories)
- **Documentation landing page**: New `/docs/index.md` provides organized access to all documentation sections
- **Template sync workflow**: Automated GitHub Actions workflow syncs code, docs, and examples from main Xanthan repo to all template repositories
- **Profile sidebar CSS**: New `sidebar.css` for portfolio-template with proper image sizing and responsive design

### Changed
- **ScrollStory examples location**: Moved from `/scrollstories/examples/` to `/scrollstories/` for cleaner structure
- **Documentation paths**: All internal links updated to use `/docs/` prefix for consistency
- **About and FAQs location**: Kept at root level (not synced to templates) as they're specific to main Xanthan site
- **Navigation structure**: Updated `top-nav.yml` to reflect new `/docs/` paths

### Fixed
- Profile sidebar image sizing issue in portfolio-template
- All internal documentation links updated to new structure

## [1.0.0] - 2026-01-01

- **Added**: First major release of Xanthan! Beginner-friendly web templates and extensive documentation for academics, educators, and students to build professional websites and collaborative projects with GitHub Pages.

- Start here: https://xanthan-web.github.io/


[Unreleased]: https://github.com/xanthan-web/xanthan-web.github.io/compare/v2.0.0...main
[2.0.0]: https://github.com/xanthan-web/xanthan-web.github.io/compare/v1.5.0...v2.0.0
[1.5.0]: https://github.com/xanthan-web/xanthan-web.github.io/compare/v1.4.0...v1.5.0
[1.4.0]: https://github.com/xanthan-web/xanthan-web.github.io/compare/v1.3.0...v1.4.0
[1.3.0]: https://github.com/xanthan-web/xanthan-web.github.io/compare/v1.2.0...v1.3.0
[1.2.0]: https://github.com/xanthan-web/xanthan-web.github.io/compare/v1.1.0...v1.2.0
[1.1.0]: https://github.com/xanthan-web/xanthan-web.github.io/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/xanthan-web/xanthan-web.github.io/releases/tag/v1.0.0

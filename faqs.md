---
layout: default
title: FAQs about Xanthan
date: 2025-12-31
summary: Common questions about Xanthan and how it's different from other platforms, especially commercial options.
---

{% include nav/scrollspy-toc.html headings="h3" %}

# FAQs

---

### What is Xanthan?

Xanthan gives you a working website and the documentation to change it. It is meant for historians, educators, and researchers who want a place to show their work, run a class site that many people write for, or try telling a story with maps and images.

Three things set it apart. Everything runs through GitHub, a free service that both stores your files and publishes your site, so there is no platform to subscribe to. You write in Markdown, which is ordinary text with a few marks for formatting (an asterisk on each side of a word makes it italic), so changing a sentence never means hunting through an admin screen. And the site is made of plain files that should still open decades from now.

You don't need to know how to code. If you can edit a document and follow written steps, you can build a site and look after it.

---

### How long will it take to actually create my own site?
About fifteen minutes to read the directions and follow them. At the end you have a working website of your own.

Making it look like yours takes longer, about an hour the first time, because you are finding out where the files are and deciding how to arrange your pages. Like most routines it is slow once and quick after that.

---


### Why not use a commercial platform?

Commercial platforms are easier to start with. Wix and Squarespace give you drag-and-drop editing, instant previews, and polished designs you can adjust in minutes. ESRI StoryMaps gives you a visual editor with mapping built in. If you need something published this week and have no interest in how it works, they do the job well.

Most people don't choose these platforms so much as arrive at them. They are well known, and what they offer is easy to see. What they cost shows up later.

**You own the files.** On a commercial platform your content sits on someone else's servers, in their format. If you leave, you rebuild from nothing. A Xanthan site is text files in a repository you control, and moving it to another host means moving the files.

**It costs nothing.** GitHub Pages hosts Xanthan sites free. Wix and Squarespace charge every month ($16-$40) to remove ads, use your own domain, or let a second person edit. StoryMaps needs an ArcGIS subscription, usually your institution's, which ties your work to a campus account you will lose when you change jobs or graduate.

**Other people can work on it.** Commercial platforms charge extra for team plans, and most assume a single author. GitHub's collaboration tools are free, and they are the ones working programmers use. Students, colleagues, and contributors can all work on the site, and its history shows who wrote what.

**What you learn carries over.** Wix teaches you Wix. StoryMaps teaches you StoryMaps. With Xanthan you pick up Markdown, some HTML and CSS, and how a site gets published, all of which apply to the next thing you build.

**It will still be there.** Platforms change their prices, retire features, and now and then vanish (GeoCities, Google Sites Classic). HTML, CSS, and Markdown have worked for decades. GitHub is a company too, and could change its terms. If it does, the same files publish from another host; nothing has to be rebuilt. [What if GitHub goes away?](#what-if-github-goes-away) says how to keep a copy and where a site can go.

**What it costs you.** Time, at the start: about fifteen minutes to get a site online, then an hour or two finding your way around. There is also no drag-and-drop editor. You type, and then you look.

A commercial platform is the better choice if you need a site this week, won't be maintaining it for long, never expect to move it, and don't mind the monthly fee (or someone else is paying it). Xanthan is the better choice if you want to own what you make, expect to keep working on it, and can spare a few hours at the start.

---

### How does this compare to WordPress?

WordPress is what many campuses offer, and it is good at a great deal: a visual editor, a plugin for nearly everything, comments, forms, user accounts. If you need those, or if someone else looks after the installation for you, it may be the right choice.

The difference lies in what happens when a reader arrives. A WordPress site is a program. On each visit it looks up your words in a database and assembles the page on the spot. A Xanthan site is assembled once, each time you save a change, and what gets published is the finished pages. Nothing runs when a reader arrives.

Think of a performance and a printed book. A performance needs the company to turn up every night. A book, once printed, goes on being a book.

**Why that matters:**

- **Upkeep.** WordPress, its theme, and its plugins all need regular updates. Skip them for long enough and the site stops looking right, stops working, or becomes an easy target. A Xanthan site has no updates to run, so a class project or an exhibit can be left alone for years and still look the way you left it.
- **Who it depends on.** A WordPress site needs a caretaker for as long as it is online: you, your campus IT office, or a hosting company you pay. When that arrangement ends, the site usually goes with it. A Xanthan site needs only a place to put its files.
- **Moving.** Moving a WordPress site means moving its database, theme, and plugins together and hoping they still agree with each other. A Xanthan site is a folder. Copy it.

The same goes for Omeka, Drupal, and anything else that keeps your pages in a database.

**The tradeoff:** Xanthan has no dashboard and no visual editor; you write in text files. And anything that needs a program running behind the page (reader comments, logins, forms that store what people submit) is beyond what a site like this does on its own. If those are central to your project, WordPress is the better tool.

---

### How does this compare to ESRI StoryMaps?

StoryMaps is a mature commercial product with a drag-and-drop editor, ArcGIS maps and data layers built right in, and years of polish. Xanthan's ScrollStories are simpler, and making one means editing text files rather than clicking through an interface.

StoryMaps is easier, and Xanthan gives you more say. Which matters more depends on the story: a one-off you will soon move on from, or something you mean to keep, revise, and hand to other people.

**What the convenience costs.** StoryMaps is usually picked by default, without being compared to anything, so here is the comparison. Your story sits on ESRI's servers, in ESRI's format, for as long as ESRI supports it and your institution pays. You can't export it and host it elsewhere, and whoever takes over the project won't have your account. A ScrollStory is a folder of text files, and it is yours. The same is true of any commercial platform, as [the answer above](#why-not-use-a-commercial-platform) sets out. The rest of this answer is about what each tool can do.

**What StoryMaps does better:**

- **Visual editing.** You see your story as you build it. Xanthan asks you to edit text files then preview the result.
- **Maps and spatial data.** StoryMaps integrates ArcGIS directly—layers, geocoding, spatial analysis, hosted feature services. Nothing in Xanthan matches that. If maps *are* your argument, StoryMaps is better.
- **Data visualization.** Charts, tables, and interactive graphics come ready-made. In Xanthan you build those yourself.
- **It works out of the box.** Sensible defaults, no setup, institutional support if your campus already has ArcGIS.

**What Xanthan does better:**

- **You can change anything.** A closed editor gives you the layouts ESRI decided to build. A ScrollStory is a web page, so whatever a web page can do is available: your own typography and pacing, a custom map, a chart library, a component nobody has thought of yet. An AI assistant puts a good deal of that within reach before you have learned to code.
- **It lives in your site.** A ScrollStory is a page like any other in a Xanthan site, with the same menu and design as the pages around it. A StoryMap is somewhere else that you link to.
- **Many hands on the same story.** Students and colleagues can draft in parallel, propose changes, and see exactly who wrote what. StoryMaps assumes one owner/author.
- **It moves and it keeps.** Plain HTML and CSS will display decades from now on any host, and the files go wherever you go.

**About the learning curve.** Xanthan asks more of you at the start, and there's no pretending otherwise. What you learn isn't particular to Xanthan, though. Time spent on StoryMaps teaches you StoryMaps. Time spent here teaches you how web pages are put together, which is useful well beyond this one site.

The [ScrollStory examples](../scrollstories/) show what is possible today: text that appears and fades as you scroll, images that hold still while the words move past, side-scrolling sequences, and before-and-after comparisons.

---

### How does this compare to CollectionBuilder?

CollectionBuilder is an open-source project from the University of Idaho Library for publishing digital collections. You give it a spreadsheet describing your items and a folder of the files themselves, and it builds a site around them: pages for browsing, a map, a timeline, and a page for each item. It is made of the same things Xanthan is (plain files, Jekyll, a free home on GitHub), so what this page says about owning your work and about sites that last is as true of CollectionBuilder as it is of Xanthan.

The two start from different ends. CollectionBuilder starts from the catalog: the spreadsheet is the collection, and the site is a way to look through it. Xanthan starts from the page. Each object has one, with its facts at the top and room underneath to write about it, and the collection is what those pages add up to.

**What CollectionBuilder does better:**

- **Large collections.** It was built for collections in the hundreds and thousands, and its own library runs more than a hundred of them. A Xanthan collection is comfortable up to a few hundred objects.
- **More kinds of item.** An item can be made of several parts, such as the pages of a scrapbook or the two sides of a postcard, and each kind of item has a page designed for it. A Xanthan object page has one picture, and can carry one recording, video or PDF with it.
- **More ways to look across a collection.** A timeline and clouds of subjects and places come ready-made, alongside the map and the browsing pages.
- **Library practice.** Its fields follow the conventions catalogers use, and it has a team, thorough documentation, and years of published collections behind it.

**What Xanthan does better:**

- **Writing about the objects.** Every object's page has room for as much as you want to say, from a paragraph to an essay with its own images and notes. If you keep the facts in a spreadsheet, importing it again updates the facts and leaves the writing alone.
- **A collection inside a larger site.** The objects sit beside essays, scrolling stories, story maps, a course's pages, or your own portfolio, under one menu and one design. An essay can show the objects it discusses and link to their pages.
- **A spreadsheet only if you want one.** Twenty objects can be twenty pages typed by hand, with no sheet anywhere. The sheet is there for when the list gets long, or when a class is filling it in together.
- **Made to be changed.** The design is yours to alter, the object page included. Xanthan also writes down its own conventions for AI assistants, so one can make a change the way the rest of the site is made.

If the collection is the project, say a thousand photographs that need to be findable, CollectionBuilder is the better tool. If the objects are what you are writing about, and the writing matters as much as the catalog, Xanthan is. The [Object Collection starter](https://xanthan-web.github.io/object-collection-template) shows what that looks like.

---


### Technology is always changing. Why spend time on this?
It's a fair worry: web tools seem to be replaced every few years. A site like this is made of the parts that don't get replaced.

A Xanthan site is HTML and CSS with a little JavaScript, and those have been stable for decades. Frameworks built on top of them come and go, but a page written in plain HTML in the 1990s still opens in today's browsers. What you learn here will keep about as well.

There is also very little to go wrong. Most modern websites need several layers of software running in agreement before anything appears. A static site needs a folder of files and somewhere to put it. You edit text files that open in any program on any computer, and the pages can outlast the tool that made them.

And some of what you pick up isn't about technology at all. Arranging information clearly, writing for someone reading on a phone, keeping what a page says separate from how it looks: those habits will be useful whatever comes next.

---

### What if GitHub goes away?

GitHub is a company. It could change its prices or its terms, or close. A Xanthan site can outlast that, because nothing in it is in a format only GitHub can read. Your pages are text files and your images are ordinary image files. Jekyll, the program that turns them into a website, is free and open source, and GitHub is not the only place that runs it.

What you need is a copy of your own. If you only ever edit in the browser, the copy on GitHub is the only one there is.

**Keep a copy of your files.**

1. Open your repository on GitHub
2. Click the green **Code** button
3. Click **Download ZIP**

That file holds every page and image as it stands today. Download a fresh one when you finish a piece of work you care about, and keep it wherever you keep other things you can't afford to lose. If you [work on your own computer](docs/reference/working-locally), you already have a full copy, earlier versions included.

**Keep a copy of the published site.** The Internet Archive's [Wayback Machine](https://web.archive.org/save) saves a public page the way readers see it. Give it your site's address. It saves one page at a time, so start with the home page and the pages that matter most.

**If you ever have to move.** Other hosts build Jekyll sites too: GitLab Pages, Netlify, and Cloudflare Pages are three. Your own computer can build one as well, and the result is a folder of finished pages that any web server can host. Your pages, images, and design go across as they are. The work is in setting up the new host. The one thing that stays behind is the `github.io` address, which belongs to GitHub. A domain name you have registered yourself moves with you.

---


### Why build a personal website?
You may reasonably wonder whether you need one, with Academia.edu, LinkedIn, and a department profile page already asking to be kept up to date.

The case for a site of your own is that it is the one you control. Academia.edu, Medium, and LinkedIn can change their rules, close, or lock you out, and a department page goes when you do. Your own site stays. It can be the place all the others point to: your projects, your writing, your CV, and how to reach you, at one address.

You also decide how the work looks. A project can be shown as what it is, an essay with its images or a map with its sources, and not as whatever fits a profile template.

And you will learn something about how the web works by keeping it, which is no bad thing to know.

[Getting Started](docs/getting-started/) takes about fifteen minutes.

---



### Where did Xanthan come from?

Xanthan grew out of classroom experiments, not any particular intention.

It started with a pragmatic question from an early [Fred Gibbs](https://fredgibbs.net) historiography course: how could students share pre-class reflections easily with each other outside a LMS that was about to be retired? A GitHub repository was the experiment.

The student response was the surprise. Students loved the openness, the way we could engage with their reflections in class. They wanted to use it for their final projects. And then they wanted a website to collect and showcase their essays, just like for daily assignments. 

Each semester, and new courses, led to new challenges, solutions, failures, improvements. After a little while, there was a bona fide---albeit rough---framework. It just needed a name that helped bring everything together. Like the gum.

---



### Why is Xanthan open source?
Because the people who use it know things its author doesn't. When someone solves a layout problem, adds a component, or rewrites an instruction that confused them, everyone who uses Xanthan gets the improvement. Kept inside one institution or one company, the same fix would help one person.

It also suits the work. Public history is in the business of making knowledge available and building things other people can use, and it would be odd to do that with tools nobody is allowed to look inside.

---

### Can I request a feature or report a bug?
Yes, please. Xanthan keeps a public list of problems and requests, which GitHub calls an issue tracker. Questions are welcome there too.

1. Go to the [Xanthan repository on GitHub](https://github.com/xanthan-web/xanthan-web.github.io)
2. Click the **Issues** tab
3. Click the green **New issue** button
4. Say what happened, or what you would like

A useful report has a title that names the problem ("Menu doesn't open on a phone" beats "Bug"), the steps that led to it, what you expected, and what you got instead. A screenshot or a link to your repository helps. It is hard to write too much. Have a look through the existing issues first, in case someone got there before you.

---

### How can I contribute to Xanthan?

In whatever way suits you. None of these needs permission first.

**Report a problem or suggest something.** Open an issue in the [issue tracker](https://github.com/xanthan-web/xanthan-web.github.io/issues). A clear description and an example make it much easier to act on.

**Fix the documentation.** If a guide confused you, it will confuse the next person. Typos count. Describe the problem in an issue, or propose the change yourself with a pull request.

**Show what you built.** A real site tells other people what is possible better than any demo of ours. Tell us about it in the issue tracker.

**Write code.** If you know Jekyll, CSS, or JavaScript, pull requests that fix bugs or add features are welcome. The issues page is the place to find something to start on.

**Tell someone.** A colleague or a student who could use a site of their own. Every new user finds something we missed.

The [contributing guide](https://github.com/xanthan-web/xanthan-web.github.io/blob/main/CONTRIBUTING.md) has the details.

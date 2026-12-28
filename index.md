---
title: Xanthan — Websites for Digital Humanities
layout: default
date: 2026-01-01
summary: Websites for scholars, instructors, and students, made of text files you can read and keep. Free to host, and built to be left alone.
opening:
  title: "Academic websites that you control with simple text files."
  lead: "Xanthan gives your research, a class, or a collection a website of its own. You start from a working site and change it until it is yours."
  text: |
    Your pages are text files you can read and keep, and they are built to be edited two ways. Write in them yourself, or ask an AI assistant to handle the layout while you decide what the page should say. You can start a page one way and finish it the other.

    Text files also last: a Xanthan site has no updates to run, so a class project or an exhibit left alone for ten years should still look the way you left it.
  intro-image-path: "/assets/images/site/xanthan-gum.png"
  intro-alt-text: "A wooden bowl of xanthan gum powder with a black measuring scoop."
  intro-caption: |
    The other xanthan. A pinch of it keeps salad dressing from separating and gives gluten-free bread a reason to hold together. Ours does the same job for text, images, and argument, with a similarly long shelf life.

    [Photo: Mhgunning · CC0](https://commons.wikimedia.org/wiki/File:Xanthan_gum.png)
  story-heading: "Reading a campus"
  story-text: "Buildings tell one part of a campus's history. This essay follows the paths, gathering places, and everyday journeys that give those buildings meaning."
  image-path: "/assets/images/site/default.jpg"
  alt-text: "Aerial photograph of campus buildings, roads, and open ground."
  caption: "An aerial view makes the campus's paths and open spaces visible."
  quote-text: "Buildings tell one part of a campus's history."
  note-title: "Reading the photograph"
  note-text: "An aerial photograph shows routes and buildings, but leaves out the voices of people who used them. Read the view alongside oral histories and other accounts."
  section-heading: "Paths and gathering places"
  section-text: "Tracing the paths between buildings brings everyday journeys into view. The spaces between landmarks become part of the story."
reasons:
  - title: "You own your content"
    text: "Your site is text files in a repository you control. Take it between institutions; keep it after the grant ends. Hosting on GitHub Pages is free, with no ads and no subscription---and if that ever changes, the same files move to another host."
  - title: "Built to last"
    text: "A WordPress or Omeka site is a program: on each visit it pulls your words from a database and builds the page on the spot. That program needs updating for as long as the site is online. A Xanthan site is built once, each time you change it, and published as finished pages. Nothing runs behind them, so there is far less to look after, and only when you make a change."
  - title: "You can read and edit every page directly"
    text: "A Xanthan page is a text file: your sentences, plus a few plainly named lines that place a figure or a gallery. Nothing lives in a database or an admin panel. Hand the technical parts to an AI assistant, and what comes back is still a page you can open and change yourself."
  - title: "Built for collaboration"
    text: "Your site is a folder of plain documents. A colleague can fix a typo, a student can add an essay, and you can hand the whole thing to whoever comes next. Nobody has to arrive with the same technical confidence."
audiences:
  - title: "Scholars who want readers"
    text: "An article behind a paywall reaches the people who already have a login. A research portfolio, an illustrated essay, or an argument made with maps can reach everyone else, on a site that belongs to you."
  - title: "Instructors with a class project"
    text: "Students write for the public instead of for a submission folder. The class builds one site around a shared subject, a local history archive or a themed collection, and learns how the web works in the course of making it. The site is still there when the semester is over."
  - title: "Students starting out"
    text: "One address for your research, teaching, and projects, which stays yours after you graduate and the campus login stops working."
---

{% include layout/editorial-demo.html
  part="opening"
  id="opening"
  heading=page.opening.title
  lead=page.opening.lead
  intro=page.opening.text
  intro-image-path=page.opening.intro-image-path
  intro-alt-text=page.opening.intro-alt-text
  intro-caption=page.opening.intro-caption
  intro-link-url="#editorial-demo"
  intro-link-label="See a page and the text behind it ↓"
%}

{% include layout/section.html style="cool" width="wide" %}

## Why Xanthan?
{: .kicker}

{: .statement}
Digital humanities work should be as open in its process as in its product.

It is hard to be open about a process that happens inside someone else's platform, and it shouldn't take a computer science degree to avoid one.

{% include layout/feature-grid.html features=page.reasons style="panels" %}

{: .link-callout}
[See more in our FAQs →](faqs#why-not-use-a-commercial-platform){: .btn-secondary}

{% include layout/section-end.html %}

{% include images/jumbotron.html
  image-path="/assets/images/site/scaffolding-hand.png"
  fade-start="50%"
  fade-end="100%"
  text-shadow=false
  width="wide"
  bg-color="var(--bg-page)"
  text="

## Built for AI collaboration
An author doesn't set their own type. They say what they want and read the proofs. An AI assistant lets you work on your site the same way, so your hours go to the argument and the sources instead of the layout code.

> Put the photograph beside the opening paragraph, keep its caption, and leave the rest of the page as it is.

That request works because a Xanthan page is made of named parts: a figure with its caption, a pull quote, a gallery. Each has a defined job and documented options. The assistant changes one part, and you can read what it changed.

You are still the editor. You judge the result, ask for revisions, and decide what serves the argument. The code is there to read whenever you're curious, and it can wait until you are.

[See our AI guide →](docs/using-ai/){: .btn-secondary}
"
%}

{% include layout/editorial-demo.html
  part="demo"
  demo-heading="A quick demo"
  demo-intro="Each example shows a short sample page and the text behind it. Choose one of the four, then change a heading or a few words and watch the page follow."
  story-heading=page.opening.story-heading
  story-text=page.opening.story-text
  image-path=page.opening.image-path
  alt-text=page.opening.alt-text
  caption=page.opening.caption
  quote-text=page.opening.quote-text
  note-title=page.opening.note-title
  note-text=page.opening.note-text
  section-heading=page.opening.section-heading
  section-text=page.opening.section-text
  primary-url="/docs/getting-started/templates"
  secondary-url="/docs/getting-started/gallery"
%}

{% include layout/section.html style="alt" width="wide" %}

{% assign featured_sites = site.data.gallery | where: "featured", true %}
{% include nav/gallery-grid.html
  items=featured_sites
  heading="What can you build?"
  intro="A course archive, an oral history collection, a digital exhibit, a scrolling narrative, a mapped directory, an annual report. Each of these is a real Xanthan site, and each is plain text underneath."
  variant="uniform"
  class="gallery-grid--wide gallery-grid--strip"
  min-width="240px"
  gap="var(--spacing-md)"
  show-summary=true
%}

{% include layout/section-end.html %}

{% include layout/section.html style="plain" width="wide" %}

## Who is Xanthan for?

{% include layout/feature-grid.html features=page.audiences columns=3 %}

{% include layout/section-end.html %}

{% include layout/section.html style="cool" width="wide" %}

## Easier done than said.

{% capture closing_text %}
This is one of those things that takes longer to describe than to do. The guides run long because every step is written out---you shouldn't have to work anything out on your own, or guess what a page means by "commit."

The doing is short. Make a site from one of the starting points, change a line of text, watch it go live. Fifteen minutes of that will teach you more about how this works than any paragraph here can.

[Choose a starter site →](docs/getting-started/templates){: .btn-primary}
{% endcapture %}

{% include images/figure-wrap.html
  image-path="/assets/images/gallery/portfolio-screenshot.png"
  image-position="right"
  image-width="42%"
  alt-text="The example portfolio site: a drawn portrait beside a name and a short biography, with links to research, teaching, and a CV across the top."
  caption="The example portfolio, made from the Portfolio starter site."
  text=closing_text
%}

{% include layout/section-end.html %}

---
title: Typography
layout: default
date: 2019-04-23
---

{% include nav/scrollspy-toc.html %}

# Typography

Typography tells readers how a page is organized before they have read a word of it. Heading sizes show which topics are major and which are subsections, so a reader can scan for the part they need. Line length and spacing decide whether reading is comfortable: a line much over 75 characters tires the eye, and cramped text looks like work. Blockquotes and pull quotes break up a long stretch of text and point to the passages that matter most.

Each section below gives the code (in a green box) and then the same thing as it appears on a page. For captions and image-related typography, see the [image guide](images).

---

## Headings
It's useful to divide even small pages into clear sections with informative section headings. Longer pages may need several levels of headings. You make a heading by putting the `#` character in front of it. A single `#` is the largest, for top-level headings, `##` gives you a slightly smaller heading, and so on. The code in the box below produces the headers and text just below it.

``` markdown
## Second-level heading
You can see the font size is a little smaller than the top-level heading at the top of the page.

### Third-level heading
And this one is a little smaller...

#### Fourth-level heading
Etc...

```


## Second-level heading
You can see the font size is a little smaller than the top-level heading at the top of the page.

### Third-level heading
And this one is a little smaller...

#### Fourth-level heading
Etc...



---

## Editorial Rhythm

Most pages need rhythm more than they need fancy typography: a strong opening, clear transitions, and the occasional signal that this part matters. Xanthan includes a few CSS classes for that work. They are ordinary Markdown/HTML classes, not includes, so there is no new component syntax to learn.

### Lede paragraph

Use a lede for the opening paragraph of an essay, homepage section, or project description. It gives the first paragraph more presence without changing the whole page.

```markdown
{: .lede}
This project asks what public history looks like when students write for readers beyond the classroom.
```

{: .lede}
This project asks what public history looks like when students write for readers beyond the classroom.

### Section intro

Use a section intro after a heading when you want to frame what follows. It is quieter than a lede, but more deliberate than a normal paragraph.

```markdown
## Collaborative Work

{: .section-intro}
These pages show how a class project can become a shared public archive rather than a stack of isolated assignments.
```

{: .section-intro}
These pages show how a class project can become a shared public archive rather than a stack of isolated assignments.

### Statement

Use a statement when a section turns on one sentence. It sets that sentence large, in the serif, and leaves the explaining to the paragraph after it. Put `{: .kicker}` under the heading above: the heading shrinks to a small label, so the two are not competing for the same attention.

```markdown
## Why this project
{: .kicker}

{: .statement}
A class archive should outlast the semester that made it.

Most course websites disappear with the course account. This one is a folder of text files the department can keep.
```

{: .kicker}
Why this project

{: .statement}
A class archive should outlast the semester that made it.

Most course websites disappear with the course account. This one is a folder of text files the department can keep.

Keep it to one sentence, and to one statement in a section. Inside a tinted band it takes the band's heading color.

### Field note or evidence note

Use a field note for contextual asides, source notes, or editorial explanations that should stay close to the argument.

```markdown
{: .field-note}
This image comes from a student-built archive. The caption should explain what the reader can learn from it, not just identify what it shows.
```

{: .field-note}
This image comes from a student-built archive. The caption should explain what the reader can learn from it, not just identify what it shows.

### Metadata strip

Use a metadata strip when the page needs compact context: course, author, date, project type, or status.

```markdown
{: .metadata-strip}
Course: HIST 300 | Project type: Collaborative archive | Status: In progress
```

{: .metadata-strip}
Course: HIST 300 | Project type: Collaborative archive | Status: In progress

### Feature band

Use a feature band when a section deserves a stronger visual break. It is useful for major claims, calls to action, or a short cluster of links. Because it is a wrapper, write it with HTML and keep the content inside simple Markdown or HTML.

```html
<div class="feature-band">
  <h2>A Stronger Section</h2>
  <p>This band creates a deliberate pause without adding ornament or a new component.</p>
</div>
```

{::nomarkdown}
<div class="feature-band">
  <h2>A Stronger Section</h2>
  <p>This band creates a deliberate pause without adding ornament or a new component.</p>
</div>
{:/nomarkdown}

Use these sparingly. A page wants a few of them, and readers stop noticing once every paragraph has one.

---


## Pull Quotes
Pull quotes highlight a key passage from your text: a memorable phrase, a central argument, a line worth making the reader pause on. They are editorial callouts, not source quotations. Place them between paragraphs for visual emphasis.

```
{%raw%}{% include typography/pullquote.html
  text="Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Fusce id purus."
%}{%endraw%}
```

{% include typography/pullquote.html
  text="Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Fusce id purus."
%}

The pull quote appears centered at 70% width between your paragraphs. Content before and after it flows normally at full width.


## Block Quotes
Use blockquotes for quoted material from another source. Xanthan does not need an include for this. Markdown already gives you the right HTML element: start the line with a greater-than sign.

```
> Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Fusce id purus. Ut varius tincidunt libero. Phasellus dolor. Maecenas vestibulum mollis diam. Pellentesque ut neque.
```

Here is some regular text in the flow of the page.

> Here is my very interesting quote. Vestibulum ante ipsum primis in faucibus orci luctus et ultrices posuere cubilia Curae; Fusce id purus. Ut varius tincidunt libero. Phasellus dolor. Maecenas vestibulum mollis diam. Pellentesque ut neque.

And back to the regular text.

To change how blockquotes look across the site, put a `blockquote` rule in your own [theme file](themes). It applies to every Markdown blockquote:

```css
blockquote {
  max-width: 80%;
  margin: var(--spacing-sm) auto;
  padding: var(--spacing-xs);
  border-left: 4px solid var(--text-muted);
}
```

---


## Panels That Open

A long list of sources, a transcript, or a note on method can sit in a panel that the reader opens. The page stays short, and the material is there for anyone who wants it.

{% include layout/expandable.html title="Sources for this page" %}

- *Albuquerque Journal*, 3 May 1912.
- Census of the United States, 1910, Bernalillo County.
- Interview with the owner's granddaughter, 14 June 2025.

{% include layout/expandable-end.html %}

```markdown
{% raw %}{% include layout/expandable.html title="Sources for this page" %}

- *Albuquerque Journal*, 3 May 1912.
- Census of the United States, 1910, Bernalillo County.
- Interview with the owner's granddaughter, 14 June 2025.

{% include layout/expandable-end.html %}{% endraw %}
```

Write whatever Markdown you like between the two lines, and don't forget the second one. A footnote suits a single source; a panel suits a whole list.

---

## Footnotes

You know what footnotes are for. In Xanthan one appears as a numbered button[^example] that opens the note in a popup, so nobody has to scroll to the bottom of the page and find their way back.

[^example]: Like this. Click any footnote number to see the citation in a popup. Click again to close it.

Use them for source citations and bibliographic references, for context that would interrupt the sentence, for explanatory asides, and for cross-references to other sections.

### How to Create Footnotes

A footnote takes two steps:

**Step 1:** Place a footnote reference where you want the numbered button to appear. Use the format `[^identifier]` where `identifier` is a unique name (like `source1`, `smith2020`, or `methodology-note`).

```markdown
Academic research shows significant effects.[^smith2020]
```

**Step 2:** Define the footnote content anywhere in your document (typically at the end of a section or the full document). Use the same identifier with a colon and your note text:

```markdown
[^smith2020]: Smith, J. (2020). "Research Methods in Digital Humanities." _Journal of DH_, 15(2), 45-67.
```

### Complete Example

```markdown
The study examined three primary sources[^sources] and found compelling evidence.[^results]

Later analysis confirmed these findings.[^confirmation]

[^sources]: Letters from the National Archives (1891-1895), Census records (1890, 1900), and contemporary newspaper accounts from the _Daily Tribune_.

[^results]: Success rates increased 47% compared to the control group (p < 0.01).

[^confirmation]: See Johnson (2019) for independent verification of these results.
```

The study examined three primary sources[^sources] and found compelling evidence.[^results]

Later analysis confirmed these findings.[^confirmation]

[^sources]: Letters from the National Archives (1891-1895), Census records (1890, 1900), and contemporary newspaper accounts from the _Daily Tribune_.

[^results]: Success rates increased 47% compared to the control group (p < 0.01).

[^confirmation]: See Johnson (2019) for independent verification of these results.

The numbers are assigned for you and update when you add or move a note, so the order you write the notes in does not matter. You can define them anywhere in the document. Readers click a number to see its note, and the popup leaves them where they were on the page.

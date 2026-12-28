---
title: Collections from a Spreadsheet
layout: default
date: 2026-12-26
summary: A Google Sheet or a CSV file is the quick way to make a page for every object. The site keeps its own copy of everything the sheet points to.
---

{% include nav/scrollspy-toc.html %}

# Collections from a Spreadsheet

A spreadsheet is the quick way to make a collection's pages. If your objects are rows in a Google Sheet, or soon will be, the import reads the sheet and writes a page for every row, with the picture, the title and the facts set out at the top and room underneath for you to write.

The [Object Collection starter](https://xanthan-web.github.io/object-collection-template) is set up for this and ships with a sample sheet of twenty-five objects. Any Xanthan site can do it; [the last section](#on-a-site-that-did-not-start-as-a-collection) says what to add.

---

## How the sheet and the site fit together

The sheet is a fast way to make pages, and that is all it is asked to do. When you run the import, it reads the sheet once and saves what it finds as ordinary files in your site: a page for each row, a copy of every picture, recording and PDF the sheet links to, and a copy of the rows themselves as `collection.csv`. Then it stops. Nothing watches the sheet afterwards.

From that point the site is self-contained. It is built from the files in your repository and nothing else. It does not read the sheet when it builds, and nothing a reader sees is fetched from the sheet. You can stop sharing the sheet, delete it, or lose the account it lived in, and the site will be exactly as it was.

There is one exception, and it is yours to choose: a video given as a YouTube or Vimeo link stays on YouTube or Vimeo, because that is where it plays from.

After the first import there are two ways to carry on, and both are fine.

- **Keep using the sheet.** Correct a date there, or add a row, and import again. The facts on the pages are brought up to date and your writing is left alone.
- **Leave the sheet behind.** The pages are ordinary Xanthan pages. Edit their facts by hand from now on and never import again.

Choose one for any given fact. An import puts back whatever the sheet says, so a date corrected on the page and not in the sheet lasts only until the next import.

---

## Set up the sheet

The first row holds the column headings. Every row after it is one object. A title is the only thing a row must have.

The quickest start is the sample: `collection.csv`, at the top of the Object Collection starter. Open it in Google Sheets with **File → Import → Upload**, or in Excel, and replace its rows with your own. Delete the columns you have no use for and add any you need.

### Columns the import understands

Capital letters, spaces and underscores make no difference to a heading: `Date Made`, `date_made` and `date-made` are the same column.

| Heading | Also answers to | What it becomes |
|---------|-----------------|-----------------|
| **Title** | Name | The object's name. Required |
| **ID** | Slug, Object ID | The name of the object's folder, and so the end of its web address. Lowercase words joined by hyphens. Without it the name is made from the title |
| **Summary** | Caption, Blurb | A sentence under the title, also shown on tiles and in search results |
| **Description** | Label, About | A longer text, printed above your own writing. Blank lines make paragraphs. When there is no Summary, the opening of this is used as one |
| **Type** | Category, Kind, Classification | What sort of thing it is: bowl, photograph, letter |
| **Date** | Date made, Created | The date as you would put it on a label: `ca. 1890`, `4th century` |
| **Year** | Sort year | A plain number for sorting: `1890`, or `-300` for 300 BCE. Left out, the import reads one from Date where it can |
| **Maker** | Artist, Creator, Photographer | Who made it |
| **Place** | Location, Origin | Where it is from, in words |
| **Latitude** | Lat | A plain number such as `35.0844`. With Longitude, it puts the object on the map |
| **Longitude** | Lng, Lon | The other half, such as `-106.6504` |
| **Coordinates** | Geo | Both numbers in one cell, latitude first: `35.0844, -106.6504`. Use this or the two columns above |
| **Medium** | Materials, Format, Technique | What it is made of |
| **Dimensions** | Size, Measurements | How big it is |
| **Held by** | Collection, Repository, Institution | Who has it |
| **Accession** | Accession number, Call number, Catalog number | Its number where it is held |
| **Link** | URL, Record | The web address of its record at the place that holds it |
| **Tags** | Subjects, Keywords, Themes | Separate them with semicolons. Commas work too, unless a tag has a comma in it |
| **Image** | Picture, Photo, Filename | The object's picture. See [Pictures](#pictures) |
| **Alt text** | Alt | What the picture shows, for readers who cannot see it |
| **Credit** | Rights, Credit line | A line under the picture: whose image it is, and on what terms |
| **Media** | Recording, Audio, Video, Document | A sound file, a video or a PDF to go with the object. See [Sound, video and documents](#sound-video-and-documents) |
| **Media caption** | | A line under the player |
| **Author** | Entry by | Who wrote the entry |
| **Position** | Order | A number. Fixes the object's place in the picture grid |
| **Published** | Show | `no` keeps the object off the site without deleting its row |

An **ID** column is worth the minute it takes. With one, you can reword a title later and the page keeps its address. It also lets two objects share a title, which happens sooner than you would think: the sample collection has two called *Bowl with Dragons*.

### Columns of your own

Any other column becomes a fact on the object's page, under the heading you gave it. Head a column *Provenance* and every object with something in that cell gains a Provenance line, with nothing to set up first. A heading typed all in small letters is given a capital on the page, so `source` is printed as Source.

### Columns that stay private

Start a heading with an underscore, as in `_Notes` or `_Insurance value`, and the import ignores the column altogether. It is not printed on any page, and it is left out of the copy of the sheet the site keeps.

Everything else in the sheet is published. The underscore is the thing to remember before you add a column for the donor's home address.

---

## Pictures

The Image column takes a file name or a web address.

**A file name**, such as `bowl.jpg`, means a picture you have uploaded to the site, as a JPEG, PNG, GIF, WebP, AVIF or SVG file. Put the pictures in `assets/images/objects/`; GitHub's **Add file → Upload files** takes up to a hundred in one drag. The import also looks in the object's own folder, at `objects/the-objects-name/images/`.

The name in the sheet has to match the file exactly, capital letters included. `Bowl.JPG` and `bowl.jpg` are different files to the computer that publishes your site, even if yours treats them as one. When the import finds a near miss like that, it says so.

**A web address** that leads to a picture is downloaded into the object's folder the first time the import meets it. After that the site uses its own copy, so it no longer matters whether the address still works. To replace a picture later, delete the copy from the object's `images/` folder and import again.

An object with no picture still gets its page and its row in the table. The picture grid shows a warning in its place until it has one.

The sheet supplies one picture for each object. If an object deserves more, add them to its `images/` folder and place them in your writing with the [image components]({{ site.baseurl }}/docs/reference/images).

Pictures from a camera or a museum download are usually far larger than a web page needs. [Making your images smaller]({{ site.baseurl }}/docs/reference/images#making-your-images-smaller) describes the job that shrinks them.

---

## Sound, video and documents

An object can have one recording, video or PDF as well as its picture. Put it in a **Media** column and it appears on the object's page, under the picture and the facts. The picture is still what stands for the object in the grid, the table and the map, so an oral history wants a portrait, or a photograph of the tape, to go with the recording.

| In the cell | What happens |
|-------------|--------------|
| A file name, such as `interview.mp3` | The file is one you have uploaded: to `assets/media/objects/`, or to the object's own folder at `objects/the-objects-name/media/` |
| The web address of a sound file, a video file or a PDF | It is downloaded into the object's folder the first time the import meets it, as pictures are. After that the site plays its own copy |
| A link to a video on YouTube or Vimeo | The page shows it in that service's player. The video stays where it is |
{: .auto-table}

Sound can be MP3, M4A, WAV or OGG. Video can be MP4 or WebM. A document is a PDF, which the page offers as a button to open. A `.mov` file from a phone or a Mac needs exporting as MP4 first, because most browsers will not play it.

Keep an eye on size. The import will not download a file larger than 50 MB, and GitHub refuses any file over 100 MB however it arrives. Recordings and scanned documents are usually well under that. Video usually is not, which is the reason to put a long film on YouTube or Vimeo and give the sheet its link.

A recording says nothing to a reader who cannot hear it, or to the site's search. The page's own writing is the place for a transcript or a summary of what is said.

The sheet supplies one item for each object. For more, or for a recording in the middle of an essay, use the [Media Player]({{ site.baseurl }}/docs/reference/component-library#media-player) in your writing.

---

## Run the import

First tell the site where the sheet is. There are two ways.

**A Google Sheet.** In the sheet, click **Share**, and under **General access** choose **Anyone with the link**, as a **Viewer**. The import needs that only while it runs; you can switch it back to **Restricted** afterwards and the site will not notice. Copy the link from the browser's address bar and paste it into `_config.yml`:

```yaml
collection_sheet: https://docs.google.com/spreadsheets/d/your-sheets-long-id/edit
```

**A file.** Save the sheet as CSV and put it at the top of your site as `collection.csv`, leaving `collection_sheet` empty. From Excel, choose **CSV UTF-8** when saving, which keeps accented letters intact. With this route nothing is hidden: the file is in your repository, underscore columns and all.

Then make the pages:

1. Go to the **Actions** tab of your repository on GitHub
2. Choose **Import Collection** in the left-hand list
3. Click **Run workflow**, and check the settings:

| Setting | What it means |
|---------|---------------|
| **Link to the sheet** | Leave it empty to use the link in `_config.yml`. A link typed here is used for this run only |
| **Actually change the files** | Leave this **unticked** the first time |
| **Also remove pages whose rows are gone** | See [Rows that go away](#rows-that-go-away) |

4. Click the green **Run workflow** button

The first run changes nothing. Its summary lists the pages it would make and the ones it would update, and then anything in the sheet it could not make sense of: a row with no title, two rows with the same ID, a latitude that is off the globe, a picture it could not find. Each line names the row, so you know where to look.

When the list looks right, run it again with **Actually change the files** ticked. It commits the pages and pictures for you, and your site rebuilds a minute or two later.

Changing the sheet does not change the site until you run the import again.

---

## What the import writes

Each row becomes a folder with one file in it, `objects/the-objects-name/index.md`. The top of the file looks like this:

```yaml
---
# From the collection sheet. Change these in the sheet: the next import rewrites them.
title: Planispheric Astrolabe
object-date: dated 1065 AH/1654–55 CE
year: 1654
placename: Mashhad, Iran
geo: [36.2972, 59.6067]
medium: Brass and steel; cast and hammered, pierced and engraved
thumbnail: images/DP170383.jpg
# Yours. The import leaves everything from here down alone, and all your writing below.
layout: record
---
```

The two lines beginning with `#` divide the file. Above the second one are the sheet's facts, which the import replaces every time. Below it is yours: the `layout` line, any front matter you add, and everything after the closing `---`, which is where you write.

{% include typography/alert.html
class="info"
title="While you are still importing, correct facts in the sheet"
text="A fact edited on the page lasts until the next import, which puts back whatever the sheet says. If you have left the sheet behind, the page is the place to change it."
%}

### Rows that change

Change a cell and import again, and the page is updated. Whole columns work the same way: delete one and that fact leaves every page, add one and it appears on them. Import the same sheet twice and the second run reports that every page is already up to date.

### Rows that go away

When a row is deleted from the sheet, its page stays where it is, and the import's report lists it. Nothing is removed unless you ask.

Tick **Also remove pages whose rows are gone** and the import deletes those pages, with one exception: a page that has writing on it is never deleted for you. It is listed, and you can delete its folder yourself if you mean it.

### Pages you wrote by hand

A page made by hand, with no row in the sheet, is not the import's business, and it leaves it alone. A collection can have both kinds.

If you add a row whose ID matches the folder name of a page you already wrote, the import joins them. The facts that the sheet supplies replace the ones typed on the page; your writing, your layout and any other front matter stay as they were.

---

## Showing the collection

The pages the import makes are ordinary Xanthan pages, so everything that lists pages can list them.

- **Each object's page** uses `layout: record`, which builds the picture, the title and the list of facts from the front matter, then links to the previous and next object.
- **A grid of pictures** comes from the [Gallery Grid]({{ site.baseurl }}/docs/reference/component-library#gallery-grid).
- **A table that sorts and filters** comes from the [Collection Table]({{ site.baseurl }}/docs/reference/component-library#collection-table).
- **A map** of the objects with coordinates comes from the [Interactive Map]({{ site.baseurl }}/docs/reference/component-library#interactive-map).
- **Tags** work as they do everywhere else. See [Using Tags]({{ site.baseurl }}/docs/reference/tags).

The copy of the sheet that the import keeps, `collection.csv`, is published with the site. Pass it to the Collection Table as `download="/collection.csv"` and readers get a link to the whole collection as data.

---

## The record layout

`layout: record` is what turns front matter into the top of an object's page, and it is not reserved for the import. A page written by hand can use it: type the fields yourself and leave out the two `#` lines. These are the fields it reads.

| Field | What it does |
|-------|--------------|
| `title` | The object's name, and the page's main heading |
| `summary` | A sentence under the title |
| `description` | A longer text printed above the page's own writing; Markdown, any number of paragraphs |
| `thumbnail` | The picture: a path such as `images/bowl.jpg`, or a web address |
| `alt-text` | What the picture shows. Without it, the title is used |
| `image-credit` | A line under the picture; Markdown, so it can hold a link |
| `media` | A sound file, a video file, a PDF, or a YouTube or Vimeo link, shown under the picture and the facts |
| `media-caption` | A line under the player |
| `category` | What sort of thing it is. Listed beside the picture as Type |
| `object-date` | Listed as Date |
| `maker` | Listed as Maker |
| `placename` | Listed as Place |
| `medium` | Listed as Medium |
| `dimensions` | Listed as Dimensions |
| `collection` | Listed as Held by |
| `accession` | Listed as Accession |
| `facts` | Anything else, as a list of `label:` and `value:` pairs. A value that is a web address becomes a link |
| `record-url` | Adds a link to the object's record at the place that holds it |
| `tags` | Printed as links to the tags page, if the site has one |
| `author` | Who wrote the entry |
| `year` | Not printed. The Collection Table sorts its Date column by it |
| `geo` | Not printed. The map places the object by it |

A fact that is missing is left out of the list, so a page with three of them shows three.

The links at the foot of the page go to the previous and next record in the same folder, in order of title, and back to the page that lists the folder if there is one.

---

## How large a collection

The import itself takes a second or two for a thousand rows. What grows is the time your site takes to build, because every object is a page. On a laptop, a sample site with 500 objects built in about half a minute, and one with 1,000 in about a minute and a quarter. GitHub allows a build ten minutes, so a few hundred objects is comfortable and a thousand is near the top of what is sensible.

Thousands of objects whose descriptions change every week are a different job from the one this was made for.

---

## On your own computer

If you preview your site locally, the same import runs from the top folder of the site:

```bash
ruby scripts/import-collection.rb --preview
```

Drop `--preview` to make the changes. Give it a link or a file name to read a different sheet, and `--prune` to remove pages whose rows are gone. `ruby scripts/import-collection.rb --help` lists the rest. It needs nothing beyond the Ruby you already have for Jekyll.

---

## On a site that did not start as a collection

The import and the `record` layout are part of every Xanthan site. To add a collection to a site made from another starter:

1. Put a `collection.csv` at the top of the site, or a `collection_sheet` line in `_config.yml`.
2. Run **Import Collection**. The pages arrive in a folder called `objects/`. To use another name, add `collection_folder: specimens` to `_config.yml` first.
3. Make a page that lists them. This is the whole of one:

```liquid
{% raw %}---
title: Objects
layout: default
---

# Objects

{% include nav/collection-table.html
  folder="objects"
  download="/collection.csv"
  class="collection-table--wide"
%}{% endraw %}
```

4. Add that page to your menu in `_data/nav-top.yml`.

An older site may not have the import yet: look for `scripts/import-collection.rb`. If it is missing, copy these from the [Xanthan repository](https://github.com/xanthan-web/xanthan-web.github.io) into the same places in yours:

- `scripts/import-collection.rb`
- `.github/workflows/import-collection.yml`
- `_layouts/record.html`
- `_includes/nav/collection-table.html` and `_includes/media/player.html`
- `assets/css/collection.css` and `assets/css/media.css`

Then add the two stylesheets to the list in `_includes/html/html-head.html`.

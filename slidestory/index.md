---
title: SlideStory
layout: default
searchable: false
sitemap: false
---

# SlideStory

{: .lede}
Put your pictures in order, say something about each one, and leave with a finished page.

{% include typography/alert.html
  text="**This one is still being tested.** It isn’t on the menus yet, and it will change. The pages it makes are ordinary Xanthan pages, so anything you download will go on working."
%}

Your work stays on this computer until you download it, so download before you close the page.

<noscript><p>SlideStory needs JavaScript. You can write the same file by hand: see <a href="{{ '/docs/scrollstories/start-your-story' | relative_url }}">Start Your Own Story</a>.</p></noscript>

<link rel="stylesheet" href="{{ '/slidestory/slidestory.css' | relative_url }}">
<div class="builder" id="builder" data-template="{{ '/slidestory/template/' | relative_url }}" hidden>

<div class="builder-start">
<label class="btn-primary builder-file">Add pictures<input type="file" id="b-pictures" accept="image/*" multiple></label>
<button type="button" class="btn-secondary" id="b-sample" data-page="{{ '/slidestory/sample/' | relative_url }}">Try it with a sample</button>
<details class="builder-reopen">
<summary>Go back to a story</summary>
<p><strong>From the folder you downloaded.</strong> Choose the story’s folder.</p>
<label class="btn-secondary builder-file">Choose folder<input type="file" id="b-folder" webkitdirectory></label>
<form id="b-page-form">
<label for="b-page"><strong>From a published page.</strong> Give its web address.</label>
<div class="builder-row"><input type="text" id="b-page" inputmode="url" autocomplete="off" spellcheck="false"><button type="submit" class="btn-secondary">Open</button></div>
</form>
</details>
</div>
<p class="builder-message" id="b-message" role="status"></p>

<div class="builder-desk" id="b-desk" hidden>
<div class="builder-story">

<section aria-labelledby="b-opening-heading">
<h2 id="b-opening-heading">The opening</h2>
<div class="builder-fields">
<label>Title<input type="text" data-field="title"></label>
<label>Author<input type="text" data-field="author"></label>
<label>Subtitle <small>(optional)</small><input type="text" data-field="subtitle"></label>
<label>Opening picture<select data-field="header" id="b-header"></select></label>
<label class="builder-wide">Heading before the first scene<input type="text" data-field="heading"></label>
<label class="builder-wide">A sentence or two to begin <small>(optional)</small><textarea data-field="intro" rows="3"></textarea></label>
</div>
</section>

<section aria-labelledby="b-scenes-heading">
<h2 id="b-scenes-heading">The scenes</h2>
<fieldset class="builder-choice"><legend>Between scenes, the pictures</legend>
<label><input type="radio" name="b-move" value="scroll" checked> scroll away</label>
<label><input type="radio" name="b-move" value="fade"> fade into each other</label>
</fieldset>
<ol class="builder-scenes" id="b-scenes"></ol>
</section>

<section aria-labelledby="b-closing-heading">
<h2 id="b-closing-heading">The ending</h2>
<label>Sources, credits, or last words <small>(optional)</small><textarea data-field="closing" rows="5"></textarea></label>
</section>

</div>
<aside class="builder-side" aria-label="Preview, download, and file">
<div class="builder-actions">
<button type="button" class="btn-primary" id="b-preview">Preview</button>
<button type="button" class="btn-secondary" id="b-download">Download the folder</button>
</div>
<div id="b-todo" role="status"></div>
<label>Folder name<input type="text" id="b-name" spellcheck="false" autocomplete="off"></label>
<details class="builder-source" open>
<summary>The file you’re writing</summary>
<pre id="b-source" tabindex="0"></pre>
</details>
</aside>
</div>

<dialog class="builder-dialog" id="b-dialog" aria-label="Preview">
<div class="builder-bar">
<button type="button" data-size="wide" aria-pressed="true">Computer</button>
<button type="button" data-size="phone" aria-pressed="false">Phone</button>
<button type="button" id="b-close">Close preview</button>
</div>
<div class="builder-stage"><iframe id="b-frame" title="Your story"></iframe></div>
</dialog>
</div>

## When you’ve downloaded it

1. Unzip the file. You’ll have a folder with `index.md`, which is your page, and an `images` folder.
2. In your site’s repository, drag the whole folder onto `scrollstories`.
3. Commit and push. After a minute or two your story is at your site’s address, followed by `/scrollstories/` and the folder’s name.

To change something later, edit `index.md` directly or bring the folder back here.

<script src="{{ '/slidestory/slidestory.js' | relative_url }}" defer></script>

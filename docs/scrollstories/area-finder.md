---
title: Area Finder
layout: default
css: area-finder.css
date: 2026-12-29
summary: Draw boxes on a picture to plan a pan-and-zoom tour, preview it, and copy the lines for your page.
---

# Area Finder

{: .lede}
If we were standing in front of a picture together, you would point. This page lets you point: draw a box around each thing you want a reader to see, say what it is, and take away the lines that make a [pan-and-zoom tour]({{ site.baseurl }}/docs/scrollstories/pan-zoom).

Your picture stays on your computer. Nothing is uploaded, and nothing is saved here either, so copy your lines before you leave. Your page will not depend on this one: what you take away is ordinary text that you can change by hand.

<noscript><p>The area finder needs JavaScript. You can still work out the numbers by hand: the notes at the top of <code>_includes/scrollybox/pan-zoom.html</code> explain them.</p></noscript>

<div class="finder" id="finder" hidden>

<div class="finder__open">
<label for="finder-file"><strong>Choose a picture</strong></label>
<input class="form-control" type="file" id="finder-file" accept="image/*">
<button type="button" class="btn-secondary btn-sm" id="finder-sample" data-page="{{ '/docs/scrollstories/pan-zoom' | relative_url }}">Or try it with the map</button>
</div>
<form class="finder__open" id="finder-page-form">
<label for="finder-page"><strong>Or revise a published tour</strong></label>
<input class="form-control finder__address" type="text" id="finder-page" inputmode="url" placeholder="The page’s web address" autocomplete="off" spellcheck="false">
<button type="submit" class="btn-secondary btn-sm">Open</button>
</form>
<details class="finder__paste">
<summary>Or paste the stops from your text file</summary>
<label for="finder-pasted">Everything from <code>tour:</code> to the last stop. The whole file is fine too.</label>
<textarea class="form-control" id="finder-pasted" rows="6" spellcheck="false"></textarea>
<button type="button" class="btn-secondary btn-sm" id="finder-paste">Use these stops</button>
</details>
<div class="finder__stops" id="finder-tours" role="group" aria-label="Tours on that page"></div>
<p class="finder__message" id="finder-message" role="status"></p>

<div class="finder__work" id="finder-work" hidden>

<div class="finder__stops" id="finder-stops" role="group" aria-label="Stops on the tour"></div>

<div class="finder__desk">

<div class="finder__picture">
<div class="finder__modes" role="group" aria-label="What dragging on the picture does">
<button type="button" id="finder-mode-area" aria-pressed="true">Draw the view</button>
<button type="button" id="finder-mode-lit" aria-pressed="false">Draw a highlight</button>
</div>
<p class="finder__hint" id="finder-hint"></p>
<div class="finder__frame" id="finder-frame"><img id="finder-image" alt="Your picture" draggable="false"><div id="finder-boxes"></div></div>
</div>

<div class="finder__form">
<label for="finder-label">Label <small>(optional)</small></label>
<input class="form-control" type="text" id="finder-label" autocomplete="off">
<label for="finder-text">What should readers notice here?</label>
<textarea class="form-control" id="finder-text" rows="5"></textarea>
<label class="finder__check"><input type="checkbox" id="finder-left"> Put the text on the left</label>
<label class="finder__key finder__key--area" for="finder-area">View <small>(left, top, width, height, in percent)</small></label>
<input class="form-control" type="text" id="finder-area" inputmode="decimal" autocomplete="off" spellcheck="false">
<label class="finder__key finder__key--lit" for="finder-lit">Highlight <small>(the same, with commas between spots)</small></label>
<input class="form-control" type="text" id="finder-lit" autocomplete="off" spellcheck="false">
<p class="finder__note" id="finder-second" hidden></p>
<div class="finder__buttons">
<button type="button" class="btn-secondary btn-sm" id="finder-clear">Clear highlight</button>
<button type="button" class="btn-secondary btn-sm" id="finder-earlier">Move earlier</button>
<button type="button" class="btn-secondary btn-sm" id="finder-later">Move later</button>
<button type="button" class="btn-secondary btn-sm" id="finder-remove">Remove stop</button>
</div>
</div>

</div>

<p class="finder__try"><button type="button" class="btn-primary" id="finder-try">Preview the tour ↓</button></p>
<div id="finder-preview"></div>

<h2 id="copy-your-lines">Copy your lines</h2>

<p><strong>1. The stops.</strong> Paste these at the top of your page, just above the second line of dashes. If the page already has a tour, replace its old lines, from <code>tour:</code> to the last stop.</p>
<div class="finder__code"><button type="button" class="btn-secondary btn-sm" data-copy="finder-yaml">Copy</button><pre tabindex="0"><code id="finder-yaml"></code></pre></div>

<label for="finder-alt"><strong>2. The picture.</strong> Describe the whole picture for someone who can’t see it.</label>
<textarea class="form-control" id="finder-alt" rows="2"></textarea>
<p>Put the picture in an <code>images</code> folder next to your page. Then paste this where the tour should appear.</p>
<div class="finder__code"><button type="button" class="btn-secondary btn-sm" data-copy="finder-include">Copy</button><pre tabindex="0"><code id="finder-include"></code></pre></div>

</div>
</div>

## Choosing where to look

Start with the whole picture, so that readers know where they are before you take them anywhere. Leave some room around each detail, since a view that is too tight loses its surroundings.

A highlight grays out everything around it. Use one when there is a lot going on. A view that already shows one thing seldom needs it.

The finder works on one picture at a time. To fade to a second picture partway through, add an `image` line to that stop in your text file, as [Pan and Zoom]({{ site.baseurl }}/docs/scrollstories/pan-zoom#fade-to-a-second-picture) explains. If a stop already has one, the finder keeps it.

<script src="{{ '/assets/js/pan-zoom.js' | relative_url }}" defer></script>
<script src="{{ '/assets/js/area-finder.js' | relative_url }}" defer></script>

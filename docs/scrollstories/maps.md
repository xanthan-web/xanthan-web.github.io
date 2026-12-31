---
title: Maps in a Story
layout: default
date: 2026-12-31
summary: A map stays in view and travels from place to place as the reader scrolls, with a route or a historic map drawn on it.
---

# Maps in a Story

{: .lede}
A journey has distance as well as events, and a paragraph can only tell you so. Put a map in your [ScrollStory]({{ site.baseurl }}/docs/scrollstories/), and it stays on the screen and moves as the reader scrolls, so each passage arrives with its place.

## See it work

These two stops come from an essay on the Old Spanish Trail. A government survey of 1854 lies over a modern map, with the trail drawn across both.

{% include maps/story-map.html
  map-id="trail-stops"
  overlay-image="/assets/images/maps/whipple-1854.webp"
  overlay-bounds="32.45416, -119.73999, 37.10777, -106.34216"
  overlay-alt="Whipple's 1854 survey map, with the routes of the Old Spanish Trail drawn across it"
  overlay-opacity="0.92"
  geojson="/assets/data/old-spanish-trail.geojson"
  basemap="https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png"
  basemap-attribution="&copy; OpenStreetMap contributors"
  attribution="Trail data: National Park Service. Historic map: Whipple survey, 1854."
  center="35.9, -111.5"
  zoom=7
  interactive=false
%}

{% include maps/story-map-panel.html map-id="trail-stops" center="35.9, -111.5" zoom=7 highlight="Armijo Route" panel-align="left" %}
### Let the map carry the journey

A journey has distance as well as events. As you scroll, the map moves from one stretch of the trail to another, keeping the words near the place they describe. The route gives the narrative a shape a paragraph alone cannot show.
{% include maps/story-map-panel-end.html %}

{% capture mojave_passage %}
### Bring the next place into view

The view shifts across the Mojave while the passage continues. A change of scale lets you move from the whole journey to one crossing or settlement. Choose the view that makes your point clearer, and give your reader time to look before moving on.
{% endcapture %}
{% include maps/story-map-panel.html map-id="trail-stops" center="35.3, -116.0" zoom=8 highlight="Mojave Road" panel-align="left" %}
{{ mojave_passage }}
{% include maps/story-map-panel-end.html %}
{% include maps/story-map-end.html %}

{% capture map_passage_source %}{% raw %}{% include maps/story-map-panel.html
  map-id="trail-stops"
  center="35.3, -116.0"
  zoom=8
  highlight="Mojave Road"
  panel-align="left"
%}{% endraw %}
{{ mojave_passage }}
{% raw %}{% include maps/story-map-panel-end.html %}{% endraw %}{% endcapture %}
{% include layout/source-example.html
  source=map_passage_source
  intro="This is one passage from the map above. Its place and scale tell the map where to move. The map image and route are set once, before the passages."
%}

## How to make one

A moving map has three parts: the map, its stops, and a line that closes it. This one needs no files of your own, so you can paste it in and see it work.

```liquid
{% raw %}{% include maps/story-map.html
  map-id="my-journey"
  center="35.4, -106.3"
  zoom=8
  basemap="https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png"
  basemap-opacity="1"
  basemap-attribution="&copy; OpenStreetMap contributors"
%}

{% include maps/story-map-panel.html map-id="my-journey" center="35.687, -105.938" zoom=11 panel-align="left" %}
### Santa Fe
Say what happened here.
{% include maps/story-map-panel-end.html %}

{% include maps/story-map-panel.html map-id="my-journey" center="35.084, -106.651" zoom=11 panel-align="right" %}
### Albuquerque
Then move to the next place.
{% include maps/story-map-panel-end.html %}

{% include maps/story-map-end.html %}{% endraw %}
```

1. **Name the map.** `map-id` can be any short name. Every stop repeats it, so the stop knows which map to move.
2. **Give each stop a place.** `center` is a latitude and a longitude. In Google Maps, right-click a spot and click the two numbers at the top of the menu to copy them. A bigger `zoom` is closer: 6 shows a region, 11 a city, 15 a neighborhood.
3. **Close what you open.** Each stop ends with `story-map-panel-end.html`, and the whole map ends with `story-map-end.html`. If the rest of your page turns up inside the map, one of these is missing.

## Draw a route

A route comes from a GeoJSON file, a common format for places and lines on a map. You can draw one at [geojson.io](https://geojson.io) and save it. Put the file in `assets/data/`, then add a line to the map:

```liquid
{% raw %}  geojson="/assets/data/my-route.geojson"{% endraw %}
```

If a line or a place in the file has a `name`, a stop can pick it out with `highlight="Armijo Route"`. Everything else dims until the reader moves on.

## Lay an old map over a new one

`overlay-image` puts a scanned map on top of the modern one. It needs `overlay-bounds`, the south, west, north, and east edges of the scan, so that it lands in the right place. [Historic Map]({{ site.baseurl }}/docs/reference/component-library#historic-map) explains where to get them. A scan drawn to no particular projection will never line up perfectly, and that may be worth a sentence in your story.

If the old map is what you want to talk about, and not the places on it, try an [ImageStory]({{ site.baseurl }}/docs/scrollstories/pan-zoom). It needs no coordinates at all.

## See a whole one

[The Old Spanish Trail]({{ site.baseurl }}/scrollstories/trail/) follows a mule route from Santa Fe to Los Angeles in five stops.

## What it can’t do

This is a map for telling a story. There are no layers of data to switch on and off, and nothing here will analyze a dataset. If you need those, use a mapping platform such as ArcGIS StoryMaps, and link to it from your page.

The [Component Library]({{ site.baseurl }}/docs/reference/component-library#story-map) lists every setting.

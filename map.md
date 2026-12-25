---
title: Map
layout: default
date: 2025-01-01
---

# Sample Map Page

Xanthan can draw an interactive map with a pin for every page that carries geographic coordinates. It suits a project about places: a travel narrative, a survey of historical sites, anything with a where to it.

A page joins the map by carrying `geo: [lat, lng]` in its front matter, and the popup is built from the rest of that page's front matter — so nothing here is a list anyone maintains by hand. With no opening coordinates given, the map opens on the view that fits everything it found.

{% include nav/map.html
  id="demo-map"
  class="map-wrap--wide"
  height="600px"
%}

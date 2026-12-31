---
title: What's New
layout: default
date: 2027-01-01
summary: What each version of Xanthan added, newest first.
---

# What's New

{: .lede}
The short version of what has changed in Xanthan, newest first. A site you already have stays as it is: new versions reach the starter sites, not yours, unless you [bring one in](docs/reference/site-structure#getting-a-newer-version-of-xanthan).

The Documentation page of a recent site says which version it came from. The [full changelog](https://github.com/xanthan-web/xanthan-web.github.io/blob/main/CHANGELOG.md) has every change, for anyone who maintains a site or its code.

{% for release in site.data.releases %}
---

## Xanthan {{ release.version }}: {{ release.title }}

{: .text-muted}
{% if release.date %}{{ release.date | date: "%B %-d, %Y" }}{% else %}Coming soon{% endif %}

{{ release.summary }}

{% if release.highlights %}{% include layout/feature-grid.html features=release.highlights %}{% endif %}

{% endfor %}

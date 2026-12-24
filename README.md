# Xanthan

A Jekyll + GitHub Pages framework for building academic websites — portfolios, collections of essays or objects, exhibits, and scroll-driven narratives. Free hosting, no coding required to start, built to last.

## Quick Start

Xanthan offers five starter sites. Pick the one closest to what you're building, then click the green "Use this template" button on GitHub to make it your own.

| Starter site | Best for | Links |
|---|---|---|
| **Portfolio** | Personal sites, CVs, research pages | [View](https://xanthan-web.github.io/portfolio-template) · [Use](https://github.com/xanthan-web/portfolio-template) · [Example](https://xanthan-web.github.io/alexandra-ruiz/) |
| **Essay Collection** | Writing by many people around a shared theme; the usual choice for course sites | [View](https://xanthan-web.github.io/class-project-template) · [Use](https://github.com/xanthan-web/class-project-template) · [Example](https://amaranth.unm.edu/campus-history/) |
| **Object Collection** | Collections built around things rather than prose, with a grid, gallery, and map | [View](https://xanthan-web.github.io/object-collection-template) · [Use](https://github.com/xanthan-web/object-collection-template) · [Example](https://amaranth.unm.edu/silk-road/) |
| **Museum Exhibit** | Objects curated into themed rooms, with essays, a timeline, and guided routes | [View](https://xanthan-web.github.io/museum-exhibit-template) · [Use](https://github.com/xanthan-web/museum-exhibit-template) · [Example](https://allisonrlove.github.io/museum-of-energy/) |
| **ScrollStory** | One immersive scrolling narrative | [View](https://xanthan-web.github.io/scrollstory-template) · [Use](https://github.com/xanthan-web/scrollstory-template) · [Example](https://amaranth.unm.edu/studio/name-origins/) |

Not sure which to pick? [The starter site guide explains the differences](https://xanthan-web.github.io/docs/getting-started/templates). All five include the full component library — the difference is just the starting structure.

## Key Features

### A learning environment, not just a tool
Every component includes copy-paste examples with documented parameters. You learn HTML, CSS, Markdown, and Git by building real projects — not by sitting through tutorials. The framework is deliberately transparent: look under the hood and you'll understand what you're looking at.

### Built for AI collaboration
Named CSS variables, modular components with clear parameters, readable file structure — Xanthan is legible to AI assistants. Describe what you want in plain language; the AI handles the implementation. You stay in the editorial role.

### Rich components
- Scroll-driven narratives with fixed background images
- Card layouts for project directories and portfolios
- Image carousels, juxtapose comparisons, interactive maps
- Academic footnotes, pullquotes, blockquotes
- Multiple navigation styles (top, left, profile)

### Easy customization
- CSS custom properties for site-wide color changes in one place
- Theme files for complete visual overhauls
- Flexible navigation configured in a single YAML file

### Free and durable
- Hosted free on GitHub Pages — and the same files publish from any other host
- Built on HTML, CSS, and Markdown — standard technologies that have worked for decades
- No databases, no security patches, no subscriptions
- Version controlled with Git; you own everything

## Documentation

Full documentation lives on the Xanthan site and is also bundled in each template repository (matched to your version of the code):

- **[Getting Started](https://xanthan-web.github.io/xanthan/docs/getting-started/)** — From zero to a live site in 15 minutes
- **[Reference](https://xanthan-web.github.io/xanthan/docs/reference/)** — Colors, fonts, images, navigation, typography
- **[Reference](https://xanthan-web.github.io/xanthan/docs/reference/)** — Component library, front matter, troubleshooting
- **[Using AI](https://xanthan-web.github.io/xanthan/docs/using-ai/)** — Working with AI assistants to build your site
- **[ScrollStories](https://xanthan-web.github.io/xanthan/docs/scrollstories/)** — Building scroll-driven narratives

## Who Is This For?

- **Instructors** teaching digital humanities, web literacy, or public history
- **Academics** building portfolios, project sites, or research publications
- **Students** creating work that outlasts the semester and lives on the open web
- **Anyone** who wants a sustainable, open-source website without platform lock-in

## Philosophy

Xanthan is built on a simple conviction: scholars shouldn't have to rent their web presence from proprietary platforms, and they shouldn't need a computer science degree to publish online.

- **Own your content** — Everything lives in a Git repository you control. Move it to any host. Take it between institutions.
- **Learn by doing** — Markdown, GitHub, HTML, CSS aren't "website skills." They're foundational to digitally-engaged humanities work.
- **Built to last** — A static site is published as finished pages, with no database or software running behind them. Nothing needs updating for it to keep working.
- **Open by default** — No vendor lock-in, no subscriptions, no terms-of-service surprises.

## Technology

- **Jekyll** — Static site generator
- **GitHub Pages** — Free hosting and deployment
- **Markdown** — Content writing format
- **HTML / CSS** — Standard web technologies with no framework dependencies

## Previewing on your own computer

You never have to: a Xanthan site can be made and edited entirely in the browser. When you want to see changes before publishing them, install Docker Desktop, open a terminal in the site folder, and run:

```bash
docker compose up
```

Then open `http://localhost:4000`. The preview builds with the short `Gemfile` in the repository, which pins the versions GitHub Pages builds with, so it matches the published site. [Working Locally](https://xanthan-web.github.io/docs/reference/working-locally) has the step-by-step version.

If you already have Ruby 3.3 or newer, `bundle install` once and then `bundle exec jekyll serve` does the same without Docker. No `Gemfile.lock` is committed.

## Google Analytics (clone-safe)

Xanthan now supports Google Analytics without committing a tracking ID into the repo.

1. Keep `_config.yml` in git with `analytics_id:` blank.
2. Create a private config overlay (ignored by git), for example `_config.local.yml`:

```yaml
analytics_id: G-XXXXXXXXXX
```

3. Build/serve with merged config files:

```bash
JEKYLL_ENV=production bundle exec jekyll serve --config _config.yml,_config.local.yml
```

For CI deploys, generate `_config.analytics.yml` from a GitHub Secret and build with:

```bash
bundle exec jekyll build --config _config.yml,_config.analytics.yml
```

In this repo, GitHub Actions handles that automatically in `.github/workflows/deploy-pages.yml`.
Set a repository secret named `GA_MEASUREMENT_ID` (for example `G-XXXXXXXXXX`) and the workflow will:

- Create `_config.ci.yml` at build time (not committed)
- Set `repository: owner/repo` for reliable GitHub Metadata resolution in CI
- Optionally add `analytics_id` when `GA_MEASUREMENT_ID` is present
- Merge `_config.ci.yml` with `_config.yml`
- Build with `JEKYLL_ENV=production`
- Deploy to GitHub Pages

If the secret is missing, deploy still works — it just builds without analytics.

Because `_config.local.yml` and `_config.analytics.yml` are gitignored, IDs do not propagate into downstream clones.

## About

Xanthan was created by [Fred Gibbs](https://fredgibbs.net) at the University of New Mexico as part of research into sustainable digital infrastructure for humanities scholarship. The project continues to evolve under UNM's [Amaranth Digital Humanities Studio](https://amaranth.unm.edu) and is released as open source to encourage community contribution and adaptation.

## Contributions Welcome

- Fix documentation typos or outdated instructions
- Add new components or layout options
- Improve guides or examples
- Report bugs via [GitHub Issues](https://github.com/xanthan-web/xanthan/issues)

## License

[GPL-3.0 License](LICENSE) — Free to use, modify, and distribute. All derivatives must remain open source.

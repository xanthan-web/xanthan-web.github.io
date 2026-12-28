---
layout: default
title: Themes
---

{% include nav/scrollspy-toc.html %}

# Themes

If you have changed a color by following [Colors & Fonts](colors-and-fonts), you have already made a small theme. This page is about larger ones: whole looks, the ones that come with Xanthan, and how to build your own.

## What a theme is (and isn't)

In Xanthan, a "theme" is a single CSS file that overrides the defaults. You create a `.css` file, put your style overrides in it, and name it in `_config.yml`. There is no theme marketplace, plugin system, or configuration wizard behind it.

On WordPress or Squarespace, "theme" means a package of templates, scripts, and settings that you install and configure. In Xanthan, the structure of your site (layouts, includes, navigation) stays the same, and a theme changes only how things *look*: colors, fonts, spacing, borders, shadows.

That has practical advantages. All your visual changes are in one file you can read. Switching looks means changing one word in `_config.yml`. The original `base.css` stays intact as a working reference, and a design is easy to share or to troubleshoot, because it is only CSS.

## How Themes Work

CSS files load in order, and later files override earlier ones:

1. `base.css` (defaults)
2. `typography.css`, `nav.css`, `cards.css` (component styles)
3. **Your theme file** (overrides everything above)

Your theme file needs only what you are changing. Everything else is inherited from the defaults.

---

## Option A: Simple Theme (Colors & Fonts Only)

**Best for:** A different palette without changing layout or structure.

Xanthan includes `simple-theme.css` as a starting point. It shows how to define a color palette and map it to semantic variables.

**To create your theme:**

1. Copy `assets/css/themes/simple-theme.css` to `assets/css/themes/my-theme.css`
2. Edit the color values in the `:root` section
3. Activate it in `_config.yml` by adding or setting `theme_css` to the file name without `.css`:
   ```yaml
   theme_css: my-theme
   ```

**Example from simple-theme.css:**

```css
:root {
  /* Your color palette */
  --ocean-blue: #2c5f7c;
  --cloud-white: #f7f9fb;
  --pearl: #e8eef2;

  /* Map to semantic variables */
  --bg-page: var(--cloud-white);
  --accent-primary: var(--ocean-blue);
  --text-body: var(--charcoal);
}
```

The file includes detailed comments explaining each variable.

---

## Option B: Reference-Based Theme (Image to Palette)

**Best for:** Turning a place, object, archive, artwork, or photograph into a coherent visual system.

`canyon-wall.css` shows this approach. It was built from a Grand Canyon wall palette: red stone, dark vegetation, pale granite, trail dust, and shadow gray. The file keeps those colors named, then maps them to Xanthan's semantic variables.

The important design choice is that the visual reference does not take over the site. Canyon red becomes a stratum line---headings, borders, and emphasis. Dark green and shadow gray do the structural work of links, navigation, and body text.

**To use canyon-wall.css:**

1. In `_config.yml`, add or set:
   ```yaml
   theme_css: canyon-wall
   ```
2. Commit the change. The new look appears once the site has rebuilt, usually within a minute or two.

**Example from canyon-wall.css:**

```css
:root {
  /* Named palette */
  --canyon-red: #9f4a35;
  --ponderosa-green: #2f4938;
  --granite-white: #f3efe5;

  /* Semantic roles */
  --bg-page: var(--granite-white);
  --accent-primary: var(--ponderosa-green);
  --accent-border: var(--canyon-red);
}
```

This is the recommended pattern for most custom themes: name your colors first, then decide what job each one performs.

---

## Option C: Advanced Theme (Full Customization)

**Best for:** Changing visual styles beyond colors---typography, navigation, component styling.

`dark-energy.css` shows how far a theme can go. It includes:
- Color variable overrides
- Typography customization (sizes, transforms, weights)
- Navigation styling (custom underlines)
- Component theming (cards, buttons, pullquotes)

**To use dark-energy.css:**

1. In `_config.yml`, add or set:
   ```yaml
   theme_css: dark-energy
   ```
2. Commit the change and wait for the site to rebuild.

**To create your own advanced theme:**

Copy `assets/css/themes/dark-energy.css` as a starting point and change the element overrides to suit your design.

---

## Included Themes

**Canyon Wall** (`canyon-wall.css`) - A stronger variable-only theme drawn from Grand Canyon colors. Good for showing how visual references become semantic color systems.

**Terra Cotta** (`terra-cotta.css`) - A warm, earthy simple theme. Good for showing how small variable changes can preserve Xanthan's default structure while shifting mood.

**Simple Theme** (`simple-theme.css`) - A teaching scaffold for creating your own variable-only theme from scratch.

**Dark Energy** (`dark-energy.css`) - An advanced theme that changes variables and adds custom element styling.

**Museum** (`museum.css`) - The look of the Museum Exhibit starter: paper-and-ink neutrals, one warm accent, and its own pair of fonts. Its palette and fonts are two marked blocks at the top of the file.

**Folio** (`folio.css`) - The standard one of three looks drawn for a portfolio, set the way a university press sets a book. The profile is the cover, in oxblood cloth with gilt for the small print. Add `profile_sidebar: true` beside `theme_css: folio` in `_config.yml` and the cover stays at the left of every page, which is what the theme was drawn for; [Navigation](navigation#profile-sidebar) explains the setting. Beside it each page opens with its title set large in italic and its header picture underneath as a mounted plate, in its own colors, and cards become a contents list with roman numerals. One typeface does everything. Good for showing that a theme can rearrange a page without touching its text file.

**Studio** (`studio.css`) - The modern one. The same pages open on a field of vermilion with the name set very large, apricot and amber keep it company, the corners go round, and three cards become one large tile with two smaller ones beside it. Every other page puts its title on the same red and hangs its header picture off the bottom of the band as a rounded card. Put it next to Folio to see how far apart two themes can take one set of text files.

**Poster** (`poster.css`) - The one for people who care about design. Black on off-white, with the name in condensed capitals as wide as the window. Yellow is saved for a few things: the portrait, the lead picture, the button. The other pictures are printed in black, and the ones that lead somewhere show their own colors when you point at them. A page's title sits on a black label in the corner of its header picture. It is loud on purpose. Good for showing how much of a page's character comes from type and scale.

Activate any theme by setting `theme_css` in `_config.yml` to the theme file name without `.css`.

## Best Practices

- **Override only what you need** - smaller files are easier to maintain
- **Use the two-tier color system** - named colors + semantic variables
- **Add comments** - explain your design decisions for your future self
- **Test thoroughly** - check all page types with your theme
- **Leave Xanthan's own files alone** - that means `base.css` and the themes listed above. To change one of those themes, copy it, give the copy a name of its own such as `my-folio.css`, and point `theme_css` at the copy. For the Museum theme, keep `museum` in the name.
- **Change link underlines with their two variables** - `--link-underline-width` and `--link-underline-style`. A rule written on `a` also lands on every card, button and menu item, because those are links too.
- **Look at your accent on the dark parts** - a color that reads well on the page can disappear on the footer or over a header picture. Folio, Studio and Poster all handle this by pointing the variable at a color that reads there, inside those areas only.

---

## Switching Themes

To switch between themes, edit `_config.yml` and add or change `theme_css`:

- Use `theme_css: canyon-wall` for `assets/css/themes/canyon-wall.css`
- Use `theme_css: dark-energy` for `assets/css/themes/dark-energy.css`
- Leave `theme_css:` blank to use the default Xanthan palette
- Commit the change and wait for the site to rebuild. `_config.yml` is read only when the site is built, so a local preview has to be stopped and started again before it shows a new theme.

The loading code lives in `_includes/html/html-head.html`, but most users do not need to edit that file.

---

## Troubleshooting

**Theme not showing:**
- Check that `theme_css` exists in `_config.yml` and matches the file name without `.css`
- Confirm the file exists in `assets/css/themes/`
- If you're using a custom `<link>` in `html-head.html`, make sure the path is correct and the link is uncommented

**Some elements unchanged:**
- Your selector might need to be more specific
- Try adding `!important` to the property: `color: var(--teal) !important;`
- Check if another CSS file is overriding your changes

---

## Next Steps

- See [Colors & Fonts](colors-and-fonts) for the variables that matter most, and a tool for trying colors
- Explore [Using AI](../using-ai/) to help build your theme

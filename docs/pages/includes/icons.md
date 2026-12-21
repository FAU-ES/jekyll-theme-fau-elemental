---
layout: page
title: "Icons"
permalink: /includes/icons/
---

{% icon name="solid/thumbs-up"  size="3rem" style="color:var(--FAU-Col-FAU-Blau-100);" %}



{% capture code_primary %}
```liquid
{% raw %}
{% icon name="solid/thumbs-up"  size="3rem" 
	style="color:var(--FAU-Col-FAU-Blau-100);" %}
{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **`{% raw %}{% icon %}{% endraw %}`** Liquid tag (`Jekyll::FauElemental::IconTag`) renders any SVG icon from `assets/build/elements/assets/svg/` inline as an accessible `<svg aria-hidden="true">` element, or falls back to a CSS-masked `<span style="...mask:var(--icon-<name>)...">` for the 53 `--icon-*` theme icons defined in `theme.css`. Both slash notation (`"solid/server"`) and space notation (`"solid server"`) are normalized automatically to `<folder>/<file>.svg`. By default, every icon inherits `fill:currentColor`, `width:1em`, `height:1em`, and `vertical-align:-0.125em` so it scales seamlessly with surrounding typography and button/link colors.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Tag Parameters

Parameters accepted by `{% raw %}{% icon ... %}{% endraw %}`:

{% capture params_icon %}
**`name`** *(required)*: Icon path or CSS icon key. Supports:
* **SVG sprites** in `assets/build/elements/assets/svg/<dir>/<file>.svg` using either slash or space separator: `"symbols/school"` (or `"symbols school"`), `"solid/server"`, `"regular/file-lines"`, `"brands/github"`, `"fau-icons/fau_engineering"`.
* **CSS theme icons** (`--icon-<name>` in `theme.css`) by key name: `"bluesky"`, `"email"`, `"download-fau-blau"`, `"external-link-weiss"`, etc.
* **Positional shorthand**: A single quoted or variable argument without `name=` is treated as `name` (e.g., `{% raw %}{% icon "bluesky" %}{% endraw %}`).

**`size`** *(optional)*: Sets both `width` and `height` inline. Unitless numbers default to `px` (e.g., `size="24"` -> `width:24px;height:24px`), or pass any CSS length unit (`size="2.5rem"`, `size="1.5em"`).

**`class`** *(optional)*: Additional CSS class(es) appended to the default `icon icon-<symbol-id>` classes.

**`style`** *(optional)*: Additional inline CSS declarations appended after the default `fill:currentColor;width:1em;height:1em;vertical-align:-0.125em` rules (e.g., `style="color:#008800;font-size:3rem;"`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_icon %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Inline Icons Flowing Inside Running Text & Hyperlinks" level="h3" %}

Demonstrates default `1em` sizing with `fill:currentColor` and `vertical-align:-0.125em`, allowing both CSS theme icons (`bluesky`, `email`) and SVG sprites (`symbols/school`) to flow naturally inside text and links.

<p>
  Follow updates on <a href="https://bsky.app">{% icon name="bluesky" %} Bluesky</a>, reach us via <a href="mailto:info@fau.de">{% icon name="email" %} Email</a>, or explore degree programs {% icon name="symbols/school" %} across all faculties.
</p>

{% capture code_inline %}
```liquid
{% raw %}<p>
  Follow updates on <a href="https://bsky.app">{% icon name="bluesky" %} Bluesky</a>,
  reach us via <a href="mailto:info@fau.de">{% icon name="email" %} Email</a>,
  or explore degree programs {% icon name="symbols/school" %} across all faculties.
</p>{% endraw %}
```
{% endcapture %}
{% capture details_inline %}{% include components/details.html summary="Show code" content=code_inline %}{% endcapture %}
{% include elements/alert.html style="example" content=details_inline %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Shorthand Positional Syntax & Space vs. Slash Separators" level="h3" %}

Demonstrates omitting `name=` (`{% raw %}{% icon "bluesky" %}{% endraw %}`) as well as using space-separated (`"solid server"`) vs. slash-separated (`"solid/server"`) paths.

<p>
  Shorthand: {% icon "bluesky" %} · Space syntax: {% icon name="solid server" %} · Slash syntax: {% icon name="solid/server" %}
</p>

{% capture code_shorthand %}
```liquid
{% raw %}Shorthand: {% icon "bluesky" %}
Space syntax: {% icon name="solid server" %}
Slash syntax: {% icon name="solid/server" %}{% endraw %}
```
{% endcapture %}
{% capture details_shorthand %}{% include components/details.html summary="Show code" content=code_shorthand %}{% endcapture %}
{% include elements/alert.html style="example" content=details_shorthand %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Explicit Sizing With size Parameter (Unitless px & CSS Units)" level="h3" %}

Demonstrates `size="20"` (auto-converted to `20px`), `size="36"`, and `size="3.5rem"` on the same icon.

<div style="display:flex;align-items:center;gap:var(--Spacing-6x);">
  {% icon name="symbols/science" size="20" %}
  {% icon name="symbols/science" size="36" %}
  {% icon name="symbols/science" size="3.5rem" %}
</div>

{% capture code_size %}
```liquid
{% raw %}{% icon name="symbols/science" size="20" %}
{% icon name="symbols/science" size="36" %}
{% icon name="symbols/science" size="3.5rem" %}{% endraw %}
```
{% endcapture %}
{% capture details_size %}{% include components/details.html summary="Show code" content=code_size %}{% endcapture %}
{% include elements/alert.html style="example" content=details_size %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="4. Custom Inline CSS Styling (style & class)" level="h3" %}

Demonstrates overriding color, font-size, and custom CSS classes via `style` and `class`.

<div style="text-align:center;">
  {% icon name="bluesky" class="custom-social-highlight" style="color:#008800;font-size:3rem;" %}
</div>

{% capture code_style %}
```liquid
{% raw %}{% icon name="bluesky" class="custom-social-highlight" style="color:#008800;font-size:3rem;" %}{% endraw %}
```
{% endcapture %}
{% capture details_style %}{% include components/details.html summary="Show code" content=code_style %}{% endcapture %}
{% include elements/alert.html style="example" content=details_style %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="5. Composing Icons Inside Capture Blocks & Alerts" level="h3" %}

Demonstrates capturing rich Markdown with an aligned `{% raw %}{% icon %}{% endraw %}` hyperlink and passing it into `_includes/elements/alert.html`.

{% capture github_alert %}
**Success Alert:** This is the icon of GitHub, vertically aligned, as a hyperlink: [{% icon name="brands/github" style="vertical-align: middle;width:3rem;height:3rem;padding-left:2rem;" %}](https://github.com)
{% endcapture %}

{% include elements/alert.html style="success" content=github_alert %}

{% capture code_compose %}
```liquid
{% raw %}{% capture github_alert %}
**Success Alert:** This is the icon of GitHub, vertically aligned, as a hyperlink: [{% icon name="brands/github" style="vertical-align: middle;width:3rem;height:3rem;padding-left:2rem;" %}](https://github.com)
{% endcapture %}

{% include elements/alert.html style="success" content=github_alert %}{% endraw %}
```
{% endcapture %}
{% capture details_compose %}{% include components/details.html summary="Show code" content=code_compose %}{% endcapture %}
{% include elements/alert.html style="example" content=details_compose %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Icon Glossary

Complete reference of **all {{ site.data.icon_glossary.css.size | plus: site.data.icon_glossary.svg.fau-icons.size | plus: site.data.icon_glossary.svg.brands.size | plus: site.data.icon_glossary.svg.regular.size | plus: site.data.icon_glossary.svg.solid.size | plus: site.data.icon_glossary.svg.symbols.size }} icons** available via `{% raw %}{% icon %}{% endraw %}`—including all **{{ site.data.icon_glossary.css.size }}** CSS `--icon-*` theme variables and all **5,773** SVG sprites in `assets/build/elements/assets/svg/`.


{% include elements/alert.html style="note" text="**Note** that the section below is rendered with custom inline JavaScript and CSS, and is not part of the theme. Click on any of the icons to copy their basic include tag to the clipboard!"%}

<style>
  .icon-glossary-controls {
    display: flex;
    flex-wrap: wrap;
    gap: var(--Spacing-4x);
    align-items: center;
    margin-block: var(--Spacing-6x);
    max-width: var(--wide-max-width);
  }
  .icon-glossary-controls input[type="search"] {
    flex: 1 1 260px;
    max-width: 420px;
  }
  .icon-glossary-controls select {
    flex: 0 1 280px;
    width: auto;
  }
  .icon-glossary-count {
    font-size: var(--P-Body-Text-Small);
    color: var(--FAU-Col-FAU-Schwarz-90);
  }
  .icon-glossary-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: var(--Spacing-3x);
    margin-block: var(--Spacing-6x);
    max-width: var(--wide-max-width);
  }
  .icon-glossary-select-wrapper {
    flex: 0 1 280px;
  }
  .icon-glossary-select-wrapper select {
    padding-right: 4rem;
  }

  @media (max-width: 900px) {
    .icon-glossary-grid {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }
  @media (max-width: 560px) {
    .icon-glossary-grid {
      grid-template-columns: 1fr;
    }
  }
  .icon-glossary-card {
    display: flex;
    align-items: center;
    gap: var(--Spacing-3x);
    padding: var(--Spacing-3x) var(--Spacing-4x);
    border: 1px solid var(--FAU-Col-FAU-Schwarz-25);
    background: var(--FAU-Col-FAU-Weiss-100);
    min-width: 0;
  }
  .icon-glossary-card__preview {
    flex: 0 0 2rem;
    width: 2rem;
    height: 2rem;
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--FAU-Col-FAU-Blau-100);
  }
  .icon-glossary-card__preview img {
    width: 1.75rem;
    height: 1.75rem;
    object-fit: contain;
  }
  .icon-glossary-card__meta {
    min-width: 0;
    flex: 1;
  }
  .icon-glossary-card__code {
    display: block;
    font-family: var(--font-family-monospace);
    font-size: 0.8125rem;
    color: var(--FAU-Col-FAU-Dunkelblau-100);
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
  }
  .icon-glossary-card__group {
    display: block;
    font-size: 0.75rem;
    color: var(--FAU-Col-FAU-Schwarz-62_5);
  }
</style>

{% assign total_icons = site.data.icon_glossary.css.size | plus: site.data.icon_glossary.svg.fau-icons.size | plus: site.data.icon_glossary.svg.brands.size | plus: site.data.icon_glossary.svg.regular.size | plus: site.data.icon_glossary.svg.solid.size | plus: site.data.icon_glossary.svg.symbols.size %}

<div class="icon-glossary-controls">
  <input type="search" id="icon-glossary-filter" placeholder="Filter all {{ total_icons }} icons by name (e.g. school, github, arrow, server)…" aria-label="Filter icons by name">
 <div class="icon-glossary-select-wrapper">
  <select id="icon-glossary-group" aria-label="Filter icons by collection">
    <option value="all">All Collections ({{ total_icons }})</option>
    <option value="css">CSS Theme Icons ({{ site.data.icon_glossary.css.size }})</option>
    <option value="fau-icons">FAU Custom Icons ({{ site.data.icon_glossary.svg.fau-icons.size }})</option>
    <option value="brands">Font Awesome Brands ({{ site.data.icon_glossary.svg.brands.size }})</option>
    <option value="regular">Font Awesome Regular ({{ site.data.icon_glossary.svg.regular.size }})</option>
    <option value="solid">Font Awesome Solid ({{ site.data.icon_glossary.svg.solid.size }})</option>
    <option value="symbols">Material Symbols ({{ site.data.icon_glossary.svg.symbols.size }})</option>
  </select>
  </div>
  <span class="icon-glossary-count" id="icon-glossary-count"></span>
</div>

<div class="icon-glossary-grid" id="icon-glossary-grid"></div>

<style>
  .icon-glossary-controls {
    display: flex;
    flex-wrap: wrap;
    gap: var(--Spacing-4x);
    align-items: center;
    margin-block: var(--Spacing-6x);
    max-width: var(--wide-max-width);
  }
  .icon-glossary-controls input[type="search"] {
    flex: 1 1 260px;
    max-width: 420px;
  }
  .icon-glossary-controls select {
    flex: 0 1 280px;
    width: auto;
  }
  .icon-glossary-count {
    font-size: var(--P-Body-Text-Small);
    color: var(--FAU-Col-FAU-Schwarz-90);
  }
  .icon-glossary-grid {
    display: grid;
    grid-template-columns: repeat(3, minmax(0, 1fr));
    gap: var(--Spacing-3x);
    margin-block: var(--Spacing-6x);
    max-width: var(--wide-max-width);
  }
  @media (max-width: 900px) {
    .icon-glossary-grid {
      grid-template-columns: repeat(2, minmax(0, 1fr));
    }
  }
  @media (max-width: 560px) {
    .icon-glossary-grid {
      grid-template-columns: 1fr;
    }
  }
  .icon-glossary-card {
    display: flex;
    align-items: center;
    gap: var(--Spacing-3x);
    padding: var(--Spacing-3x) var(--Spacing-4x);
    border: 1px solid var(--FAU-Col-FAU-Schwarz-25);
    background: var(--FAU-Col-FAU-Weiss-100);
    min-width: 0;
    cursor: pointer;
    transition: border-color 0.15s ease, background-color 0.15s ease;
  }
  .icon-glossary-card:hover,
  .icon-glossary-card:focus-visible {
    border-color: var(--FAU-Col-FAU-Blau-100);
    background: var(--FAU-Col-FAU-Blau-12_5);
  }
  .icon-glossary-card__preview {
    flex: 0 0 2rem;
    width: 2rem;
    height: 2rem;
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--FAU-Col-FAU-Blau-100);
  }
  .icon-glossary-card__preview img {
    width: 1.75rem;
    height: 1.75rem;
    object-fit: contain;
  }
  .icon-glossary-card__meta {
    min-width: 0;
    flex: 1;
  }
  .icon-glossary-card__code {
    display: block;
    font-family: var(--font-family-monospace);
    font-size: 0.8125rem;
    color: var(--FAU-Col-FAU-Dunkelblau-100);
    white-space: nowrap;
    overflow: hidden;
    text-overflow: ellipsis;
  }
  .icon-glossary-card:hover .icon-glossary-card__code,
  .icon-glossary-card:focus-visible .icon-glossary-card__code {
    white-space: normal;
    overflow: visible;
    word-break: break-all;
  }
  .icon-glossary-card__group {
    display: block;
    font-size: 0.75rem;
    color: var(--FAU-Col-FAU-Schwarz-62_5);
  }
</style>


<script id="icon-glossary-data" type="application/json">{{ site.data.icon_glossary | jsonify }}</script>
<script>
document.addEventListener('DOMContentLoaded', function () {
  var raw = JSON.parse(document.getElementById('icon-glossary-data').textContent || '{}');
  var svgBase = {{ '/assets/build/elements/assets/svg/' | relative_url | jsonify }};
  var grid = document.getElementById('icon-glossary-grid');
  var filterInput = document.getElementById('icon-glossary-filter');
  var groupSelect = document.getElementById('icon-glossary-group');
  var countEl = document.getElementById('icon-glossary-count');

  var entries = [];
  (raw.css || []).forEach(function (name) {
    entries.push({
      group: 'css',
      groupLabel: 'CSS Theme (--icon-' + name + ')',
      usage: name,
      search: (name + ' css theme').toLowerCase(),
      isCss: true
    });
  });

  var groupLabels = {
    'fau-icons': 'FAU Custom Icon',
    'brands': 'Font Awesome Brands',
    'regular': 'Font Awesome Regular',
    'solid': 'Font Awesome Solid',
    'symbols': 'Material Symbols'
  };

  Object.keys(groupLabels).forEach(function (dir) {
    ((raw.svg && raw.svg[dir]) || []).forEach(function (name) {
      var usage = dir + '/' + name;
      entries.push({
        group: dir,
        groupLabel: groupLabels[dir],
        usage: usage,
        svgUrl: svgBase + dir + '/' + name + '.svg',
        search: (dir + ' ' + name).toLowerCase(),
        isCss: false
      });
    });
  });

  function render() {
    var q = filterInput.value.trim().toLowerCase();
    var grp = groupSelect.value;
    var filtered = entries.filter(function (item) {
      if (grp !== 'all' && item.group !== grp) return false;
      if (q && item.search.indexOf(q) === -1) return false;
      return true;
    });

    countEl.textContent = 'Showing ' + filtered.length + ' of ' + entries.length + ' icons';

    var html = '';
    for (var i = 0; i < filtered.length; i++) {
      var item = filtered[i];
      var preview = item.isCss
        ? '<span style="display:inline-block;width:1.5rem;height:1.5rem;background-color:currentColor;-webkit-mask:var(--icon-' + item.usage + ') no-repeat center/contain;mask:var(--icon-' + item.usage + ') no-repeat center/contain;" aria-hidden="true"></span>'
        : '<img src="' + item.svgUrl + '" alt="" loading="lazy" decoding="async">';
      var tagSnippet = '{% raw %}{% icon name="' + item.usage + '" %}{% endraw %}';
      var escapedTitle = tagSnippet.replace(/"/g, '&quot;');
      html += '<div class="icon-glossary-card" tabindex="0" role="button" data-snippet="' + escapedTitle + '" title="' + escapedTitle + ' (Click to copy)">'
            + '<div class="icon-glossary-card__preview image-wrapper">' + preview + '</div>'
            + '<div class="icon-glossary-card__meta">'
            + '<code class="icon-glossary-card__code">' + item.usage + '</code>'
            + '<span class="icon-glossary-card__group">' + item.groupLabel + '</span>'
            + '</div></div>';
    }
    grid.innerHTML = html;
  }

  filterInput.addEventListener('input', render);
  groupSelect.addEventListener('change', render);
  grid.addEventListener('click', function (e) {
    var card = e.target.closest('.icon-glossary-card');
    if (!card || !navigator.clipboard) return;
    var snippet = card.getAttribute('data-snippet');
    var groupEl = card.querySelector('.icon-glossary-card__group');
    var orig = groupEl.textContent;
    navigator.clipboard.writeText(snippet).then(function () {
      groupEl.textContent = 'Copied: ' + snippet;
      setTimeout(function () { groupEl.textContent = orig; }, 1400);
    });
  });

  render();
});
</script>

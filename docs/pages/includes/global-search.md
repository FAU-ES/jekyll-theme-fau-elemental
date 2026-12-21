---
layout: page
title: "Global Search"
permalink: /includes/global-search/
---

{% include components/global-search.html
   heading="Search Documentation"
   width="content-size"
   id="doc-search-primary"
%}

{% capture code_primary %}
```liquid
{% raw %}{% include components/global-search.html
   heading="Search Documentation"
   width="content-size"
   id="doc-search-primary"
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Global Search** component (`_includes/components/global-search.html`) renders an accessible FAU-styled search bar (`<form class="fau-global-search fau-global-search__form" method="get">`) with a `<input type="search" name="s">` field and a submit button with localized labels (`Search` / `Suchen`). It supports two layout widths (`content-size` and `full-grid`), an optional `<h3 class="fau-global-search__heading">`, custom placeholder copy, unique DOM IDs (`id`) when multiple search bars appear on the same page, and dark FAU-Blue sections (`dark=true`). It originates from the WordPress theme **FAU-Elemental** (`fau-elemental/fau-global-search`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## How Search Works on This Jekyll Site

Because Jekyll generates static HTML without a server-side PHP/MySQL backend, full-text site search runs entirely in the browser using three coordinated pieces:

1. **Form Submission (`GET /search/?s=<query>`)**:
   * Every `global-search.html` form (as well as the header search modal) submits via `GET` with query parameter `name="s"` to `site.fau_theme.search_action` (defaulting to `/search/` via `relative_url`).
   * Setting `site.fau_theme.search_action` in `_config.yml` allows pointing the widget to an external institutional search endpoint if desired.
2. **Build-Time JSON Search Index (`/search.json`)**:
   * At `jekyll build` time, `search.json` (rendered with `layout: null`) serializes all searchable posts and pages into a static JSON array containing `title`, `url`, `excerpt`, `content`, `category`, `typeKey`, `typeLabel`, `isoDate`, `displayDate`, and `image`.
   * Pages can opt out of indexing by setting `search_exclude: true` (or `sitemap: false`) in their front matter.
3. **Client-Side Filtering & Sorting (`_layouts/search.html`)**:
   * The search results page (`search.md` using `layout: search`) reads the `?s=` (or `?q=`) URL parameter, fetches `/search.json` once via `fetch()`, splits the query into whitespace-separated tokens (`length >= 2`), and matches documents where **every** token appears across `title`, `excerpt`, `content`, or `category` (case-insensitive `AND` matching).
   * Results render dynamically as `.search-result-item` cards with live client-side sorting (`date-DESC`, `date-ASC`, `title-ASC`, `title-DESC`) and `history.replaceState` URL updates—requiring zero page reloads on subsequent searches.
   * If zero documents match, `#fau-no-results` displays the query alongside any fallback links configured under `site.data.navigation.search_options_menu`.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/global-search.html`:

{% capture params_global_search %}
**`width`** *(optional)*: Container width modifier applied as `fau-global-search-wrapper--<width>` (`content-size` or `full-grid`, defaults to `'content-size'`). When `width="content-size"`, `data-advanced-features="true"` and `data-enable-autocomplete="true"` are added to `<form>`.

**`heading`** *(optional)*: Heading text rendered inside `<h3 class="fau-global-search__heading">` above the search input (omitted when empty).

**`placeholder`** *(optional)*: Custom input placeholder text. Defaults to `'Search…'` (`'Suche…'` when `site.lang == 'de'`).

**`id`** *(optional)*: Unique identifier suffix used for `#fau-global-search-<id>` and `#fau-global-search-<id>-input` (defaults to `'global'`). Always pass distinct `id` values when placing multiple search forms on one page.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the search widget in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue sections.
{% endcapture %}
{% include elements/alert.html style="info" content=params_global_search %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Compact Search Bar Without Heading & Custom Placeholder (heading=&quot;&quot;, placeholder, id)" level="h3" %}

Demonstrates omitting `heading` for an inline search input with a custom `placeholder` string and unique `id`.

{% include components/global-search.html
   placeholder="Filter publications, projects, or courses…"
   id="doc-search-compact"
%}

{% capture code_compact %}
```liquid
{% raw %}{% include components/global-search.html
   placeholder="Filter publications, projects, or courses…"
   id="doc-search-compact"
%}{% endraw %}
```
{% endcapture %}
{% capture details_compact %}{% include components/details.html summary="Show code" content=code_compact %}{% endcapture %}
{% include elements/alert.html style="example" content=details_compact %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Full-Grid Width Variant (width=&quot;full-grid&quot;)" level="h3" %}

Demonstrates `width="full-grid"`, expanding the search wrapper and heading (`fau-global-search__heading--full-grid`) across the full wide grid container.

{% include components/global-search.html
   heading="Search Across All FAU Institutes & Degree Programs"
   width="full-grid"
   placeholder="Enter degree program, institute, or keyword…"
   id="doc-search-fullgrid"
%}

{% capture code_fullgrid %}
```liquid
{% raw %}{% include components/global-search.html
   heading="Search Across All FAU Institutes & Degree Programs"
   width="full-grid"
   placeholder="Enter degree program, institute, or keyword…"
   id="doc-search-fullgrid"
%}{% endraw %}
```
{% endcapture %}
{% capture details_fullgrid %}{% include components/details.html summary="Show code" content=code_fullgrid %}{% endcapture %}
{% include elements/alert.html style="example" content=details_fullgrid %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Dark Mode Global Search (dark=true)" level="h3" %}

Demonstrates `dark=true` on a dark FAU-Blue background (`wp-block-group is-style-dark`) with inverted heading and button contrast.

{% include components/global-search.html
   heading="Search in Dark Section"
   width="content-size"
   placeholder="Search the repository…"
   id="doc-search-dark"
   dark=true
%}

{% capture code_dark %}
```liquid
{% raw %}{% include components/global-search.html
   heading="Search in Dark Section"
   width="content-size"
   placeholder="Search the repository…"
   id="doc-search-dark"
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

---
layout: page
title: "Logo Grid"
permalink: /includes/logo-grid/
logos_primary:
  - image: "/assets/images/logo.svg"
    alt: "Friedrich-Alexander-Universität Erlangen-Nürnberg"
    url: "https://fau.eu"
    width: 150
    height: 58
  - image: "/assets/images/logo-1.webp"
    alt: "Partner Institution 1"
    url: "https://fau.eu"
  - image: "/assets/images/logo-2.webp"
    alt: "Partner Institution 2"
    url: "/includes/"
  - image: "/assets/images/logo-print.svg"
    alt: "FAU Print Wordmark"
logos_dark:
  - image: "/assets/images/Logo-white.svg"
    alt: "Friedrich-Alexander-Universität Erlangen-Nürnberg"
    url: "https://fau.eu"
    width: 150
    height: 58
  - image: "/assets/images/logo-1.webp"
    alt: "Partner Institution 1"
    url: "https://fau.eu"
  - image: "/assets/images/logo-2.webp"
    alt: "Partner Institution 2"
---

{% include components/logo-grid.html logos=page.logos_primary %}

{% capture code_primary %}
```yaml
---
logos_primary:
  - image: "/assets/images/logo.svg"
    alt: "Friedrich-Alexander-Universität Erlangen-Nürnberg"
    url: "https://fau.eu"
    width: 150
    height: 58
  - image: "/assets/images/logo-1.webp"
    alt: "Partner Institution 1"
    url: "https://fau.eu"
  - image: "/assets/images/logo-2.webp"
    alt: "Partner Institution 2"
    url: "/includes/"
  - image: "/assets/images/logo-print.svg"
    alt: "FAU Print Wordmark"
---
```

```liquid
{% raw %}{% include components/logo-grid.html
   logos=page.logos_primary
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Logo Grid** component (`_includes/components/logo-grid.html`) renders a responsive multi-column showcase (`.wp-block-fau-elemental-fau-logo-grid.fau-logo-grid`) of partner, sponsor, funding agency, or consortium logos (`.fau-logo-grid__item`). Each logo renders lazily (`loading="lazy"`) inside `.fau-logo-grid__container` and can optionally wrap in an accessible link (`.fau-logo-grid__link`) that automatically adds `rel="noopener noreferrer"` for external `http://` or `https://` targets. It supports both light backgrounds and dark FAU-Blue sections (`dark=true`). It originates from the WordPress theme **FAU-Elemental** (`fau-elemental/fau-logo-grid`).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: Logos scale proportionally within `.fau-logo-grid__item` cells (`max-height` bounded by grid cell rules, preserving intrinsic aspect ratio without cropping).
* **Format & transparency**: Supply crisp vector SVGs (preferred) or transparent-background PNG/WebP wordmarks via `image`; use monochrome white SVGs (e.g., `/assets/images/Logo-white.svg`) when rendering inside `dark=true`.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/logo-grid.html`:

{% capture params_logo_grid %}
**`logos`** *(required)*: Array of logo objects defined in page front matter or a `_data` file (alias: `items`). Items with an empty `image` / `imageUrl` are skipped. Each logo supports:
* **`image`** *(required)*: Path or URL to the logo asset, processed with `relative_url` (alias: `imageUrl`).
* **`alt`** *(optional)*: Accessible `alt` text describing the partner or organization (alias: `name`; defaults to `'Logo'`).
* **`url`** *(optional)*: Target URL wrapping the logo in `<a class="fau-logo-grid__link">`, processed with `relative_url` (alias: `link`). External `http://` and `https://` links automatically receive `rel="noopener noreferrer"`.
* **`width`** *(optional)*: Explicit intrinsic `width` attribute on `<img>` to prevent cumulative layout shift.
* **`height`** *(optional)*: Explicit intrinsic `height` attribute on `<img>` to prevent cumulative layout shift.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the grid in `<div class="wp-block-group is-style-dark">` and adds `.is-style-dark` to `.fau-logo-grid`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_logo_grid %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Dark Mode Partner Grid With White SVG Logos & items Alias (items, dark=true)" level="h3" %}

Demonstrates `dark=true` using white SVG wordmarks (`/assets/images/Logo-white.svg`) alongside the `items` parameter alias and `link` / `name` item aliases.

{% include components/logo-grid.html items=page.logos_dark dark=true %}

{% capture code_dark %}
```yaml
---
logos_dark:
  - image: "/assets/images/Logo-white.svg"
    alt: "Friedrich-Alexander-Universität Erlangen-Nürnberg"
    url: "https://fau.eu"
    width: 150
    height: 58
  - image: "/assets/images/logo-1.webp"
    alt: "Partner Institution 1"
    url: "https://fau.eu"
  - image: "/assets/images/logo-2.webp"
    alt: "Partner Institution 2"
---
```

```liquid
{% raw %}{% include components/logo-grid.html
   items=page.logos_dark
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


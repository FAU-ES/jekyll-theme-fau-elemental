---
layout: page
title: "Portal Menu"
permalink: /includes/portal-menu/
portal_custom:
  - title: "Faculty of Engineering"
    url: "/includes/"
    image: "/assets/images/hero-faculty-tf.webp"
    children:
      - title: "Department of Computer Science"
        url: "/includes/"
      - title: "Electrical Engineering"
        url: "/includes/"
      - title: "Materials Science"
        url: "/includes/"
  - title: "Student Portal & Campus"
    url: "/includes/"
    image: "/assets/images/hero-portal.webp"
    children:
      - title: "Degree Programs"
        url: "/includes/"
      - title: "International Students"
        url: "/includes/"
  - title: "University Profile"
    url: "/includes/"
    image: "/assets/images/hero-fau.webp"
---

{% include components/portal-menu.html items=page.portal_custom %}

{% capture code_primary %}
```yaml
---
portal_custom:
  - title: "Faculty of Engineering"
    url: "/includes/"
    image: "/assets/images/hero-faculty-tf.webp"
    children:
      - title: "Department of Computer Science"
        url: "/includes/"
      - title: "Electrical Engineering"
        url: "/includes/"
      - title: "Materials Science"
        url: "/includes/"
  - title: "Student Portal & Campus"
    url: "/includes/"
    image: "/assets/images/hero-portal.webp"
    children:
      - title: "Degree Programs"
        url: "/includes/"
      - title: "International Students"
        url: "/includes/"
  - title: "University Profile"
    url: "/includes/"
    image: "/assets/images/hero-fau.webp"
---
```

```liquid
{% raw %}{% include components/portal-menu.html
   items=page.portal_custom
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Portal Menu** component (`_includes/components/portal-menu.html`) renders a structured hierarchical navigation grid (`<nav class="fau-portal-menu">` containing `<ul class="menu">` of `.fau-portal-item` cards) for landing pages, faculty portals, and section overviews. Each portal card pairs an optional thumbnail image (`.fau-portal-thumbnail`, resolved automatically from `item.image`, the target page's `teaser_image` / `image` front matter, or `site.fau_theme.fallback_image`) with a primary arrow link and an optional nested list of `children` sub-links (`show_subs`). It supports hiding thumbnails (`no_thumbs=true`), hiding sub-menus (`show_subs=false`), and dark FAU-Blue sections (`dark=true`). It originates from the WordPress theme **FAU-Elemental** (`fau-elemental/fau-portal-menu`).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: Portal card thumbnails render inside `.fau-portal-thumbnail` at `16:9` / `3:2` landscape card proportions across the responsive portal grid.
* **Aspect ratio & cropping**: Images use `object-fit: cover`; supply landscape photographs (`16:9` or `3:2`, at least `600px × 400px`) via `item.image` or target page `teaser_image`.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/portal-menu.html`:

{% capture params_portal_menu %}
**`items`** *(required)*: Array of portal menu objects defined in page front matter or a `_data` file (such as `site.data.navigation.main_menu`). Each item supports:
* **`title`** *(required)*: Top-level portal card heading link text.
* **`url`** *(required)*: Top-level target URL, processed with `relative_url`. Also used to auto-lookup `teaser_image` or `image` from matching `site.pages` when `item.image` is omitted.
* **`image`** *(optional)*: Explicit thumbnail image path or URL, processed with `relative_url`. Falls back to the matched target page's `teaser_image` / `image`, and finally to `site.fau_theme.fallback_image` (`/assets/images/fallback.jpg`).
* **`children`** *(optional)*: Array of sub-navigation objects (`title`, `url`) rendered as a nested `<ul>` beneath the top-level link when `show_subs` is `true`.

**`show_subs`** *(optional)*: Boolean (`true` / `false`, default `true`). Controls whether each item's `children` sub-links are rendered.

**`no_thumbs`** *(optional)*: Boolean (`true` / `false`, default `false`). Suppresses `.fau-portal-thumbnail` across all items for compact link-only portal cards.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the menu in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue sections.
{% endcapture %}
{% include elements/alert.html style="info" content=params_portal_menu %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Top-Level Only With Auto-Resolved Page Thumbnails & Dark Mode (items=site.data.navigation.main_menu, show_subs=false, dark=true)" level="h3" %}

Demonstrates passing `site.data.navigation.main_menu` directly, hiding `children` with `show_subs=false`, automatic thumbnail lookup from matching `site.pages` / fallback image, and `dark=true`.

{% include components/portal-menu.html items=site.data.navigation.main_menu show_subs=false dark=true %}

{% capture code_no_subs_dark %}
```liquid
{% raw %}{% include components/portal-menu.html
   items=site.data.navigation.main_menu
   show_subs=false
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_no_subs_dark %}{% include components/details.html summary="Show code" content=code_no_subs_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_no_subs_dark %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Compact Text-Only Portal Cards With Sub-Links (no_thumbs=true, show_subs=true)" level="h3" %}

Demonstrates `no_thumbs=true` with `show_subs=true` for clean, high-density directory navigation without thumbnail images.

{% include components/portal-menu.html items=page.portal_custom no_thumbs=true show_subs=true %}

{% capture code_no_thumbs_subs %}
```liquid
{% raw %}{% include components/portal-menu.html
   items=page.portal_custom
   no_thumbs=true
   show_subs=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_no_thumbs_subs %}{% include components/details.html summary="Show code" content=code_no_thumbs_subs %}{% endcapture %}
{% include elements/alert.html style="example" content=details_no_thumbs_subs %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Compact Text-Only Portal Cards Without Sub-Links in Dark Mode (no_thumbs=true, show_subs=false, dark=true)" level="h3" %}

Demonstrates combining `no_thumbs=true`, `show_subs=false`, and `dark=true` for minimal top-level portal tiles on dark FAU-Blue sections.

{% include components/portal-menu.html items=site.data.navigation.main_menu no_thumbs=true show_subs=false dark=true %}

{% capture code_no_thumbs_dark %}
```liquid
{% raw %}{% include components/portal-menu.html
   items=site.data.navigation.main_menu
   no_thumbs=true
   show_subs=false
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_no_thumbs_dark %}{% include components/details.html summary="Show code" content=code_no_thumbs_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_no_thumbs_dark %}


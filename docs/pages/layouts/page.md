---
layout: page
title: "Page Layout"
permalink: /layouts/page/
image: "/assets/images/Default_FAU_Schloss_blau.webp"
image_alt: "Schloss Erlangen"
---


{% include components/meta-headline.html
   text="The page content starts here"
%}

## Description

This page itself is rendered with **`layout: page`** (`_layouts/page.html`). It is the standard layout for general content, documentation, and subpages across the site, rendering `<section class="hero-page">` (via `_includes/components/hero-page.html`) with an optional wide featured image and page `<h1>` title above a single-column `.wp-block-post-content` flow container. Setting `hide_hero: true` suppresses the built-in title banner when a page supplies its own custom top block.

## Front-Matter Configuration

```yaml
---
layout: page
title: "Page Layout (layout: page)"
permalink: /about/
image: "/assets/images/Default_FAU_Schloss_blau.webp"
image_alt: "Schloss Erlangen"
hide_hero: false
---
```

## Front-Matter YAML Keys

Keys supported in the front matter of pages using `layout: page`:

{% capture params_layout_page %}
* **`layout`** *(required)*: Must be `"page"` to use `_layouts/page.html`.
* **`title`** *(required)*: Page title rendered inside `<h1 id="pagetitle" class="wp-block-post-title">`.
* **`image`** *(optional)*: Featured banner image path rendered inside `.faue-featured-image` above the page title (processed with `relative_url`).
* **`image_alt`** *(optional)*: Accessible alternative text for `image` (defaults to `page.title`).
* **`hide_hero`** *(optional)*: Boolean (`true` / `false`, default `false`). When `true`, omits `_includes/components/hero-page.html` completely.
* **`website_type`** *(optional)*: Inherited from `default.html`; overrides `site.fau_theme.website_type` on `<body>`.
* **`faculty`** *(optional)*: Inherited from `default.html`; overrides `site.fau_theme.faculty` (`"phil"`, `"rw"`, `"med"`, `"nat"`, `"tf"`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_layout_page %}


{% include components/meta-headline.html
   text="The page content ends here"
%}

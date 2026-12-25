---
layout: home
title: "Home layout: FAU type"
permalink: /layouts/home/fau/
website_type: "fau"
hero:
  type: "fau"
  title: "Home layout: FAU type"
  description: "Friedrich-Alexander-Universität Erlangen-Nürnberg — Innovation, Diversity, and Passion since 1743."
  button_text: "Back to Home Layouts"
  button_url: "/layouts/home/"
  image: "/assets/images/Default_FAU_Schloss_blau.webp"
  image_alt: "Schloss Erlangen"
---


{% include components/meta-headline.html
   text="The page content starts here"
%}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

This page itself is rendered with **`layout: home`** and **`hero.type: "fau"`** (`_layouts/home.html` + `_includes/components/hero-fau.html`). It produces a full-bleed cover banner with a dark gradient scrim (`has-background-dim`) and an inverted dark-mode content box (`hero-content is-style-dark`) containing a large display headline, optional lead text, and a tertiary arrow link. It is intended exclusively for the central FAU university portal (`website_type: "fau"`). When `hero.image` is omitted, it automatically falls back to `/assets/images/hero-faculty-<faculty>.webp` (or `/assets/images/hero-faculty.webp` for `med`/`nat`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Front-Matter Configuration

```yaml
---
layout: home
website_type: "fau"
hero:
  type: "fau"
  title: "Knowledge in Motion"
  description: >
    Friedrich-Alexander-Universität Erlangen-Nürnberg —
    Innovation, Diversity, and Passion since 1743.
  button_text: "Explore FAU"
  button_url: "/about/"
  image: "/assets/images/Default_FAU_Schloss_blau.webp"
  image_alt: "Schloss Erlangen"
---
```

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Front-Matter YAML Keys

Parameters accepted under `hero:` when `layout: home` and `hero.type: "fau"`:

{% capture params_hero_fau %}
* **`layout`** *(required)*: Must be `"home"` so `_layouts/home.html` renders the front-page hero and `_layouts/default.html` adds `home has-hero-block` to `<body>`.
* **`website_type`** *(optional)*: Set to `"fau"` on central university pages (`fauorg-home` body class).
* **`hero.type`** *(required)*: Set to `"fau"` to render `hero-fau.html`.
* **`hero.title`** *(optional)*: Main `<h1>` display headline (falls back to `page.title`, then `site.title`).
* **`hero.description`** *(optional)*: Lead paragraph below the headline (alias: `hero.subtitle`; hidden on small mobile screens via `.hero-mobile-optional`).
* **`hero.button_text`** *(optional)*: Label for the tertiary arrow button (alias: `hero.link_text`; rendered only when both `button_text` and `button_url` are set).
* **`hero.button_url`** *(optional)*: Destination URL for the tertiary button (alias: `hero.link_url`; processed with `relative_url`).
* **`hero.image`** *(optional)*: Cover background image path. Defaults to `/assets/images/hero-faculty-phil.webp` (`phil`), `/assets/images/hero-faculty-rw.webp` (`rw`), `/assets/images/hero-faculty-tf.webp` (`tf`), or `/assets/images/hero-faculty.webp` (`med`, `nat`, or fallback).
* **`hero.image_alt`** *(optional)*: Accessible alternative text for the cover image (defaults to `""`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_hero_fau %}


{% include components/meta-headline.html
   text="The page content ends here"
%}

---
layout: home
title: "Home layout: chair type"
permalink: /layouts/home/chair/
website_type: "chair"
faculty: "nat"
hero:
  type: "chair"
  title: "Home layout: chair type"
  description: "Numerical optimization, partial differential equations, and scientific computing at the Department of Mathematics."
  button_text: "Back to Home Layouts"
  button_url: "/layouts/home/"
---


{% include components/meta-headline.html
   text="The page content starts here"
%}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

This page itself is rendered with **`layout: home`** and **`hero.type: "chair"`** (`_layouts/home.html` + `_includes/components/hero-chair.html`), which is also the default hero whenever `hero.type` is omitted. It renders a split layout (`hero-chair-cooperation`) pairing an FAU-Blue content column and secondary outline button (`is-style-secondary`) on the left with a faculty-accented cover image on the right. It is intended for chairs, institutes, research groups (`website_type: "chair"`), and cooperation portals (`website_type: "cooperation"`). When `hero.image` is omitted, it defaults to `/assets/images/hero-faculty-<faculty>.webp` based on `page.faculty` or `site.fau_theme.faculty`.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Front-Matter Configuration

```yaml
---
layout: home
website_type: "chair"
faculty: "nat"
hero:
  type: "chair"
  title: "Chair of Applied Mathematics"
  description: >
    Numerical optimization, partial differential equations,
    and scientific computing at the Department of Mathematics.
  button_text: "Research & Teaching"
  button_url: "/research/"
  # Optional image override (defaults to /assets/images/hero-faculty-<faculty>.webp):
  # image: "/assets/images/hero-faculty.webp"
  image_alt: "Department of Mathematics Building"
---
```

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Front-Matter YAML Keys

Parameters accepted under `hero:` when `layout: home` and `hero.type: "chair"`:

{% capture params_hero_chair %}
* **`layout`** *(required)*: Must be `"home"`.
* **`website_type`** *(optional)*: Set to `"chair"` (`fauorg-unterorg`, default) or `"cooperation"` (`fauorg-kooperation`).
* **`faculty`** *(optional)*: Overrides `site.fau_theme.faculty` (`"phil"`, `"rw"`, `"med"`, `"nat"`, `"tf"`, default `"tf"`), controlling the accent border and default cover image.
* **`hero.type`** *(optional)*: Defaults to `"chair"` when omitted; renders `hero-chair.html` and adds `has-hero-block` to `<body>`.
* **`hero.title`** *(optional)*: Main `<h1>` headline (falls back to `page.title`, then `site.title`).
* **`hero.description`** *(optional)*: Lead paragraph below the headline (alias: `hero.subtitle`).
* **`hero.button_text`** *(optional)*: Label for the secondary outline button (`is-style-secondary`; alias: `hero.link_text`).
* **`hero.button_url`** *(optional)*: Destination URL for the secondary button (alias: `hero.link_url`).
* **`hero.image`** *(optional)*: Cover image path. Defaults to `/assets/images/hero-faculty-phil.webp` (`phil`), `/assets/images/hero-faculty-rw.webp` (`rw`), `/assets/images/hero-faculty-tf.webp` (`tf`), or `/assets/images/hero-faculty.webp` (`med`/`nat`).
* **`hero.image_alt`** *(optional)*: Accessible alternative text for the cover image (defaults to `""`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_hero_chair %}


{% include components/meta-headline.html
   text="The page content ends here"
%}

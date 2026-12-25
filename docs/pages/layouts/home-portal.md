---
layout: home
title: "Home layout: portal"
permalink: /layouts/home/portal/
hero:
  type: "portal"
  title: "Home layout: portal"
  description: "Orientation, degree finder, application deadlines, and campus life for prospective students from around the world."
  button_text: "Back to Home Layouts"
  button_url: "/layouts/home/"
---


{% include components/meta-headline.html
   text="The page content starts here"
%}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

This page itself is rendered with **`layout: home`** and **`hero.type: "portal"`** (`_layouts/home.html` + `_includes/components/hero-portal.html`). It renders a balanced two-column split (`hero-portal`) with a page title (`wp-block-post-title`), lead description (`post-description`), and tertiary arrow button on the left paired with a full-height cover image on the right. It is designed for thematic entry portals, student information hubs, and overview landing pages. When `hero.image` is omitted, it defaults to `/assets/images/hero-portal.webp`.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Front-Matter Configuration

```yaml
---
layout: home
hero:
  type: "portal"
  title: "Studying at FAU"
  description: >
    Orientation, degree finder, application deadlines, and
    campus life for prospective students from around the world.
  button_text: "Browse Degree Programs"
  button_url: "/programs/"
  # Optional image override (defaults to /assets/images/hero-portal.webp):
  # image: "/assets/images/hero-portal.webp"
  image_alt: "Students at FAU Erlangen-Nürnberg"
---
```

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Front-Matter YAML Keys

Parameters accepted under `hero:` when `layout: home` and `hero.type: "portal"`:

{% capture params_hero_portal %}
* **`layout`** *(required)*: Must be `"home"`.
* **`hero.type`** *(required in `layout: home`)*: Set to `"portal"` to render `hero-portal.html` (note: in `layout: portal`, `hero-portal.html` is always used whenever `hero:` is present).
* **`hero.title`** *(optional)*: Main `<h1>` headline (falls back to `page.title`, then `site.title`).
* **`hero.description`** *(optional)*: Lead paragraph below the headline (alias: `hero.subtitle`).
* **`hero.button_text`** *(optional)*: Label for the tertiary arrow button (alias: `hero.link_text`).
* **`hero.button_url`** *(optional)*: Destination URL for the tertiary button (alias: `hero.link_url`).
* **`hero.image`** *(optional)*: Cover image path (defaults to `"/assets/images/hero-portal.webp"`).
* **`hero.image_alt`** *(optional)*: Accessible alternative text for the cover image (defaults to `"Students at FAU Erlangen-Nürnberg"`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_hero_portal %}



{% include components/meta-headline.html
   text="The page content ends here"
%}

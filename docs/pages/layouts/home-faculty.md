---
layout: home
title: "Home layout: faculty type"
permalink: /layouts/home/faculty/
website_type: "faculty"
faculty: "tf"
hero:
  type: "faculty"
  title: "Home layout: faculty type"
  description: "Cutting-edge research and degree programs in computer science, electrical engineering, materials science, and mechanical engineering."
  button_text: "Back to Home Layouts"
  button_url: "/layouts/home/"
---


{% include components/meta-headline.html
   text="The page content starts here"
%}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

This page itself is rendered with **`layout: home`** and **`hero.type: "faculty"`** (`_layouts/home.html` + `_includes/components/hero-faculty.html`). It produces a wide split banner (`hero-faculty-other`) featuring a solid faculty-colored content panel on the left, a diagonal color transition band (`hero-faculty-bg-left`), a cover photograph on the right, and a tertiary arrow action link. It is designed for the five FAU faculties (`website_type: "faculty"`) as well as central institutions and service units (`website_type: "other"`). Its background color and default image automatically adapt to `page.faculty` or `site.fau_theme.faculty` (`phil`, `rw`, `med`, `nat`, `tf`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Front-Matter Configuration

```yaml
---
layout: home
website_type: "faculty"
faculty: "tf"
hero:
  type: "faculty"
  title: "Faculty of Engineering"
  description: >
    Cutting-edge research and degree programs in computer
    science, electrical engineering, and materials science.
  button_text: "Departments & Institutes"
  button_url: "/departments/"
  # Optional image override (defaults to /assets/images/hero-faculty-<faculty>.webp):
  # image: "/assets/images/hero-faculty-tf.webp"
  image_alt: "Südgelände Engineering Campus"
---
```

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Front-Matter YAML Keys

Parameters accepted under `hero:` when `layout: home` and `hero.type: "faculty"` or `"other"`:

{% capture params_hero_faculty %}
* **`layout`** *(required)*: Must be `"home"`.
* **`website_type`** *(optional)*: Set to `"faculty"` (`fauorg-fakultaet`) or `"other"` (`fauorg-sonstige`).
* **`faculty`** *(optional)*: Overrides `site.fau_theme.faculty` (`"phil"`, `"rw"`, `"med"`, `"nat"`, `"tf"`, default `"tf"`), setting both the faculty accent color and the default cover image.
* **`hero.type`** *(required)*: Set to `"faculty"` or `"other"` to render `hero-faculty.html` and add `has-hero-block` to `<body>`.
* **`hero.title`** *(optional)*: Main `<h1>` headline (falls back to `page.title`, then `site.title`).
* **`hero.description`** *(optional)*: Lead paragraph below the headline (alias: `hero.subtitle`).
* **`hero.button_text`** *(optional)*: Label for the tertiary arrow button (alias: `hero.link_text`).
* **`hero.button_url`** *(optional)*: Destination URL for the tertiary button (alias: `hero.link_url`).
* **`hero.image`** *(optional)*: Cover image path. Defaults to `/assets/images/hero-faculty-phil.webp` (`phil`), `/assets/images/hero-faculty-rw.webp` (`rw`), `/assets/images/hero-faculty-tf.webp` (`tf`), or `/assets/images/hero-faculty.webp` (`med`/`nat`).
* **`hero.image_alt`** *(optional)*: Accessible alternative text for the cover image (defaults to `""`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_hero_faculty %}


{% include components/meta-headline.html
   text="The page content ends here"
%}

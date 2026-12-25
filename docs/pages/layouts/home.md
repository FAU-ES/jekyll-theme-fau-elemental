---
layout: portal
title: "Home Layout"
permalink: /layouts/home/
no_thumbs: true
portal_items:
  - title: "FAU Hero"
    url: "/layouts/home/fau/"
    description: "Full-bleed dark-overlay cover hero reserved for the central FAU university homepage."
  - title: "Faculty Hero"
    url: "/layouts/home/faculty/"
    description: "Split diagonal hero with faculty accent band for faculty websites and central facilities (other)."
  - title: "Chair Hero"
    url: "/layouts/home/chair/"
    description: "Default split hero with secondary outline button for chairs, institutes, research groups, and cooperations."
  - title: "Portal Hero"
    url: "/layouts/home/portal/"
    description: "Two-column split hero with tertiary action link for thematic entry portals and landing pages."
---

## Description

The **`home`** layout (`_layouts/home.html`) powers the site front page (`index.md` / `index.html`). It operates in two modes controlled by `show_posts` (or `site.fau_theme.show_posts_on_front`): **hero landing-page mode** (`show_posts: false`, default), which renders one of four organizational hero banners (`fau`, `faculty`, `chair`, or `portal`) above free-form page content, and **blog homepage mode** (`show_posts: true`), which renders a blog header and `archive-grid.html` post feed. It originates from the WordPress theme **FAU-Elemental** (`front-page.php` / `home.php`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Front-Matter YAML Keys

Keys supported in the front matter of pages using `layout: home`:

{% capture params_home %}
**Mode & Organizational Context:**
* **`layout`** *(required)*: Must be set to `"home"`.
* **`show_posts`** *(optional)*: Boolean (`true` / `false`; falls back to `site.fau_theme.show_posts_on_front`, default `false`). When `true`, renders a blog post index (`archive-grid.html`) instead of a hero banner.
* **`website_type`** *(optional)*: Overrides `site.fau_theme.website_type` on `<body>` (`"fau"`, `"faculty"`, `"chair"`, `"cooperation"`, `"cooperation-external"`, or `"other"`).
* **`faculty`** *(optional)*: Overrides `site.fau_theme.faculty` (`"phil"`, `"rw"`, `"med"`, `"nat"`, `"tf"`), controlling both the faculty accent palette and the default hero background image.

**Blog Mode Keys (`show_posts: true`):**
* **`title`** *(optional)*: Blog heading (falls back to `site.fau_theme.blog_homepage_title`, then `site.title`).
* **`tagline`** *(optional)*: Subtitle below the blog heading (falls back to `site.description`).

**Hero Mode Keys (`show_posts: false`):**
* **`hero`** *(optional)*: Mapping configuring the front-page hero banner:
  * **`type`** *(optional)*: Selects the hero variant: `"chair"` *(default)*, `"faculty"`, `"other"`, `"portal"`, or `"fau"`.
  * **`title`**, **`description`**, **`button_text`**, **`button_url`**, **`image`**, **`image_alt`**: Hero content fields documented on each hero subpage below.
{% endcapture %}
{% include elements/alert.html style="info" content=params_home %}


---
layout: portal
title: "Portal Layout"
permalink: /layouts/portal/
show_subs: true
no_thumbs: true
hero:
  title: "Portal Layout (layout: portal)"
  description: "Combines a two-column portal hero with an automated multi-column navigation grid."
  button_text: "Back to All Layouts"
  button_url: "/layouts/"
portal_items:
  - title: "Style & Typography"
    url: "/style/typography/"
    description: "Headings, intro paragraphs, buttons, and dark-mode inversion."
    children:
      - title: "Lists"
        url: "/style/lists/"
      - title: "Tables"
        url: "/style/tables/"
  - title: "Layout Tools & Composition"
    url: "/style/layout-tools/"
    description: "Multi-column splits, media-text blocks, separators, and composite patterns."
    children:
      - title: "Composition"
        url: "/style/composition/"
---


{% include components/meta-headline.html
   text="The page content starts here"
%}

## Description

This page itself is rendered with **`layout: portal`** (`_layouts/portal.html`). Built for top-level navigation hubs and thematic entry pages, it pairs either a two-column portal hero (`_includes/components/hero-portal.html`, when `hero:` is defined) or a clean `.portal-page__header` `<h1>` with an automated card grid (`_includes/components/portal-menu.html`) sourced from `page.portal_items`, a named menu in `site.data.navigation`, or `site.data.navigation.main_menu`.

## Front-Matter Configuration

```yaml
---
layout: portal
title: "Portal Layout"
permalink: /departments/
show_subs: true
no_thumbs: false
is_dark: false
hero:
  title: "Departments & Institutes"
  description: "Overview of all chairs and research units."
  button_text: "Study Programs"
  button_url: "/programs/"
  image: "/assets/images/hero-portal.webp"
# Source menu items from front matter OR a key in _data/navigation.yml:
portal_menu: "main_menu"
---
```

<hr>

## Front-Matter YAML Keys

Keys supported in the front matter of pages using `layout: portal`:

{% capture params_layout_portal %}
* **`layout`** *(required)*: Must be `"portal"` to use `_layouts/portal.html`.
* **`hero`** *(optional)*: Mapping passed to `_includes/components/hero-portal.html` (`title`, `description`, `button_text`, `button_url`, `image`, `image_alt`). When omitted, renders `<header class="portal-page__header">` unless `hide_title: true`.
* **`hide_title`** *(optional)*: Boolean (`true` / `false`, default `false`). Hides `.portal-page__header` when `hero` is omitted.
* **`portal_items`** *(optional)*: Explicit array of navigation cards (`title`, `url`, `description`, `image`, `children`). Takes precedence over `portal_menu`.
* **`portal_menu`** *(optional)*: Key name inside `site.data.navigation` (e.g., `"main_menu"`). Defaults to `site.data.navigation.main_menu` when neither `portal_items` nor `portal_menu` is specified.
* **`show_subs`** *(optional)*: Boolean (`true` / `false`, default `true`). Displays child links beneath each portal card.
* **`no_thumbs`** *(optional)*: Boolean (`true` / `false`, default `false`). Hides card thumbnail images when `true`.
* **`is_dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps `portal-menu.html` in `<div class="wp-block-group is-style-dark">`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_layout_portal %}


{% include components/meta-headline.html
   text="The page content ends here"
%}

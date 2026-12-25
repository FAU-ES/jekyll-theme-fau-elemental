---
layout: post
title: "Post Layout"
permalink: /layouts/post/
date: 2026-12-15 10:00:00 +0100
last_updated: 2026-12-20 14:30:00 +0100
categories:
  - "Research"
  - "Announcements"
tags:
  - "FAU-Elemental"
  - "Jekyll"
author: "RRZE Web Team"
image: "/assets/images/hero-faculty-tf.webp"
image_alt: "Faculty of Engineering Campus"
---


{% include components/meta-headline.html
   text="The page content starts here"
%}

## Description

This page itself is rendered with **`layout: post`** (`_layouts/post.html`). Designed for news articles, press releases, and blog entries in `_posts/`, it renders `_includes/components/hero-post.html` at the top—displaying the formatted publication or update date, clickable category badges, `<h1>` post title, and optional full-width featured image—followed by `.wp-block-post-content` and the bottom author/tag footer (`_includes/components/post-meta.html`).

## Front-Matter Configuration

```yaml
---
layout: post
title: "New Research Center Opened at Südgelände"
date: 2026-12-15 10:00:00 +0100
last_updated: 2026-12-20 14:30:00 +0100
categories:
  - "Research"
  - "Announcements"
tags:
  - "FAU-Elemental"
  - "Jekyll"
author: "RRZE Web Team"
image: "/assets/images/hero-faculty-tf.webp"
image_alt: "Faculty of Engineering Campus"
show_categories: true
---
```
## Front-Matter YAML Keys

Keys supported in the front matter of posts using `layout: post`:

{% capture params_layout_post %}
* **`layout`** *(required)*: Must be `"post"` to use `_layouts/post.html`.
* **`title`** *(required)*: Post headline rendered inside `<h1 class="wp-block-post-title">`.
* **`date`** *(optional)*: Publication timestamp formatted in English (`15. December 2026`) or German (`15. Dezember 2026`) depending on `site.lang`.
* **`last_updated`** *(optional)*: Overrides `date` in the top post meta header when set.
* **`categories`** *(optional)*: List of category names rendered as pill links in `.post-categories`.
* **`show_categories`** *(optional)*: Boolean (`true` / `false`, default `true`). Set to `false` to hide the category list in `hero-post.html`.
* **`tags`** *(optional)*: List of tags rendered in `_includes/components/post-meta.html` below the article body.
* **`author`** *(optional)*: Author name or key displayed in `_includes/components/post-meta.html`.
* **`image`** *(optional)*: Full-width featured image path rendered inside `.wp-block-post-featured-image`.
* **`image_alt`** *(optional)*: Accessible alternative text for `image` (defaults to `page.title`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_layout_post %}



{% include components/meta-headline.html
   text="The page content ends here"
%}

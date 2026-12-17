---
layout: post
title: "Post Hero (hero-post)"
permalink: /heroes/hero-post/
date: 2026-12-12 10:00:00 +0100
last_updated: 2026-12-12 15:30:00 +0100
author: "Theme Documentation"
categories: ["Heroes", "Editorial"]
tags: ["hero-post", "featured-image", "post-meta"]
image: "/assets/images/logo.svg"
image_alt: "Post Hero Featured Image"
image_credits:
  - text: "FAU Erlangen-Nürnberg"
    url: "https://fau.de"
---

`layout: post` renders `components/hero-post.html` above the article body and `components/post-meta.html` + `components/copyright-info.html` below it.

## Key Features Demonstrated Above

* **Publication / Update Date**: Uses `page.last_updated` when set, falling back to `page.date` with localized English (`12. December 2026`) or German (`12. Dezember 2026`) formatting.
* **Category Pills**: Displays `page.categories` when `show_categories` is `true` (default). Set `show_categories: false` in front matter to hide category pills.
* **Full-Bleed Featured Image**: Renders `.wp-block-post-featured-image.alignfull` when `page.image` is defined, paired with `image_credits` at the bottom of the post.


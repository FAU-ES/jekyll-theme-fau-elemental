---
layout: post
title: "Text-Only Announcement Without Featured Image"
date: 2026-10-18 09:15:00 +0200
author: "Theme Maintainers"
categories: ["Testing", "Typography"]
tags: ["fallback", "no-image", "layout-debug"]
excerpt: "This post intentionally omits the image front matter key to test fallback behavior in teaser grids, news lists, archive views, and post heroes."
---

Not every news announcement or release note has an accompanying photograph or graphic.

When `page.image` is omitted:

1. `hero-post` renders a clean typographic header without an empty media container.
2. `teaser-grid` and `news` components either fall back to `fau_theme.fallback_image` or collapse the thumbnail slot depending on the `no_image` parameter.
3. `archive-grid` maintains consistent vertical rhythm across mixed cards with and without thumbnails.

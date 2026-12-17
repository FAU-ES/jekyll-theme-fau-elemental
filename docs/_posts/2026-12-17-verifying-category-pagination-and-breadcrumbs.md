---
layout: post
title: "Verifying Category Archive Pagination and Breadcrumb Trails"
date: 2026-12-17 08:30:00 +0100
author: "QA & Visual Debugging"
categories: ["Documentation", "Testing"]
tags: ["pagination", "categories", "breadcrumbs"]
image: "/assets/images/hero-faculty-tf.webp"
image_alt: "Category Pagination Verification"
excerpt: "Seventh post in the Documentation category, triggering page 2 generation at /documentation/page/2/ and testing category-based post breadcrumbs."
---

With seven posts assigned to the **Documentation** category:

1. `/documentation/` displays the 6 newest posts along with the `.fau-pagination` bar at the bottom.
2. `/documentation/page/2/` displays the 7th post (`Getting Started with jekyll-theme-fau-elemental`) and links back to `/documentation/`.
3. Clicking any post shows `Start / Documentation / <Post Title>` in the breadcrumb trail while preserving the post's canonical URL.

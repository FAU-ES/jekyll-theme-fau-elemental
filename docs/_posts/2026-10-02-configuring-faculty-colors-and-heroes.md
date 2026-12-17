---
layout: post
title: "Configuring Faculty Colors and Hero Variants"
date: 2026-10-02 14:30:00 +0200
author: "Jane Doe"
categories: ["Guides", "Theming"]
tags: ["heroes", "faculties", "css-variables"]
image: "/assets/images/logo.svg"
image_alt: "Faculty Branding Preview"
excerpt: "Switch seamlessly between university, faculty, chair, and portal headers using fau_theme.faculty and page-level hero front matter."
---

Every FAU organizational unit maps to a dedicated color palette controlled by `fau_theme.faculty` in `_config.yml`:

* `phil` — Faculty of Humanities, Social Sciences, and Theology
* `rw` — Faculty of Business, Economics, and Law
* `med` — Faculty of Medicine
* `nat` — Faculty of Sciences
* `tf` — Faculty of Engineering

Combine `website_type` with page-level `hero:` front matter to switch between `hero-fau`, `hero-faculty`, `hero-chair`, `hero-portal`, `hero-page`, and `hero-post`.

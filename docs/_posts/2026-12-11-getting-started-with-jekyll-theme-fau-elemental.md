---
layout: post
title: "Getting Started with jekyll-theme-fau-elemental"
date: 2026-12-11 09:00:00 +0100
author: "RRZE Web Team"
categories: ["Documentation", "Guides"]
tags: ["installation", "gemfile", "quickstart"]
image: "/assets/images/hero-faculty-tf.webp"
image_alt: "Südgelände Campus Erlangen"
excerpt: "Step-by-step setup guide for installing the theme gem, configuring _config.yml, and verifying your first local build."
---

To bootstrap a new static website with **jekyll-theme-fau-elemental**, add the gem to your `Gemfile` and set `theme: jekyll-theme-fau-elemental` in `_config.yml`.

## Minimal Setup Checklist

1. Configure `fau_theme.website_type` (`chair`, `faculty`, `fau`, `other`, or `cooperation`).
2. Select your institutional color scheme via `fau_theme.faculty` (`phil`, `rw`, `med`, `nat`, or `tf`).
3. Create `/imprint/`, `/privacy/`, and `/accessibility/` pages backed by `legal.preset`.

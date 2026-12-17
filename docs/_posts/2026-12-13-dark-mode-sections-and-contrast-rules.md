---
layout: post
title: "Dark Mode Sections and Seamless Contrast Rules"
date: 2026-12-13 11:15:00 +0100
author: "Accessibility Team"
categories: ["Documentation"]
tags: ["dark-mode", "contrast", "css"]
image: "/assets/images/hero-fau.webp"
image_alt: "FAU Corporate Design Contrast"
excerpt: "Combine dark=true includes or .wp-block-group.is-style-dark wrappers to alternate light and FAU-blue bands without visual seams."
---

FAU-Elemental supports two complementary ways to place components on dark FAU-blue (`#04316a`) surfaces:

1. **Component-level `dark=true`**: Pass `dark=true` to standalone includes like `big-teaser.html`, `teaser-grid.html`, `gallery.html`, or `details.html`.
2. **Multi-block `.wp-block-group.is-style-dark` wrapper**: Wrap multiple headings, paragraphs, buttons, and components inside a single `.wp-block-group.is-style-dark` container so adjacent blocks share one continuous background without white horizontal gaps.

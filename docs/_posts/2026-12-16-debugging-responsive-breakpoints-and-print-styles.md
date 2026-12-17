---
layout: post
title: "Debugging Responsive Breakpoints and Print Styles"
date: 2026-12-16 16:20:00 +0100
author: "QA & Visual Debugging"
categories: ["Documentation", "Testing"]
tags: ["responsive", "breakpoints", "print"]
excerpt: "Key viewport widths (393px, 768px, 1080px, 1440px, 1920px) and print stylesheet behaviors to check when modifying component CSS."
---

This post intentionally omits `image` so you can also verify mixed image / no-image rows on `/documentation/` and `/documentation/page/2/`.

## Key Breakpoints in FAU-Elemental

* **393px (`--xs`)**: Compact mobile padding, stacked portal cards, and bottom fixed utility navigation bar.
* **768px (`--sm`)**: Single-column mobile breadcrumb collapse and stacked media-text blocks.
* **1080px**: Header direct links collapse into the slide-over navigation drawer.
* **1440px / 1920px (`--md` / `--lg`)**: Full-bleed hero expansion and wide 1320px container alignment.

---
layout: post
title: "Introducing FAU Elemental for Jekyll"
date: 2026-09-15 10:00:00 +0200
author: "RRZE Web Team"
categories: ["Releases", "Architecture"]
tags: ["jekyll", "fau-elemental", "design-system"]
image: "/assets/images/logo.svg"
image_alt: "FAU Erlangen-Nürnberg Logo"
image_credits:
  - text: "FAU Erlangen-Nürnberg"
    url: "https://fau.de"
excerpt: "How jekyll-theme-fau-elemental brings the FAU corporate design, RRZE Elements Blocks, and RRZE Legal templates to static Jekyll websites."
---

The **FAU Elemental Jekyll** theme ports the official WordPress block theme (`FAU-Elemental`) and its companion plugins (`rrze-elements-blocks` and `rrze-legal`) into a self-contained Ruby gem for Jekyll 4.

## Key Design Goals

* **Zero external CDN dependencies** for core typography, icons, and layout stylesheets.
* **Modular Liquid includes** mirroring Gutenberg core blocks, theme components, and RRZE Elements Blocks.
* **Automated upstream synchronization** for legal templates (`Imprint`, `Privacy Policy`, and `Accessibility Statement`) via `scripts/generate-legal.py`.

> Static sites remain fast, secure, and accessible without sacrificing visual parity with central FAU web properties.

---
layout: post
title: "Syncing Upstream FAU-Elemental and RRZE-Legal Assets"
date: 2026-12-15 15:45:00 +0100
author: "Theme Maintainers"
categories: ["Documentation", "Architecture"]
tags: ["upstream", "sync", "rrze-legal"]
image: "/assets/images/logo.svg"
image_alt: "FAU Logo"
excerpt: "How the repository tracks upstream WordPress theme and plugin releases under upstream/ and regenerates Jekyll assets deterministically."
---

To keep visual styling and legal wording synchronized with FAU's central WordPress ecosystem, upstream sources are vendored under `upstream/`:

* `upstream/FAU-Elemental` — Core corporate design CSS, fonts, and SVG icons.
* `upstream/rrze-elements-blocks` — Interactive block stylesheets, scripts, Material Symbols, Font Awesome, and EU AI icons.
* `upstream/rrze-legal` — Bilingual German and English templates for Imprint, Privacy Policy, and Accessibility Statement.

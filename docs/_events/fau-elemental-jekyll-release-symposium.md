---
title: "FAU-Elemental Jekyll Theme Architecture & Migration Workshop"
start: "2026-12-22 09:30"
end: "2026-12-22 17:00"
all_day: false
location: "RRZE Seminarraum 2.049, Martensstraße 1, 91058 Erlangen"
vc_url: "https://zoom-x.de"
prices: "Open-source workshop (free for FAU chairs, institutes, and webmasters)"
registration_url: "https://github.com"
featured: true
image: "/assets/images/hero-faculty-tf.webp"
image_alt: "FAU Faculty of Engineering campus in Erlangen"
image_caption: "Erlangen Südgelände — Static Site Architecture Showcase"
categories: ["Theme Architecture", "Documentation"]
tags: ["Jekyll", "FAU-Elemental", "Liquid"]
downloads:
  - title: "Theme Configuration & Asset Mapping Reference"
    url: "/assets/images/hero-faculty-tf.webp"
---

A full-day technical walkthrough demonstrating how `jekyll-theme-fau-elemental` reproduces the WordPress **FAU-Elemental** block theme, **rrze-elements-blocks**, **rrze-legal**, and **rrze-calendar** in static Jekyll builds without requiring PHP or a database.

### Session Breakdown

* **09:30 – 11:00:** Upstream CSS & SVG Asset Synchronization (`theme.css`, `wp-block-library.css`, and `{% raw %}{% icon %}{% endraw %}` inline SVG / CSS-mask rendering)
* **11:15 – 13:00:** Porting WordPress Block DOM Structures (`hero-chair`, `iconbox`, `facts-grid`, `featured-event-teaser`, and `.is-style-dark` surfaces)
* **14:00 – 15:30:** Build-Time Ruby Plugins (`IconTag` argument parsing and `FileMetadataFilter` automatic file-size & MIME detection)
* **15:45 – 17:00:** Static Collection Workflows (`_events` front matter schema, `rrze-event-details` sidebar, and client-side `.ics` calendar export)

---
layout: post
title: "Client-Side Search Index Architecture"
date: 2026-12-14 14:00:00 +0100
author: "RRZE Web Team"
categories: ["Documentation", "Architecture"]
tags: ["search", "json", "performance"]
image: "/assets/images/Demo-Cover.webp"
image_alt: "Search Architecture Diagram"
excerpt: "How search.json and components/global-search.html deliver instant full-text filtering across pages and posts without server-side dependencies."
---

Static Jekyll deployments cannot execute server-side PHP or database queries. Instead, `search.json` compiles titles, URLs, dates, categories, thumbnails, and normalized body text at build time.

When a visitor opens the header search modal or visits `/search/`, `global-search.html` fetches `search.json` once and filters matching pages and posts immediately in the browser.

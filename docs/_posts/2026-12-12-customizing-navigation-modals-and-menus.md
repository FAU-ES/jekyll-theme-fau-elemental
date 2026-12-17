---
layout: post
title: "Customizing Navigation Modals and Menus"
date: 2026-12-12 10:30:00 +0100
author: "Theme Maintainers"
categories: ["Documentation"]
tags: ["navigation", "menus", "yaml"]
image: "/assets/images/hero-portal.webp"
image_alt: "Navigation and Portal Structure"
excerpt: "How _data/navigation.yml drives the top bar direct links, multi-level flyout drawers, services drawer, and footer columns."
image_credits:
  - text: "Apple AD"
    url: "https://fau.de"
---

All header, drawer, search, and footer menus are configured declaratively inside `_data/navigation.yml`.

## Supported Menu Keys

* `header_direct_links` — Quick top-level links displayed beside the menu toggle button.
* `main_menu` — Multi-level hierarchical navigation rendered inside the slide-over navigation drawer.
* `services_menu` — Secondary institutional links shown in the top utility bar.
* `footer_important_links` & `footer_menu` — Instance footer links and legal navigation links.

## This post also tests whether image credits render properly with posts

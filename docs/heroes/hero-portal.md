---
layout: portal
title: "Portal Hero (hero-portal)"
permalink: /heroes/hero-portal/
portal_menu: "main_menu"
show_subs: true
hero:
  title: "Portal Landing Hero"
  description: "Two-column portal hero paired automatically with portal-menu navigation cards when using layout: portal."
  button_text: "Back to Heroes Overview"
  button_url: "/heroes/"
---

{% include components/meta-headline.html text="Portal Layout & Hero Options" level="h2" %}

Pages using `layout: portal` automatically render `components/hero-portal.html` whenever `page.hero` is present, followed by `components/portal-menu.html`. You can control the grid via `portal_menu`, `portal_items`, `show_subs` (`true`/`false`), `no_thumbs` (`true`/`false`), and `is_dark` (`true`/`false`).


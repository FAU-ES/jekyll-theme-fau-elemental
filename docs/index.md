---
layout: home
title: "FAU Elemental Jekyll Theme"
quick_links:
  - title: "Site Configuration"
    excerpt: "Configure _config.yml, faculty branding, navigation, search, and pagination."
    url: "/configuration/site-configuration/"
  - title: "Layouts"
    excerpt: "Pre preset page layouts. "
    url: "/layouts/"
  - title: "Incude Components"
    excerpt: "See a list of components that can be included"
    url: "/includes/"
hero:
  type: chair
  title: "FAU Elemental Jekyll"
  description: "Jekyll port of FAU-Elemental,and related plugins: RRZE Elements Blocks, RRZE Legal, RRZE Calendar — documentation and live visual debugging suite."
  button_text: "Explore Configuration"
  button_url: "/configuration/"
  image: "/images/tropical_reef1_logo.png"
image_credits:
  - text: "Ignacio Palacios"
    url: "https://www.britannica.com/place/Great-Barrier-Reef#/media/1/242906/68647"
  - text: "Anna Merkel"
---
{% include components/meta-headline.html text="Documentation Portals" level="h2" %}
{% include components/big-button.html items=page.quick_links size="large" variant="filled" %}

{% include components/meta-headline.html text="Architecture Overview" level="h2" %}

This site serves both as the **documentation manual** and the **visual regression test suite** for `jekyll-theme-fau-elemental`. Every layout, hero, core block, custom component, `rrze-elements-blocks` widget, and `rrze-legal` template is rendered with multiple variants (dark/light surfaces, with/without images, varying item counts, and edge-case lengths).

{% include components/meta-headline.html text="Latest Release Notes & Guides" level="h2" %}
{% include components/teaser-grid.html items=site.posts variant="post" layout="3m" limit=3 heading_level="h3" %}


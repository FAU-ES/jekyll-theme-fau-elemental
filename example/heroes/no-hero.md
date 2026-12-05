---
layout: home
title: "Chair of Distributed Systems"
quick_links:
  - title: "Component Showcase"
    excerpt: "Inspect every FAU-Elemental component rendered in Jekyll."
    url: "/components/"
  - title: "Research Areas"
    excerpt: "Explore our projects in edge computing and fault-tolerant systems."
    url: "/research/"
  - title: "Latest News"
    excerpt: "Read announcements, grants, and upcoming symposia."
    url: "/news/"
---

{% include components/meta-headline.html text="Welcome" level="h1" %}
This landing page uses `layout: home` **without a hero block**. Notice how the header stays in `main-navigation--standard` mode with the compact FAU logo and chair title visible, and content starts immediately below the colored faculty bar.

{% include components/meta-headline.html text="Quick Navigation" level="h2" %}
{% include components/big-button.html items=page.quick_links size="large" variant="filled" %}

{% include components/meta-headline.html text="Latest News" level="h2" %}
{% include components/teaser-grid.html items=site.posts variant="post" layout="3m" limit=3 heading_level="h3" %}


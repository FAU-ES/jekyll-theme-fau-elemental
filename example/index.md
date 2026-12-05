---
layout: home
title: "Welcome to the Chair of Distributed Systems"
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
image_credits:
  - text: "FAU Erlangen-Nürnberg"
    url: "https://fau.de"
hero:
  type: chair
  title: "Chair of Distributed Systems"
  description: "Department of Computer Science · Faculty of Engineering at FAU Erlangen-Nürnberg"
  button_text: "Explore Research"
  button_url: "/research/"
---

{% include components/big-teaser.html
   headline="Advancing Resilient & Scalable Distributed Systems"
   text="Our group investigates fault-tolerant consensus, edge-cloud orchestration, and sustainable computing at FAU Erlangen-Nürnberg."
   link_text="Explore all UI components"
   link_url="/components/"
   image="/assets/images/logo.svg"
%}

{% include components/meta-headline.html text="Quick Navigation" level="h2" %}
{% include components/big-button.html items=page.quick_links size="large" variant="filled" %}

{% include components/meta-headline.html text="Upcoming Highlight Event" level="h2" %}
{% include components/featured-event-teaser.html
   title="FAU Winter Colloquium on Distributed AI 2026"
   description="Join researchers and industry guests at the Südgelände campus in Erlangen for keynotes and live demos."
   date="2026-12-15"
   button_text="View event details"
   url="/2026/12/01/winter-colloquium-2026/"
   image="/assets/images/logo.svg"
%}

{% include components/meta-headline.html text="Latest News" level="h2" %}
{% include components/teaser-grid.html items=site.posts variant="post" layout="3m" limit=3 heading_level="h3" %}


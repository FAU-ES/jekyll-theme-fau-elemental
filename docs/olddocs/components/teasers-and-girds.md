---
layout: page
title: "Teasers & Grids"
permalink: /components/teasers-and-grids/
---

{% include components/meta-headline.html text="1. Big Teaser — Light & Dark Variants" level="h2" %}
{% include components/big-teaser.html
   headline="Light Big Teaser with Action Link"
   teaser_text="Highlights a flagship initiative, lab, or study program with an overlapping headline card and faculty accent border."
   link_text="Explore Elements Blocks"
   link_url="/elements-blocks/"
   image="/assets/images/hero-faculty-tf.webp"
%}
{% include components/big-teaser.html
   headline="Dark Big Teaser (dark=true)"
   teaser_text="Setting dark=true wraps the teaser in a full-bleed dark-blue FAU section with inverted typography."
   link_text="Explore Configuration"
   link_url="/configuration/"
   image="/assets/images/hero-portal.webp"
   dark=true
%}

{% include components/meta-headline.html text="2. Featured Event Teaser — Light & Dark Variants" level="h2" %}
{% include components/featured-event-teaser.html
   title="FAU Winter Symposium on Distributed Systems 2026"
   description="Keynote talks, live architecture demonstrations, and poster sessions at the Südgelände campus in Erlangen."
   date="2026-12-18"
   button_text="View symposium details"
   url="/news/"
   image="/assets/images/hero-portal.webp"
%}
{% include components/featured-event-teaser.html
   title="Featured Event Teaser (dark=true)"
   description="Dark-surface variant of the featured event teaser block."
   date="2026-12-18"
   button_text="View symposium details"
   url="/news/"
   image="/assets/images/hero-fau.webp"
   dark=true
%}

{% include components/meta-headline.html text="3. Teaser Grid — Item Count & Dark Variations (1, 2, 3, and 4 Posts)" level="h2" %}

### Single Item (`limit=1`)
{% include components/teaser-grid.html items=site.posts variant="post" layout="3m" limit=1 heading_level="h4" %}

### Two Items (`limit=2`)
{% include components/teaser-grid.html items=site.posts variant="post" layout="3m" limit=2 heading_level="h4" %}

### Three Items (`limit=3`, Light)

{% include components/teaser-grid.html items=site.posts variant="post" layout="3m" limit=3 heading_level="h4" %}

### Four Items (`limit=4`, Dark — includes post without image & long headline)
{% include components/teaser-grid.html items=site.posts variant="post" layout="3m" limit=4 heading_level="h4" dark=true %}


### Eight Items (`limit=8`, Light, posts in l2s grid)

{% include components/teaser-grid.html items=site.posts variant="post" layout="l2s" limit=8 heading_level="h4" %}

### Eight Items (`limit=8`, Light, pages in 2sl grid)

{% include components/teaser-grid.html items=site.posts variant="page" layout="2sl" limit=8 heading_level="h4" %}

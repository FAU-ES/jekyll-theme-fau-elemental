---
layout: page
title: "Buttons & Links"
permalink: /components/buttons-and-links/
buttons_two:
  - title: "Configuration Guide"
    excerpt: "Set up _config.yml and faculty colors."
    url: "/configuration/site-configuration/"
  - title: "Legal Templates"
    excerpt: "Configure Imprint, Privacy, and Accessibility."
    url: "/configuration/legal-configuration/"
buttons_three:
  - title: "Heroes Showcase"
    excerpt: "Inspect all 6 university, faculty, chair, and page heroes."
    url: "/heroes/"
  - title: "Theme Components"
    excerpt: "Browse teasers, galleries, testimonials, and download lists."
    url: "/components/"
  - title: "Elements Blocks"
    excerpt: "Explore accordions, tabs, iconboxes, timelines, and symbols."
    url: "/elements-blocks/"
buttons_four:
  - title: "Item One"
    excerpt: "First item in a 4-button layout."
    url: "#item-1"
  - title: "Item Two"
    excerpt: "Second item in a 4-button layout."
    url: "#item-2"
  - title: "Item Three"
    excerpt: "Third item in a 4-button layout."
    url: "#item-3"
  - title: "Item Four"
    excerpt: "Fourth item in a 4-button layout."
    url: "#item-4"
---

{% include components/meta-headline.html text="1. Big Buttons — Large Filled (3 Items, Light)" level="h2" %}
{% include components/big-button.html items=page.buttons_three size="large" variant="filled" faculty_type="med"%}

{% include components/meta-headline.html text="2. Big Buttons — Small Outline (3 Items, Dark)" level="h2" %}
{% include components/big-button.html items=page.buttons_three size="small" variant="outline" dark=true %}

{% include components/meta-headline.html text="3. Big Buttons — Item Count Variations (2 vs. 4 Items)" level="h2" %}
{% include components/big-button.html items=page.buttons_two size="large" variant="outline" %}
{% include components/big-button.html items=page.buttons_four size="small" variant="filled" %}

{% include components/meta-headline.html text="4. Faculty Buttons Grid (big-buttons-faculties)" level="h2" %}
{% include components/big-buttons-faculties.html
   heading="Five Faculties, One University"
   description="Each faculty button automatically applies its official FAU faculty color accent."
%}

{% include components/meta-headline.html text="5. Social Media Links" level="h2" %}
{% include components/social-media-links.html %}


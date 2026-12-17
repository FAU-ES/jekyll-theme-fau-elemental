---
layout: page
title: "Cards & Iconboxes"
permalink: /elements-blocks/cards-and-iconboxes/
iconbox_two:
  - symbol: "memory"
    title: "Edge & Cloud Systems"
    description: "Low-latency distributed architectures using Material Symbols ('memory')."
    button_text: "Explore"
    button_url: "/components/"
  - symbol: "shield"
    title: "Byzantine Fault Tolerance"
    description: "Resilient consensus protocols verified under adversarial network conditions."
    button_text: "Details"
    button_url: "/core-blocks/"
iconbox_three:
  - symbol: "school"
    title: "Material Symbol Icon"
    description: "Uses canonical Material Symbol name ('school')."
    button_text: "Symbols"
    button_url: "/elements-blocks/symbols-and-icons/"
  - symbol: "solid server"
    title: "Font Awesome Solid Icon"
    description: "Uses Font Awesome prefix ('solid server')."
    button_text: "Icons"
    button_url: "/elements-blocks/symbols-and-icons/"
  - symbol: "fau-icons fau_engineering"
    title: "FAU Custom Sprite Icon"
    description: "Uses FAU sprite ('fau-icons fau_engineering')."
    button_text: "FAU Icons"
    button_url: "/elements-blocks/symbols-and-icons/"
iconbox_four:
  - symbol: "eco"
    title: "Column 1"
    description: "First box in a 4-column iconbox row."
  - symbol: "public"
    title: "Column 2"
    description: "Second box in a 4-column iconbox row."
  - symbol: "science"
    title: "Column 3"
    description: "Third box in a 4-column iconbox row."
  - symbol: "groups"
    title: "Column 4"
    description: "Fourth box in a 4-column iconbox row."
---

{% include components/meta-headline.html text="1. Icon Boxes — 2 Columns (Light)" level="h2" %}
{% include elements/iconbox.html columns=2 items=page.iconbox_two %}

{% include components/meta-headline.html text="2. Icon Boxes — 3 Columns (Mixed Icon Sets)" level="h2" %}
{% include elements/iconbox.html columns=3 items=page.iconbox_three %}

{% include components/meta-headline.html text="3. Icon Boxes — 4 Columns (Dark Mode)" level="h2" %}
{% include elements/iconbox.html columns=4 items=page.iconbox_four dark=true %}

{% include components/meta-headline.html text="4. Info Cards — Overlay Link Card vs. Scientific Modal Card" level="h2" %}

{% include elements/info-card.html
   id="docs-info-card-link"
   subtitle="Research Infrastructure"
   title="High-Performance Edge & Cloud Testbed"
   image="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus"
   overlay=true
   url="/components/"
%}

{% capture info_card_modal %}
### Cluster Hardware & Capabilities

Our testbed combines deterministic Time-Sensitive Networking (TSN) switches with heterogeneous ARM and x86 edge nodes for reproducible distributed systems experiments.
{% endcapture %}

{% include elements/info-card.html
   id="docs-info-card-modal"
   style="scientific"
   subtitle="Interactive Modal Card"
   title="Click '+' to Open Fullscreen Details"
   image="/assets/images/hero-portal.webp"
   alt="Students at FAU"
   scientific_text="Figure 1: Interactive scientific InfoCard with expandable modal dialog."
   modal_content=info_card_modal
%}


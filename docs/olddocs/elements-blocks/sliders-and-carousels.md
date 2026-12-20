---
layout: page
title: "Sliders & Carousels"
permalink: /elements-blocks/sliders-and-carousels/
carousel_cards:
  - subtitle: "Campus Erlangen"
    title: "Faculty of Engineering"
    image: "/assets/images/hero-faculty-tf.webp"
    alt: "Südgelände Campus"
    overlay: true
    url: "/heroes/hero-faculty/"
  - subtitle: "Student Life"
    title: "Over 40,000 Students Worldwide"
    image: "/assets/images/hero-portal.webp"
    alt: "Students at FAU"
    overlay: true
    url: "/heroes/hero-portal/"
  - subtitle: "Research Excellence"
    title: "Distributed Systems & Edge Lab"
    background_color: "#04316a"
    scientific_text: "Deterministic networking and fault-tolerant edge infrastructure."
    modal_content: |
      ### Distributed Systems & Edge Lab
      Explore testbed hardware, consensus prototypes, and current research projects in an interactive modal dialog.
  - subtitle: "Innovation"
    title: "Patent Leader Among German Universities"
    background_color: "#005a9f"
    url: "/news/"
---

{% include components/meta-headline.html text="1. Carousel (Feature Card Slider)" level="h2" %}
{% include elements/carousel.html id="docs-carousel" title="Discover FAU" items=page.carousel_cards %}

{% include components/meta-headline.html text="2. Content Slider (Scientific Card Track with Modal Support)" level="h2" %}
{% include elements/content-slider.html id="docs-content-slider" title="Research & Theme Highlights" items=page.carousel_cards %}


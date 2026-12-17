---
layout: page
title: "Media & Logos"
permalink: /components/media-and-logos/
logos_two:
  - name: "German Research Foundation (DFG)"
    image: "/assets/images/logo.svg"
    url: "https://dfg.de"
  - name: "Federal Ministry of Education and Research (BMBF)"
    image: "/assets/images/logo.svg"
    url: "https://bmbf.de"
logos_four:
  - name: "German Research Foundation (DFG)"
    image: "/assets/images/logo.svg"
    url: "https://dfg.de"
  - name: "Federal Ministry of Education and Research"
    image: "/assets/images/logo.svg"
    url: "https://bmbf.de"
  - name: "Bavarian State Ministry of Science and the Arts"
    image: "/assets/images/logo.svg"
    url: "https://bayern.de"
  - name: "European Research Council (ERC)"
    image: "/assets/images/logo.svg"
    url: "https://europa.eu"
gallery_two:
  - src: "/assets/images/hero-faculty-tf.webp"
    alt: "Faculty of Engineering Campus"
    caption: "Südgelände Campus in Erlangen"
  - src: "/assets/images/hero-portal.webp"
    alt: "FAU Students"
    caption: "Collaborative research and teaching at FAU"
gallery_four:
  - src: "/assets/images/hero-faculty-tf.webp"
    alt: "Faculty of Engineering Campus"
    caption: "Slide 1: Südgelände Campus in Erlangen"
  - src: "/assets/images/hero-portal.webp"
    alt: "FAU Students"
    caption: "Slide 2: Collaborative research and teaching at FAU"
  - src: "/assets/images/hero-fau.webp"
    alt: "FAU Erlangen-Nürnberg"
    caption: "Slide 3: Friedrich-Alexander-Universität Erlangen-Nürnberg"
  - src: "/assets/images/Demo-Cover.webp"
    alt: "Research Publication Cover"
    caption: "Slide 4: Publication & Documentation Media"
image_credits:
  - text: "FAU / Giulia Iannicelli"
    url: "https://fau.eu"
  - text: "Something else..."
    url: "https://nat.fau.eu"
---


{% include components/meta-headline.html text="0. Credits" level="h2" %}

Credits of images are displayed on the bottom of the page in the footer. These are given as a page-level variable: `image_credicts`:

```yaml
image_credits:
  - text: "FAU / Giulia Iannicelli"
    url: "https://fau.eu"
  - text: "Something else..."
    url: "https://nat.fau.eu"
```


{% include components/meta-headline.html text="1. Image Block — Large, Scientific & Dark Variants" level="h2" %}
{% include components/image.html
   src="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus Erlangen"
   caption="Large style image with copyright overlay and lightbox trigger."
   copyright="FAU / Giulia Iannicelli"
   style="large"
%}
{% include components/image.html
   src="/assets/images/Demo-Cover.webp"
   alt="System Architecture Diagram"
   caption="Figure 1: Scientific style image (style='scientific') without overlay or fullscreen button."
   style="scientific"
%}
{% include components/image.html
   src="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus Erlangen (Dark)"
   caption="Dark-mode image block variant (dark=true)."
   copyright="FAU / Giulia Iannicelli"
   style="large"
   dark=true
%}

{% include components/meta-headline.html text="2. Image Gallery Slider — 2 Slides (Light) vs. 4 Slides (Dark)" level="h2" %}
{% include components/gallery.html images=page.gallery_two %}
{% include components/gallery.html images=page.gallery_four dark=true %}

{% include components/meta-headline.html text="3. Logo Grid — 2 Logos vs. 4 Logos (Light & Dark)" level="h2" %}
{% include components/logo-grid.html logos=page.logos_two title="Two Partner Logos (Light)" %}
{% include components/logo-grid.html logos=page.logos_four title="Four Partner Logos (Dark)" dark=true %}


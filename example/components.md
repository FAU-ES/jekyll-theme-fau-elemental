---
layout: page
title: "FAU-Elemental Component Showcase"
big_buttons_outline:
  - title: "Research Publications"
    excerpt: "Peer-reviewed conference and journal papers."
    url: "/research/"
  - title: "Open Theses"
    excerpt: "Bachelor's and Master's thesis topics available now."
    url: "/research/"
testimonials:
  - content: "The modular FAU-Elemental design system brings a clean, unified identity across all chairs and institutes."
    citation: "Prof. Dr. Erika Mustermann, Chair Head"
    image: "/assets/images/logo.svg"
  - content: "Working on distributed consensus projects at Südgelände gives students hands-on cluster experience."
    citation: "Max Example, M.Sc. Student"
    image: "/assets/images/logo.svg"
partners:
  - image: "/assets/images/logo.svg"
    alt: "FAU Erlangen-Nürnberg"
    url: "https://fau.de"
  - image: "/assets/images/logo-print.svg"
    alt: "FAU Print Mark"
    url: "https://fau.de"
image_credits:
  - text: "FAU Corporate Design Assets"
    url: "https://fau.de"
downloads:
  - title: "Module Handbook B.Sc. Computer Science (WS 2026/27)"
    filename: "module-handbook-cs-2026.pdf"
    size: "1.4 MB"
    type: "PDF"
    url: "/assets/images/Demo-Cover.webp"
    cover: "/assets/images/Demo-Cover.webp"
  - title: "Thesis Formatting Guidelines & LaTeX Template"
    filename: "thesis-guidelines.zip"
    size: "420 KB"
    type: "ZIP"
    url: "/assets/images/Demo-Cover.webp"
accordion:
  - summary: "How do I apply for a Bachelor's or Master's thesis?"
    text: "Please contact the respective research group lead with your current transcript of records and a brief statement of research interests."
    open: true
  - summary: "Where are the lecture rooms located?"
    text: "All lectures and lab exercises take place at Martensstr. 3, 91058 Erlangen (Südgelände)."
gallery_images:
  - src: "/assets/images/hero-faculty-tf.webp"
    alt: "Faculty of Engineering Campus"
    caption: "Südgelände Campus in Erlangen"
  - src: "/assets/images/hero-portal.webp"
    alt: "FAU Students"
    caption: "Collaborative research and teaching at FAU"
  - src: "/assets/images/hero-fau.webp"
    alt: "FAU Erlangen-Nürnberg"
    caption: "Friedrich-Alexander-Universität Erlangen-Nürnberg"
---

This page demonstrates every converted **FAU-Elemental** component inside a standard `layout: page` template.

{% include components/meta-headline.html text="1. Big Teaser (Dark Variant)" level="h2" %}
{% include components/big-teaser.html
   headline="Big Teaser Component"
   text="Supports h2–h6 headlines, automatic character clamping, tertiary FAU buttons, and dark/light styling."
   link_text="Learn more"
   link_url="/research/"
   image="/assets/images/logo.svg"
   dark=true
%}

{% include components/meta-headline.html text="2. Big Buttons (Outline & Small)" level="h2" %}
{% include components/big-button.html items=page.big_buttons_outline size="small" variant="outline" %}

{% include components/meta-headline.html text="3. Featured Event Teaser" level="h2" %}
{% include components/featured-event-teaser.html
   title="Annual Systems Engineering Workshop"
   description="Full-day technical workshop hosted at Martensstr. 3, Erlangen."
   date="2026-12-18"
   button_text="Register"
   url="/news/"
   image="/assets/images/logo.svg"
%}

{% include components/meta-headline.html text="4. Testimonial Carousel" level="h2" %}
{% include components/testimonial.html items=page.testimonials %}

{% include components/meta-headline.html text="5. Portal Menu" level="h2" %}
{% include components/portal-menu.html items=site.data.navigation.main_menu show_subs=true %}

{% include components/meta-headline.html text="6. Logo Grid" level="h2" %}
{% include components/logo-grid.html logos=page.partners %}

{% include components/meta-headline.html text="7. Global Search Block" level="h2" %}
{% include components/global-search.html heading="Search this site" width="content-size" id="showcase" %}


{% include components/mini-list-file.html files=page.downloads headline="Downloads & Documents" more_text="All publications" more_url="/research/" %}

{% include components/meta-headline.html text="8. Collapsible Details / Accordion" level="h2" %}
{% include components/details.html items=page.accordion %}

{% include components/meta-headline.html text="9. Image Gallery Slider" level="h2" %}
{% include components/gallery.html images=page.gallery_images %}

{% include components/meta-headline.html text="10. Image Block (Large & Scientific)" level="h2" %}
{% include components/image.html
   src="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus Erlangen"
   caption="Südgelände Campus at the Faculty of Engineering"
   copyright="FAU / Giulia Iannicelli"
   style="large"
%}

{% include components/image.html
   src="/assets/images/Demo-Cover.webp"
   alt="System Architecture Diagram"
   caption="Figure 1: Scientific style image without overlay or fullscreen button."
   style="scientific"
%}

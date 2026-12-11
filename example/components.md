---
layout: page
title: "Component Showcase"
permalink: /components/
buttons:
  - title: "Research Projects"
    excerpt: "Explore active grants and collaborative research centers."
    url: "/research/"
  - title: "Publications"
    excerpt: "Browse peer-reviewed papers, datasets, and open-source tools."
    url: "/news/"
  - title: "Teaching & Theses"
    excerpt: "View current lectures, seminars, and open thesis topics."
    url: "/research/"
logos:
  - name: "German Research Foundation (DFG)"
    image: "/assets/images/logo.svg"
    url: "https://dfg.de"
  - name: "Federal Ministry of Education and Research"
    image: "/assets/images/logo.svg"
    url: "https://bmbf.de"
  - name: "Bavarian State Ministry of Science and the Arts"
    image: "/assets/images/logo.svg"
    url: "https://bayern.de"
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
testimonials:
  - quote: "FAU provides an ideal environment to bridge foundational distributed systems theory with real-world industrial testbeds."
    author: "Prof. Dr.-Ing. Alex Weber"
    role: "Chair of Distributed Systems"
    image: "/assets/images/Demo-Cover.webp"
  - quote: "Close collaboration across Computer Science and Electrical Engineering accelerates our work on energy-proportional edge clusters."
    author: "Dr. Sarah Lindner"
    role: "Senior Researcher"
    image: "/assets/images/Demo-Cover.webp"
  - quote: "Students gain hands-on experience designing fault-tolerant cloud infrastructure from their very first lab project."
    author: "Markus Hoffmann, M.Sc."
    role: "Doctoral Candidate"
    image: "/assets/images/Demo-Cover.webp"

---


{% include components/meta-headline.html text="1. Meta Headline (Light & Dark)" level="h2" %}
{% include components/meta-headline.html text="Dark Meta Headline (dark=true)" level="h3" dark=true %}

{% include components/meta-headline.html text="2. Big Buttons (Light & Dark)" level="h2" %}
{% include components/big-button.html items=page.buttons size="large" variant="filled" %}
{% include components/big-button.html items=page.buttons size="small" variant="outline" dark=true %}

{% include components/meta-headline.html text="3. Big Teaser (Light & Dark)" level="h2" %}
{% include components/big-teaser.html
   headline="Light Big Teaser"
   teaser_text="Highlights a flagship initiative, lab, or study program with an overlapping headline card."
   link_text="Explore Research"
   link_url="/research/"
   image="/assets/images/hero-faculty-tf.webp"
%}
{% include components/big-teaser.html
   headline="Dark Big Teaser (dark=true)"
   teaser_text="Setting dark=true wraps the component in a full-bleed dark-blue FAU section."
   link_text="Explore Research"
   link_url="/research/"
   image="/assets/images/hero-faculty-tf.webp"
   dark=true
%}

{% include components/meta-headline.html text="4. Featured Event Teaser (Light & Dark)" level="h2" %}
{% include components/featured-event-teaser.html
   title="Winter Colloquium on Distributed Systems"
   description="Keynote talks and poster sessions on edge-cloud orchestration and resilient infrastructure."
   date="2026-12-15"
   button_text="Event details"
   url="/news/"
   image="/assets/images/hero-portal.webp"
%}
{% include components/featured-event-teaser.html
   title="Winter Colloquium (dark=true)"
   description="Dark-mode variant of the featured event teaser block."
   date="2026-12-15"
   button_text="Event details"
   url="/news/"
   image="/assets/images/hero-portal.webp"
   dark=true
%}

{% include components/meta-headline.html text="5. Teaser Grid (Light & Dark)" level="h2" %}
{% include components/teaser-grid.html items=site.posts variant="post" layout="3m" limit=3 heading_level="h3" %}
{% include components/teaser-grid.html items=site.posts variant="post" layout="3m" limit=3 heading_level="h3" dark=true %}

{% include components/meta-headline.html text="6. Testimonial Carousel (Light & Dark)" level="h2" %}
{% include components/testimonial.html items=page.testimonials %}
{% include components/testimonial.html items=page.testimonials dark=true %}

{% include components/testimonial.html
   quote="FAU provides an ideal environment to bridge foundational distributed systems theory with real-world industrial testbeds."
   author="Prof. Dr.-Ing. Alex Weber"
   role="Chair of Distributed Systems"
   image="/assets/images/Demo-Cover.webp"
%}

{% include components/testimonial.html
   quote="Dark-mode testimonial variant for high-contrast highlight sections."
   author="Dr. Sarah Lindner"
   role="Senior Researcher"
   image="/assets/images/Demo-Cover.webp"
   dark=true
%}

{% include components/meta-headline.html text="7. Global Search (Light & Dark)" level="h2" %}
{% include components/global-search.html heading="Search the Chair Website" width="content-size" id="showcase-light" %}
{% include components/global-search.html heading="Search the Chair Website (dark=true)" width="content-size" id="showcase-dark" dark=true %}

{% include components/meta-headline.html text="8. Portal Menu (Light & Dark)" level="h2" %}
{% include components/portal-menu.html items=site.data.navigation.main_menu show_subs=true %}
{% include components/portal-menu.html items=site.data.navigation.main_menu show_subs=true dark=true %}

{% include components/meta-headline.html text="9. Logo Grid (Light & Dark)" level="h2" %}
{% include components/logo-grid.html logos=page.logos title="Funding Partners" %}
{% include components/logo-grid.html logos=page.logos title="Funding Partners (dark=true)" dark=true %}

{% include components/meta-headline.html text="10. Downloads & Documents (Light & Dark)" level="h2" %}

{% include components/mini-list-file.html files=page.downloads headline="Downloads & Documents" more_text="All publications" more_url="/research/" %}

{% include components/mini-list-file.html files=page.downloads headline="Downloads & Documents (dark=true)" more_text="All publications" more_url="/research/" dark=true %}

{% include components/meta-headline.html text="11. Collapsible Details / Accordion (Light & Dark)" level="h2" %}
{% include components/details.html items=page.accordion %}
{% include components/details.html items=page.accordion dark=true %}

{% include components/meta-headline.html text="12. Image Gallery Slider (Light & Dark)" level="h2" %}
{% include components/gallery.html images=page.gallery_images %}
{% include components/gallery.html images=page.gallery_images dark=true %}

{% include components/meta-headline.html text="13. Image Block (Large, Scientific & Dark)" level="h2" %}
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
{% include components/image.html
   src="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus Erlangen (Dark)"
   caption="Dark-mode image block variant (dark=true)"
   copyright="FAU / Giulia Iannicelli"
   style="large"
   dark=true
%}

{% include components/meta-headline.html text="14. Seamless Multi-Component Dark Band" level="h2" %}
<div class="wp-block-group is-style-dark" markdown="1">
{% include components/meta-headline.html text="Combined Dark Section (No White Seams)" level="h3" %}

{% include components/teaser-grid.html items=site.posts variant="post" layout="3m" limit=3 heading_level="h4" %}

{% include components/big-button.html items=page.buttons size="small" variant="outline" %}

{% include components/details.html items=page.accordion %}
</div>



{% include components/meta-headline.html text="External Embeds (Two-Click Privacy Shield)" level="h2" %}

{% include misc/external-embed.html
   url=" https://www.fau.tv/clip/id/55295"
   provider="FAU Video Portal (fau.tv)"
   title="FAU TV embed"
   privacy_url="https://fau.tv"
%}

{% include misc/external-embed.html
   url="https://www.youtube.com/embed/M7lc1UVf-VE?si=nOE_1JwrcWHoEQS6"
   provider="YouTube"
   title="YouTube Developers Embed Demo"
   privacy_url="https://google.com"
%}

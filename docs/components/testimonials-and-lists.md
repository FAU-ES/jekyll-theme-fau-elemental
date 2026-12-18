---
layout: page
title: "Testimonials & Lists"
permalink: /components/testimonials-and-lists/
testimonials_multi:
  - quote: "FAU provides an ideal environment to bridge foundational distributed systems theory with real-world industrial testbeds."
    author: "Prof. Dr.-Ing. Alex Weber"
    role: "Chair of Distributed Systems"
    image: "/assets/images/Demo-Cover.webp"
  - quote: "Close collaboration across Computer Science and Electrical Engineering accelerates our work on energy-proportional edge clusters."
    author: "Dr. Sarah Lindner"
    role: "Senior Researcher"
    image: "/assets/images/Demo-Cover.webp"
  - quote: "Testimonial item without an author portrait image to verify fallback alignment."
    author: "Markus Hoffmann, M.Sc."
    role: "Doctoral Candidate"
downloads_single:
  - title: "FAU Elemental Theme Architecture Overview (PDF)"
    url: "/assets/images/Default_FAU_Schloss_blau.webp"
    cover: "/assets/images/Default_FAU_Schloss_blau.webp"
downloads_single_web:
  - title: "Web resource"
    url: "https://www.studon.fau.de/studon/data/StudOn/container_data/obj_1/icon_custom.svg?tmp=1741335139"
    cover: "https://www.studon.fau.de/studon/data/StudOn/container_data/obj_1/icon_custom.svg?tmp=1741335139"
downloads_four:
  - title: "Module Handbook B.Sc. Computer Science (WS 2026/27)"
    filename: "module-handbook-cs-2026.pdf"
    filesize: "1.4 MB"
    type: "PDF"
    url: "/assets/images/Demo-Cover.webp"
    cover: "/assets/images/Demo-Cover.webp"
  - title: "Thesis Formatting Guidelines & LaTeX Template"
    filename: "thesis-guidelines.zip"
    filesize: "420 KB"
    type: "ZIP"
    url: "/assets/images/Demo-Cover.webp"
  - title: "Accessibility Audit Checklist (WCAG 2.1 AA)"
    filename: "wcag-checklist.docx"
    filesize: "310 KB"
    type: "DOCX"
    url: "/assets/images/Demo-Cover.webp"
  - title: "Benchmark Dataset & Evaluation Scripts"
    filename: "benchmarks-2026.tar.gz"
    filesize: "18.2 TB"
    type: "TAR.GZ"
    url: "/assets/images/Demo-Cover.webp"
---

{% include components/meta-headline.html text="1. Meta Headline — Light & Dark" level="h2" %}
{% include components/meta-headline.html text="Standard Light Meta Headline (H3)" level="h3" %}
{% include components/meta-headline.html text="Dark Meta Headline (dark=true)" level="h3" dark=true %}

{% include components/meta-headline.html text="2. Testimonial Carousel (3 Items, Mixed With/Without Portrait)" level="h2" %}
{% include components/testimonial.html items=page.testimonials_multi %}
{% include components/testimonial.html items=page.testimonials_multi dark=true %}

{% include components/meta-headline.html text="3. Single Testimonial (With Image vs. Without Image)" level="h2" %}

{% include components/testimonial.html
   quote="Single testimonial card with portrait image and institutional role metadata."
   author="Prof. Dr.-Ing. Alex Weber"
   role="Chair of Distributed Systems"
   image="/assets/images/Demo-Cover.webp"
%}

{% include components/testimonial.html
   quote="Single testimonial card without a portrait image on a dark surface."
   author="Dr. Sarah Lindner"
   role="Senior Researcher"
   dark=true
%}

{% include components/meta-headline.html text="4. File Download Lists (1 Item vs. 4 Items, Light & Dark)" level="h2" %}

If not given, the `filename`, `filesize` and `type` is calculated from the file at the end of `url`.

{% include components/mini-list-file.html files=page.downloads_single headline="Single Featured Document (With Cover)" %}

{% include components/mini-list-file.html files=page.downloads_single_web headline="Single Featured Document from the web (With Cover)" %}

For the automatic extraction of `filename`, `filesize` and `type` data to work, the file has to be local. Resources on the internet will not show these. These can also be overriden manually, as shown below for fake files.

{% include components/mini-list-file.html files=page.downloads_four headline="Multiple Downloads & Archives (4 Items, Dark)" more_text="View archive" more_url="/archive/" dark=true %}


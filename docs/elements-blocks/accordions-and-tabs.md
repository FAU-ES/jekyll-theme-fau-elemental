---
layout: page
title: "Accordions & Tabs"
permalink: /elements-blocks/accordions-and-tabs/
accordion_items:
  - title: "Admission Requirements & Application Deadlines"
    symbol: "school"
    open: true
    content: |
      Applicants must hold a Bachelor's degree in Computer Science or a closely related discipline.
      * **Winter Semester:** Apply by July 15
      * **Summer Semester:** Apply by January 15
  - title: "Module Handbook & Examination Regulations"
    symbol: "menu_book"
    suffix: "PO 2026"
    content: |
      The current module handbook and examination regulations (*Prüfungsordnung*) are published in **Campo** and **StudOn**.
  - title: "Contact & Student Advisory Service"
    symbol: "support_agent"
    content: |
      For individual study plan counseling, contact our academic advisors during Tuesday and Thursday office hours.
media_accordion_items:
  - title: "1. Südgelände Engineering Campus"
    open: true
    image: "/assets/images/hero-faculty-tf.webp"
    alt: "Südgelände Campus"
    caption: "Faculty of Engineering buildings on the Südgelände campus in Erlangen."
    content: |
      Home to Computer Science, Electrical Engineering, Mechanical Engineering, and Materials Science laboratories.
  - title: "2. Student Life & Library Services"
    image: "/assets/images/hero-portal.webp"
    alt: "Students at FAU"
    caption: "Collaborative learning spaces and digital library access."
    content: |
      Students collaborate across interdisciplinary project rooms, makerspaces, and digital research archives.
tab_single:
  - title: "Overview"
    symbol: "info"
    content: |
      ### Research Focus
      Our chair investigates fault-tolerant distributed systems, deterministic edge networking, and energy-proportional cloud architectures.
tab_items:
  - title: "Overview"
    symbol: "info"
    content: |
      ### Research Focus
      Our chair investigates fault-tolerant distributed systems, deterministic edge networking, and energy-proportional cloud architectures.
  - title: "Publications"
    symbol: "article"
    suffix: "2026"
    content: |
      ### Selected Recent Papers
      * **Deterministic Consensus over Time-Sensitive Networks**, IEEE ICDCS 2026
      * **Carbon-Aware Scheduling for Heterogeneous Edge Clusters**, ACM EuroSys 2026
  - title: "Teaching"
    symbol: "science"
    content: |
      ### Core Lectures & Labs
      * Distributed Systems Architecture (5 ECTS)
      * Cloud-Native Infrastructure & Edge Computing (5 ECTS)
---

{% include components/meta-headline.html text="1. Accordion (With Expand-All Toggle, Symbols & Suffixes)" level="h2" %}
{% include elements/accordion.html id="docs-accordion-light" expand_all=true expand_label="Expand all" items=page.accordion_items %}

{% include components/meta-headline.html text="2. Accordion in Dark Mode (.wp-block-group.is-style-dark)" level="h2" %}
<div class="wp-block-group is-style-dark" markdown="1">
{% include elements/accordion.html id="docs-accordion-dark" expand_all=false items=page.accordion_items %}
</div>

{% include components/meta-headline.html text="3. Media Accordion (Synchronized Image + Accordion)" level="h2" %}
{% include elements/media-accordion.html id="docs-media-accordion" items=page.media_accordion_items %}

{% include components/meta-headline.html text="4a. Single tabs (Tabbed Content Panel)" level="h2" %}
{% include elements/tabs.html id="docs-single" items=page.tab_single %}

{% include components/meta-headline.html text="4. Tabs (Tabbed Content Panels)" level="h2" %}
{% include elements/tabs.html id="docs-tabs" items=page.tab_items %}


{% include components/meta-headline.html text="5. Standalone Collapse (With Schema.org FAQ Microdata)" level="h2" %}
{% capture collapse_answer %}
Yes. All `_includes/elements/` components accept standard Markdown inside `content` and automatically inherit FAU-Elemental typography and dark-mode styles.
{% endcapture %}
{% include elements/collapse.html
   id="docs-single-collapse"
   symbol="help"
   title="Can standalone collapsible panels include Schema.org FAQ microdata?"
   suffix="FAQ"
   faq_schema=true
   content=collapse_answer
%}


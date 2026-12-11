---
layout: page
title: "RRZE Elements"
permalink: /elements/
facts:
  - symbol: "school"
    description: "Over 40,000 students enrolled across five faculties in Erlangen and Nürnberg."
    button_text: "Study at FAU"
    button_url: "/research/"
  - symbol: "science"
    description: "Top-ranked German university in patent applications and third-party research funding."
    button_text: "Research Profile"
    button_url: "/research/"
  - symbol: "public"
    description: "More than 500 university partnerships in over 70 countries worldwide."
    button_text: "International"
    button_url: "/research/"
  - symbol: "groups"
    description: "Over 650 professors and 6,000 academic staff driving interdisciplinary innovation."
accordion_items:
  - title: "Admission Requirements & Application Deadlines"
    symbol: "school"
    open: true
    content: |
      Applicants must hold a [Bachelor's degree](page.title) in Computer Science or a closely related discipline.
      * **Winter Semester:** Apply by July 15
      * **Summer Semester:** Apply by January 15
  - title: "Module Handbook & Examination Regulations"
    symbol: "menu_book"
    suffix: "PO 2024"
    content: |
      The current module handbook and examination regulations (*Prüfungsordnung*) are published in **Campo** and **StudOn**.
  - title: "Contact & Student Advisory Service"
    symbol: "support_agent"
    content: |
      For individual study plan counseling, contact our academic advisors during Tuesday and Thursday office hours.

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
counter_items:
  - title: "40000"
    description: "Enrolled Students"
    button_text: "Study Programs"
    button_url: "/research/"
  - title: "650"
    description: "Professors & Chairs"
    button_text: "Faculties"
    button_url: "/research/"
  - title: "265"
    description: "Degree Programs"
  - title: "1743"
    description: "Year Founded"

iconbox_items:
  - symbol: "memory"
    title: "Edge & Cloud Systems"
    description: "Low-latency distributed architectures for industrial cyber-physical systems."
    button_text: "Projects"
    button_url: "/research/"
  - symbol: "shield"
    title: "Byzantine Fault Tolerance"
    description: "Resilient consensus protocols verified under adversarial network conditions."
    button_text: "Publications"
    button_url: "/research/"
  - symbol: "eco"
    title: "Sustainable Computing"
    description: "Carbon-aware workload scheduling across heterogeneous compute clusters."
    button_text: "Lab Setup"
    button_url: "/research/"

timeline_items:
  - title: "1743 — University Foundation"
    content: |
      Friedrich, Margrave of Brandenburg-Bayreuth, founds the university in Bayreuth before relocating it to Erlangen.
  - title: "1966 — Faculty of Engineering Established"
    content: |
      FAU becomes the first classical German university to integrate a full Faculty of Engineering (*Technische Fakultät*).
  - title: "2026 — High-Tech Agenda & Edge Labs"
    content: |
      Expansion of interdisciplinary research clusters in distributed computing, AI, and sustainable energy systems.

carousel_cards:
  - subtitle: "Campus Erlangen"
    title: "Faculty of Engineering"
    image: "/assets/images/hero-faculty-tf.webp"
    alt: "Südgelände Campus"
    overlay: true
    url: "/research/"
  - subtitle: "Student Life"
    title: "Over 40,000 Students Worldwide"
    image: "/assets/images/hero-portal.webp"
    alt: "Students at FAU"
    overlay: true
    url: "/research/"
  - subtitle: "Research Excellence"
    title: "Distributed Systems & Edge Lab"
    background_color: "#04316a"
    scientific_text: "Deterministic networking and fault-tolerant edge infrastructure."
    modal_content: |
      ### Distributed Systems & Edge Lab
      Explore our testbed hardware, [open-source]() consensus prototypes, and current DFG research projects.
  - subtitle: "Innovation"
    title: "Patent Leader Among German Universities"
    background_color: "#005a9f"
    url: "/news/"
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

process_items:
  - step_label: "Step 1"
    title: "Select Thesis Topic"
    content: |
      Browse open research topics or propose your own distributed systems project with a chair advisor.
  - step_label: "Step 2"
    title: "Official Registration"
    content: |
      Submit the signed registration form to the Examinations Office (*Prüfungsamt*).
  - step_label: "Step 3"
    title: "Implementation & Evaluation"
    content: |
      Build your prototype on our testbed and evaluate performance, fault tolerance, and energy efficiency.
  - step_label: "Step 4"
    title: "Thesis Defense"
    content: |
      Submit your written thesis and present your findings at the chair colloquium.
---

{% include components/meta-headline.html text="1. Fact-grid" level="h2" %}

{% include elements/facts-grid.html title="Facts & Figures" facts=page.facts %}

{% include components/meta-headline.html text="Alerts (Default, Semantic & Custom)" level="h2" %}

{% include elements/alert.html style="default" content="**Default Alert:** Neutral highlight box for general announcements." %}
{% include elements/alert.html style="info" content="**Info Alert:** Registration for the winter semester colloquium is now open." %}
{% include elements/alert.html style="success" content="**Success Alert:** Your thesis submission has been recorded." %}
{% include elements/alert.html style="warning" content="**Warning Alert:** Scheduled cluster maintenance this Saturday from 08:00 to 14:00." %}
{% include elements/alert.html style="danger" content="**Danger Alert:** Access to legacy VPN endpoints will be disabled next week." %}
{% include elements/alert.html title="Example" content="**Example Alert:** Setting `title=\"Example\"` automatically switches the alert into the labeled `.alert-example` style." %}
{% include elements/alert.html color="#002F6C" border_color="#002F6C" light_text=true content="**Custom Color Alert:** Custom FAU blue background (`color=\"#002F6C\"`) with `light_text=true`." %}

{% include components/meta-headline.html text="Notices (Icon Callouts)" level="h2" %}

{% include elements/notice.html style="notice-hinweis" content="**Hinweis (`notice-hinweis`):** General notice with bell icon." %}
{% include elements/notice.html style="notice-attention" content="**Attention (`notice-attention`):** Important deadline or prerequisite warning." %}
{% include elements/notice.html style="notice-idea" content="**Idea / Tip (`notice-idea`):** Helpful hint for students or researchers." %}
{% include elements/notice.html style="notice-question" content="**Question / FAQ (`notice-question`):** Clarification on common examination questions." %}
{% include elements/notice.html style="notice-download" content="**Download (`notice-download`):** Course slides and exercise sheets are available in StudOn." %}
{% include elements/notice.html style="notice-faubox" content="**FAUbox (`notice-faubox`):** Shared research dataset archive link." %}
{% include elements/notice.html style="notice-baustelle" content="**Under Construction (`notice-baustelle`):** This documentation page is currently being updated." %}
{% include elements/notice.html style="notice-plus" content="**Pro / Advantage (`notice-plus`):** Supported feature or recommended configuration." %}
{% include elements/notice.html style="notice-minus" content="**Con / Limitation (`notice-minus`):** Deprecated option or unsupported environment." %}
{% include elements/notice.html style="notice-audio" content="**Audio (`notice-audio`):** Recorded lecture podcast episode." %}
{% include elements/notice.html style="notice-video" content="**Video (`notice-video`):** Walkthrough video tutorial available." %}
{% include elements/notice.html style="notice-thumbs-up" content="**Recommended (`notice-thumbs-up`):** Best practice verified by the chair." %}
{% include elements/notice.html style="notice-thumbs-down" content="**Not Recommended (`notice-thumbs-down`):** Known anti-pattern to avoid." %}

{% include components/meta-headline.html text="Call to Action (CTA)" level="h2" %}

{% include elements/cta.html
   title="Apply for the Master's Program in Computer Science"
   subtitle="Applications for the upcoming winter semester are open until July 15."
   button_text="Start Application"
   button_url="/research/"
%}

{% include elements/cta.html
   title="Join Our Distributed Systems Research Group"
   subtitle="We regularly offer student assistantships (HiWi) and Bachelor's/Master's thesis topics."
   image="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus"
   button_text="View Open Topics"
   button_url="/research/"
   dark=true
%}

{% include components/meta-headline.html text="Insertion (Pull-Aside Box)" level="h2" %}

{% capture insertion_body %}
* **Location:** Martensstr. 3, Erlangen
* **Office Hours:** Tue & Thu, 10:00–12:00
{% endcapture %}

{% include elements/insertion.html
   alignment="right"
   title="Quick Facts"
   content=insertion_body
%}

This body paragraph flows alongside the right-aligned `<aside class="pull-right">` insertion block. Insertion boxes highlight tangential notes, definitions, or contact details without interrupting the main reading column.



{% include components/meta-headline.html text="Accordion (Collapsible Sections)" level="h2" %}

{% include elements/accordion.html id="faq-accordion" expand_all=true expand_label="Expand all" items=page.accordion_items %}

{% include components/meta-headline.html text="Tabs (Tabbed Content)" level="h2" %}

{% include elements/tabs.html id="chair-tabs" items=page.tab_items %}

{% include components/meta-headline.html text="Animated Counters (Counter Row)" level="h2" %}

{% include elements/counter.html columns=4 items=page.counter_items %}

{% include components/meta-headline.html text="Icon Boxes (IconBox Row)" level="h2" %}

{% include elements/iconbox.html columns=3 items=page.iconbox_items %}

{% include components/meta-headline.html text="Info Cards (Link & Modal Variants)" level="h2" %}

{% include elements/info-card.html
   id="info-card-link"
   subtitle="Research Infrastructure"
   title="High-Performance Edge & Cloud Testbed"
   image="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus"
   overlay=true
   url="/research/"
%}

{% capture info_card_modal %}
### Cluster Hardware & Capabilities

Our testbed combines deterministic Time-Sensitive Networking (TSN) switches with heterogeneous ARM and x86 edge nodes for reproducible distributed systems experiments.
{% endcapture %}

{% include elements/info-card.html
   id="info-card-modal"
   style="scientific"
   subtitle="Interactive Modal Card"
   title="Click '+' to Open Fullscreen Details"
   image="/assets/images/hero-portal.webp"
   alt="Students at FAU"
   scientific_text="Figure 1: Interactive scientific InfoCard with expandable modal dialog."
   modal_content=info_card_modal
%}

{% include components/meta-headline.html text="Timeline (Chronological Milestones)" level="h2" %}

{% include elements/timeline.html items=page.timeline_items %}


{% include components/meta-headline.html text="Carousel (Feature Card Slider)" level="h2" %}

{% include elements/carousel.html id="fau-carousel" title="Discover FAU" items=page.carousel_cards %}

{% include components/meta-headline.html text="Content Slider (Scientific Card Track)" level="h2" %}

{% include elements/content-slider.html id="fau-content-slider" title="Research Highlights" items=page.carousel_cards %}

{% include components/meta-headline.html text="Content Width Limiter" level="h2" %}

{% capture limited_copy %}
This paragraph is wrapped inside `content-width-limiter.html` (`width=520`, `alignment="left"`), constraining line length to an optimal reading measure (`~65ch`) even inside full-width sections.
{% endcapture %}

{% include elements/content-width-limiter.html width=520 alignment="left" content=limited_copy %}



{% include components/meta-headline.html text="Media Accordion (Synchronized Image + Accordion)" level="h2" %}

{% include elements/media-accordion.html id="campus-media-accordion" items=page.media_accordion_items %}

{% include components/meta-headline.html text="Process Steps (Numbered Workflow)" level="h2" %}

{% include elements/process.html items=page.process_items %}



{% include components/meta-headline.html text="Standalone Collapse (With FAQ Microdata)" level="h2" %}

{% capture collapse_answer %}
Yes. All `_includes/elements/` components accept standard Markdown inside `content` and automatically inherit FAU-Elemental typography and dark-mode styles.
{% endcapture %}

{% include elements/collapse.html
   id="faq-single-collapse"
   symbol="help"
   title="Can standalone collapsible panels include Schema.org FAQ microdata?"
   suffix="FAQ"
   faq_schema=true
   content=collapse_answer
%}

{% include components/meta-headline.html text="Text Columns (Multi-Column Flowing Text)" level="h2" %}

{% capture flowing_columns_text %}
Multi-column text layout (`columns.html`) automatically balances long narrative passages across multiple newspaper-style columns separated by a subtle vertical rule (`column-rule`). When the viewport narrows on tablet or mobile screens, CSS `columns` collapses gracefully back into a single readable column without requiring manual column breaks.

This is ideal for conference abstracts, chair histories, legal notices, or structured overview text where balanced vertical height improves scanability.
{% endcapture %}

{% include elements/columns.html columns=2 width=240 content=flowing_columns_text %}



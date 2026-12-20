---
layout: page
title: "Facts & Counters"
permalink: /elements-blocks/facts-and-counters/
facts_two:
  - symbol: "school"
    description: "Over 40,000 students enrolled across five faculties in Erlangen and Nürnberg."
    button_text: "Study at FAU"
    button_url: "/heroes/hero-fau/"
  - symbol: "science"
    description: "Top-ranked German university in patent applications and third-party research funding."
    button_text: "Faculty Hero"
    button_url: "/heroes/hero-faculty/"
facts_four:
  - symbol: "school"
    description: "Over 40,000 students enrolled across five faculties in Erlangen and Nürnberg."
    button_text: "Study at FAU"
    button_url: "/heroes/hero-fau/"
  - symbol: "science"
    description: "Top-ranked German university in patent applications and third-party research funding."
    button_text: "Research Profile"
    button_url: "/components/"
  - symbol: "public"
    description: "More than 500 university partnerships in over 70 countries worldwide."
    button_text: "International"
    button_url: "/elements-blocks/"
  - symbol: "groups"
    description: "Over 650 professors and 6,000 academic staff driving interdisciplinary innovation."
counter_three:
  - title: "6"
    description: "Hero Layouts"
    button_text: "View Heroes"
    button_url: "/heroes/"
  - title: "19"
    description: "Elements Blocks"
    button_text: "View Elements"
    button_url: "/elements-blocks/"
  - title: "3"
    description: "Legal Templates"
    button_text: "Legal Config"
    button_url: "/configuration/legal-configuration/"
counter_four:
  - title: "40000"
    description: "Enrolled Students"
    button_text: "Study Programs"
    button_url: "/heroes/hero-fau/"
  - title: "650"
    description: "Professors & Chairs"
    button_text: "Faculties"
    button_url: "/heroes/hero-faculty/"
  - title: "265"
    description: "Degree Programs"
  - title: "1743"
    description: "Year Founded"
---

{% include components/meta-headline.html text="1. Facts Grid — 2 Items vs. 4 Items" level="h2" %}
{% include elements/facts-grid.html title="Key Institutional Facts (2 Items)" facts=page.facts_two %}
{% include elements/facts-grid.html title="Full University Profile (4 Items)" facts=page.facts_four %}

{% include components/meta-headline.html text="2. Animated Counters — 3 Columns vs. 4 Columns" level="h2" %}
{% include elements/counter.html columns=3 items=page.counter_three %}
{% include elements/counter.html columns=4 items=page.counter_four %}


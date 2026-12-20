---
layout: page
title: "Timeline & Process"
permalink: /elements-blocks/timeline-and-process/
timeline_items:
  - title: "1743 — University Foundation"
    content: |
      Friedrich, Margrave of Brandenburg-Bayreuth, founds the university in Bayreuth before relocating it to Erlangen.
  - title: "1966 — Faculty of Engineering Established"
    content: |
      FAU becomes the first classical German university to integrate a full Faculty of Engineering (*Technische Fakultät*).
  - title: "2026 — FAU-Elemental Design System & Jekyll Port"
    content: |
      Unified corporate design across WordPress block themes and static Jekyll repositories.
process_three:
  - step_label: "Step 1"
    title: "Install Theme Gem"
    content: |
      Add `jekyll-theme-fau-elemental` to your `Gemfile` and set `theme: jekyll-theme-fau-elemental` in `_config.yml`.
  - step_label: "Step 2"
    title: "Configure Branding & Legal Preset"
    content: |
      Set `fau_theme.website_type`, `fau_theme.faculty`, and `legal.preset` (`fau`, `utn`, `uk`, `cooperation`, or `external`).
  - step_label: "Step 3"
    title: "Build & Verify Accessibility"
    content: |
      Run `bundle exec jekyll build` and inspect pages across desktop, mobile, and dark/light modes.
process_four:
  - step_label: "Phase 1"
    title: "Select Topic"
    content: |
      Browse open research topics or propose a project with an advisor.
  - step_label: "Phase 2"
    title: "Official Registration"
    content: |
      Submit the signed registration form to the Examinations Office (*Prüfungsamt*).
  - step_label: "Phase 3"
    title: "Implementation & Evaluation"
    content: |
      Build your prototype and evaluate performance, fault tolerance, and energy efficiency.
  - step_label: "Phase 4"
    title: "Thesis Defense"
    content: |
      Submit your written thesis and present your findings at the colloquium.
---

{% include components/meta-headline.html text="1. Timeline (Chronological Milestones)" level="h2" %}
{% include elements/timeline.html items=page.timeline_items %}

{% include components/meta-headline.html text="2. Process Steps — 3 Steps vs. 4 Steps" level="h2" %}
{% include elements/process.html items=page.process_three %}
{% include elements/process.html items=page.process_four dark=true %}


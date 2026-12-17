---
layout: page
title: "Details & Disclosures"
permalink: /core-blocks/details-and-disclosures/
single_detail:
  - summary: "Single disclosure panel (open by default)"
    text: "Pass a single-item array to components/details.html with open: true to highlight an important notice or quick answer."
    open: true
multi_details:
  - summary: "1. How do I override default institutional legal data?"
    text: "Set legal.preset in _config.yml ('fau', 'utn', 'uk', 'cooperation', or 'external') and override any individual key under legal:."
    open: true
  - summary: "2. Can I mix light and dark sections on the same page?"
    content: "Yes. Pass `dark=true` to supported includes or wrap multiple blocks inside `<div class='wp-block-group is-style-dark'>`."
  - summary: "3. Where are upstream templates stored?"
    text: "Upstream repositories live under upstream/ (FAU-Elemental, rrze-elements-blocks, rrze-legal) and sync via scripts/."
  - summary: "4. How does client-side search work without a backend?"
    text: "docs/search.json builds a static JSON index at compile time that components/global-search.html queries instantaneously."
---

{% include components/meta-headline.html text="1. Single Disclosure Item (Light)" level="h2" %}
{% include components/details.html items=page.single_detail %}

{% include components/meta-headline.html text="2. Multi-Item Disclosure Group (4 Items, Light)" level="h2" %}
{% include components/details.html items=page.multi_details %}

{% include components/meta-headline.html text="3. Multi-Item Disclosure Group (4 Items, Dark)" level="h2" %}
{% include components/details.html items=page.multi_details dark=true %}

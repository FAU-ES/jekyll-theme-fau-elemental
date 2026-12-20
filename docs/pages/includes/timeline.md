---
layout: page
title: "Timeline"
permalink: /includes/timeline/
timeline_primary:
  - title: "1743 — University Foundation"
    content: |
      Friedrich, Margrave of Brandenburg-Bayreuth, founds the university in Bayreuth before relocating it to Erlangen.
  - title: "1966 — Faculty of Engineering Established"
    content: |
      FAU becomes the first classical German university to integrate a full Faculty of Engineering (*Technische Fakultät*).
  - title: "2026 — FAU-Elemental Design System & Jekyll Port"
    content: |
      Unified corporate design across WordPress block themes and static Jekyll repositories.
timeline_anchors:
  - id: "milestone-proposal"
    title: "Phase 1 — Project Proposal"
    content: |
      Define research objectives, system model, and evaluation milestones with your advisor.
  - id: "milestone-prototype"
    title: "Phase 2 — Prototype & Benchmark"
    content: |
      Implement the distributed consensus prototype and collect reproducible latency metrics.
  - id: "milestone-defense"
    title: "Phase 3 — Submission & Defense"
    content: |
      Submit the final report and present experimental findings at the research colloquium.
---

{% include elements/timeline.html items=page.timeline_primary %}

{% capture code_primary %}
```yaml
---
timeline_primary:
  - title: "1743 — University Foundation"
    content: |
      Friedrich, Margrave of Brandenburg-Bayreuth, founds the university in Bayreuth before relocating it to Erlangen.
  - title: "1966 — Faculty of Engineering Established"
    content: |
      FAU becomes the first classical German university to integrate a full Faculty of Engineering (*Technische Fakultät*).
  - title: "2026 — FAU-Elemental Design System & Jekyll Port"
    content: |
      Unified corporate design across WordPress block themes and static Jekyll repositories.
---
```

```liquid
{% raw %}{% include elements/timeline.html
   items=page.timeline_primary
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Timeline** component (`_includes/elements/timeline.html`) renders a vertical ordered list (`<ol class="timeline">` inside `.wp-block-rrze-elements-timeline`) of chronological milestones or project phases. On desktop viewports, milestone cards (`.tooltip` with `.tooltip-arrow`) alternate left and right along a central vertical axis, collapsing into a single-column left-aligned track on mobile. Each milestone renders an optional label (`<h{{ heading_level }} class="timeline-label">`), Markdown-formatted body copy (`item.content | markdownify`), and an optional anchor `id` for deep linking. It originates from the WordPress plugin **rrze-elements-blocks** (`rrze-elements/timeline`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/timeline.html`:

{% capture params_timeline %}
**`items`** *(required)*: Array of milestone objects defined in page front matter or a `_data` file. Each item supports:
* **`title`** *(optional)*: Milestone headline rendered inside `<h{{ heading_level }} class="timeline-label">`.
* **`content`** *(required)*: Markdown or HTML description rendered inside `.tooltip` via `markdownify`.
* **`id`** *(optional)*: HTML `id` attribute placed on `<li class="wp-block-rrze-elements-timeline-item">` for deep-link anchors (alias: `anchor`).

**`heading_level`** *(optional)*: Heading tag level for `item.title` (`2`–`6`, default `3`).

**`class`** *(optional)*: Additional CSS class(es) appended to `.wp-block-rrze-elements-timeline`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_timeline %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Deep-Link Anchors & Custom Heading Level (id, heading_level=4)" level="h3" %}

Demonstrates `heading_level=4` and per-item `id` anchor targets (`#milestone-proposal`, `#milestone-prototype`, `#milestone-defense`).

{% include elements/timeline.html heading_level=4 items=page.timeline_anchors %}

{% capture code_anchors %}
```yaml
---
timeline_anchors:
  - id: "milestone-proposal"
    title: "Phase 1 — Project Proposal"
    content: |
      Define research objectives, system model, and evaluation milestones with your advisor.
  - id: "milestone-prototype"
    title: "Phase 2 — Prototype & Benchmark"
    content: |
      Implement the distributed consensus prototype and collect reproducible latency metrics.
  - id: "milestone-defense"
    title: "Phase 3 — Submission & Defense"
    content: |
      Submit the final report and present experimental findings at the research colloquium.
---
```

```liquid
{% raw %}{% include elements/timeline.html
   heading_level=4
   items=page.timeline_anchors
%}{% endraw %}
```
{% endcapture %}
{% capture details_anchors %}{% include components/details.html summary="Show code" content=code_anchors %}{% endcapture %}
{% include elements/alert.html style="example" content=details_anchors %}

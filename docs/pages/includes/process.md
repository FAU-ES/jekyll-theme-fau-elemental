---
layout: page
title: "Process"
permalink: /includes/process/
process_primary:
  - step_label: "Step 1"
    title: "Choose Your Degree Program"
    content: |
      Browse over 265 Bachelor's, Master's, and State Examination programs across FAU's five faculties and check admission requirements.
  - step_label: "Step 2"
    title: "Submit Online Application"
    content: |
      Register in the **campo** portal, upload certified transcripts and language certificates, and submit your application before the deadline.
  - step_label: "Step 3"
    title: "Enroll & Start Studying"
    content: |
      Accept your admission offer, transfer the semester fee, activate your IdM account, and attend orientation week.
process_isohypsen_dark:
  - step: "01"
    title: "Problem Formulation & Threat Model"
    content: |
      Specify system assumptions, safety and liveness properties, and adversarial fault bounds.
  - step: "02"
    title: "Protocol Design & Formal Verification"
    content: |
      Construct the distributed consensus protocol and verify invariants with model checking.
  - step: "03"
    title: "Testbed Evaluation & Artifact Release"
    content: |
      Benchmark throughput and tail latency on the Erlangen edge cluster and publish reproducible artifacts.
  - step: "04"
    title: "Profit!"
    content: |
      All is well!
---

{% include elements/process.html items=page.process_primary %}

{% capture code_primary %}
```yaml
---
process_primary:
  - step_label: "Step 1"
    title: "Choose Your Degree Program"
    content: |
      Browse over 265 Bachelor's, Master's, and State Examination programs across FAU's five faculties and check admission requirements.
  - step_label: "Step 2"
    title: "Submit Online Application"
    content: |
      Register in the **campo** portal, upload certified transcripts and language certificates, and submit your application before the deadline.
  - step_label: "Step 3"
    title: "Enroll & Start Studying"
    content: |
      Accept your admission offer, transfer the semester fee, activate your IdM account, and attend orientation week.
---
```

```liquid
{% raw %}{% include elements/process.html
   items=page.process_primary
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Process** component (`_includes/elements/process.html`) renders a sequential step-by-step workflow (`<ol class="process">` inside `.wp-block-rrze-elements-process`) where each step (`li.wp-block-rrze-elements-process-step`) pairs a left-column step indicator (`step_label`) with a right-column content card (`.step-content`) connected vertically by directional downward chevron notches (`::before` / `::after`). On containers narrower than `790px` (`@container (width < 790px)`), each step stacks vertically with a dark header banner above the content panel. It supports FAU's topographic contour-line pattern (`class="is-style-isohypsen"`), custom heading levels (`heading_level`), and inverted dark mode (`dark=true`). It originates from the WordPress plugin **rrze-elements-blocks** (`rrze-elements/process`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/process.html`:

{% capture params_process %}
**`items`** *(required)*: Array of process step objects defined in page front matter or a `_data` file. Each item supports:
* **`step_label`** *(required)*: Step indicator displayed in the left column inside `<p class="rrze-elements-blocks-process-step-label">` (alias: `step`; e.g., `"Step 1"`, `"01"`, `"Phase I"`).
* **`title`** *(optional)*: Step headline rendered inside `<h{{ heading_level }} class="process-step-label">`.
* **`content`** *(required)*: Markdown or HTML body copy rendered inside `.step-content` via `markdownify`.

**`heading_level`** *(optional)*: Heading tag level for `item.title` (`2`–`6`, default `3`).

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the process list in `<div class="wp-block-group is-style-dark">`, inverting the step labels to white and the step cards to white with dark text.

**`class`** *(optional)*: Additional CSS class(es) appended to `.wp-block-rrze-elements-process` (e.g., `class="is-style-isohypsen"` for FAU's topographic contour-line background texture).
{% endcapture %}
{% include elements/alert.html style="info" content=params_process %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Topographic Isohypsen Style, Custom Heading Level & Dark Mode (class=&quot;is-style-isohypsen&quot;, heading_level=4, dark=true)" level="h3" %}

Demonstrates `class="is-style-isohypsen"` (topographic contour-line texture), `heading_level=4`, the `step` alias (`"01"`, `"02"`, `"03"`), and `dark=true` (inverting step cards to white on a dark FAU-Blue section).

{% include elements/process.html class="is-style-isohypsen" heading_level=4 items=page.process_isohypsen_dark dark=true %}

{% capture code_isohypsen_dark %}
```yaml
---
process_isohypsen_dark:
  - step: "01"
    title: "Problem Formulation & Threat Model"
    content: |
      Specify system assumptions, safety and liveness properties, and adversarial fault bounds.
  - step: "02"
    title: "Protocol Design & Formal Verification"
    content: |
      Construct the distributed consensus protocol and verify invariants with model checking.
  - step: "03"
    title: "Testbed Evaluation & Artifact Release"
    content: |
      Benchmark throughput and tail latency on the Erlangen edge cluster and publish reproducible artifacts.
  - step: "04"
    title: "Profit!"
    content: |
      All is well!
---
```

```liquid
{% raw %}{% include elements/process.html
   class="is-style-isohypsen"
   heading_level=4
   items=page.process_isohypsen_dark
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_isohypsen_dark %}{% include components/details.html summary="Show code" content=code_isohypsen_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_isohypsen_dark %}


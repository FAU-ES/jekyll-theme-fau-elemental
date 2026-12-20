---
layout: page
title: "Accordion"
permalink: /includes/accordion/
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
accordion_faculty_colors:
  - title: "Faculty of Humanities, Social Sciences, and Theology (phil)"
    color: "phil"
    symbol: "school"
    content: "Uses the `phil` faculty accent class (`.accordion-group.phil`)."
  - title: "Faculty of Sciences (nat)"
    color: "nat"
    symbol: "science"
    content: "Uses the `nat` faculty accent class (`.accordion-group.nat`)."
  - title: "Faculty of Medicine (med)"
    color: "med"
    symbol: "medical_services"
    content: "Uses the `med` faculty accent class (`.accordion-group.med`)."
  - title: "Faculty of Business, Economics, and Law (rw)"
    color: "rw"
    symbol: "balance"
    content: "Uses the `rw` faculty accent class (`.accordion-group.rw`)."
  - title: "Faculty of Engineering (tf)"
    color: "tf"
    symbol: "precision_manufacturing"
    content: "Uses the `tf` faculty accent class (`.accordion-group.tf`)."
---


{% include elements/accordion.html id="docs-accordion-light" expand_all=true expand_label="Expand all" items=page.accordion_items %}

{% capture code_primary %}
```yaml
---
accordion_items:
  - title: "Admission Requirements & Application Deadlines"
    symbol: "school"
    open: true
    content: |
      Applicants must hold a Bachelor's degree in Computer Science.
      * **Winter Semester:** Apply by July 15
      * **Summer Semester:** Apply by January 15
  - title: "Module Handbook & Examination Regulations"
    symbol: "menu_book"
    suffix: "PO 2026"
    content: |
      Published in **Campo** and **StudOn**.
  - title: "Contact & Student Advisory Service"
    symbol: "support_agent"
    content: |
      Contact our academic advisors during Tuesday office hours.
---
```

```liquid
{% raw %}{% include elements/accordion.html
   id="docs-accordion-light"
   expand_all=true
   expand_label="Expand all"
   items=page.accordion_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Accordion** component (`_includes/elements/accordion.html`) renders vertically stacked, expandable content panels for structuring FAQs, module details, or multi-step guidelines without cluttering the page. It originates from the WordPress plugin **rrze-elements-blocks** (`wp-block-rrze-elements-accordions`) and is styled via `rrze-elements-blocks.css` and `rrze-elements-blocks-elemental-compatibility.css`.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/accordion.html`:

{% capture params_accordion %}
**`items`** *(required)*: Array of panel objects defined in page front matter or a `_data` file. Each item supports:

* **`title`**: Heading text displayed inside the clickable toggle button (defaults to `'…'`).
* **`content`**: Body text rendered via Jekyll's `markdownify` filter inside `.accordion-body`.
* **`symbol`** / **`icon`**: Icon rendered before the title. Plain names (e.g., `"school"`) resolve to the `symbols` SVG set; space- or slash-delimited values (e.g., `"solid/circle-info"`) pass directly to `{% raw %}{% icon %}{% endraw %}`.
* **`suffix`**: Short badge/label rendered to the right of the title inside `.accordion-suffix` (e.g., `"PO 2026"`).
* **`color`**: Per-item faculty color modifier applied to `.accordion-group`. Supported CSS values: `phil`, `nat`, `med`, `rw`, `tf` (overrides the top-level `color` parameter).
* **`open`**: Boolean (`true` / `false`, default `false`). When `true`, the panel starts expanded on page load.
* **`id`**: Custom HTML `id` for the panel container (defaults to `<id>-panel-<index>`).

**`id`** *(optional)*: Unique HTML `id` prefix for the accordion group and its panels (defaults to `'accordion-1'`). Use distinct `id` values when placing multiple accordions on the same page.

**`expand_all`** *(optional)*: Boolean (`true` / `false`, default `false`). Renders an "Expand all / Collapse all" control bar above the panels.

**`expand_label`** *(optional)*: Custom text label for the expand-all button when `expand_all=true` (defaults to `'Expand all'`).

**`heading_level`** *(optional)*: Numeric heading level (`2`–`6`, default `2`) used for `.accordion-heading` (`<h2 class="accordion-heading">` by default).

**`color`** *(optional)*: Default faculty color class applied to every `.accordion-group` unless overridden on an individual item. Supported CSS values: `phil`, `nat`, `med`, `rw`, `tf`.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the accordion in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue surfaces.

**`class`** *(optional)*: Custom CSS class for the outer wrapper (defaults to `'wp-block-rrze-elements-accordions'`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_accordion %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Faculty Color Variants (color: phil, nat, med, rw, tf)" level="h3" %}

Demonstrates all five hard-coded faculty accent classes supported in `rrze-elements-blocks-elemental-compatibility.css` (`phil`, `nat`, `med`, `rw`, `tf`). Each item here sets its own `color` key, or you can pass `color="tf"` directly on the `{% raw %}{% include %}{% endraw %}` tag to style all panels uniformly.

{% include elements/accordion.html id="docs-accordion-colors" items=page.accordion_faculty_colors %}

{% capture code_colors %}
```yaml
---
accordion_faculty_colors:
  - title: "Faculty of Humanities, Social Sciences, and Theology (phil)"
    color: "phil"
    symbol: "school"
    content: "Uses the `phil` accent class (`.accordion-group.phil`)."
  - title: "Faculty of Sciences (nat)"
    color: "nat"
    symbol: "science"
    content: "Uses the `nat` accent class (`.accordion-group.nat`)."
  - title: "Faculty of Medicine (med)"
    color: "med"
    symbol: "medical_services"
    content: "Uses the `med` accent class (`.accordion-group.med`)."
  - title: "Faculty of Business, Economics, and Law (rw)"
    color: "rw"
    symbol: "balance"
    content: "Uses the `rw` accent class (`.accordion-group.rw`)."
  - title: "Faculty of Engineering (tf)"
    color: "tf"
    symbol: "precision_manufacturing"
    content: "Uses the `tf` faculty accent class (`.accordion-group.tf`)."
---
```

```liquid
{% raw %}{% include elements/accordion.html
   id="docs-accordion-colors"
   items=page.accordion_faculty_colors
%}

<!-- Or apply one faculty color to all panels: -->
{% include elements/accordion.html
   id="docs-accordion-tf"
   color="tf"
   items=page.accordion_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_colors %}{% include components/details.html summary="Show code" content=code_colors %}{% endcapture %}
{% include elements/alert.html style="example" content=details_colors %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Heading Level Override (heading_level)" level="h3" %}

Demonstrates `heading_level=4` (rendering `<h4 class="accordion-heading">` instead of `<h2>`) and `expand_all=false` so nested accordions preserve semantic heading hierarchy inside subsections.

{% include elements/accordion.html id="docs-accordion-h4" heading_level=4 expand_all=false items=page.accordion_items %}

{% capture code_heading %}
```yaml
---
accordion_items:
  - title: "Admission Requirements & Application Deadlines"
    symbol: "school"
    open: true
    content: |
      Applicants must hold a Bachelor's degree in Computer Science.
  - title: "Module Handbook & Examination Regulations"
    symbol: "menu_book"
    suffix: "PO 2026"
    content: |
      Published in **Campo** and **StudOn**.
---
```

```liquid
{% raw %}{% include elements/accordion.html
   id="docs-accordion-h4"
   heading_level=4
   expand_all=false
   items=page.accordion_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_heading %}{% include components/details.html summary="Show code" content=code_heading %}{% endcapture %}
{% include elements/alert.html style="example" content=details_heading %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Dark Mode (dark=true)" level="h3" %}

Demonstrates `dark=true`, which wraps the accordion in `<div class="wp-block-group is-style-dark">` so borders, toggle icons, and body text invert cleanly for dark FAU-Blue sections.

{% include elements/accordion.html id="docs-accordion-dark" dark=true expand_all=true items=page.accordion_items %}

{% capture code_dark %}
```yaml
---
accordion_items:
  - title: "Admission Requirements & Application Deadlines"
    symbol: "school"
    open: true
    content: |
      Applicants must hold a Bachelor's degree in Computer Science.
  - title: "Module Handbook & Examination Regulations"
    symbol: "menu_book"
    suffix: "PO 2026"
    content: |
      Published in **Campo** and **StudOn**.
---
```

```liquid
{% raw %}{% include elements/accordion.html
   id="docs-accordion-dark"
   dark=true
   expand_all=true
   items=page.accordion_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


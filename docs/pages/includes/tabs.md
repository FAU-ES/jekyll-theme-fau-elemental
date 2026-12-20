---
layout: page
title: "Tabs"
permalink: /includes/tabs/
tabs_items:
  - title: "Overview"
    symbol: "info"
    content: |
      The **B.Sc. Computer Science** program covers algorithms, software engineering, computer architecture, and artificial intelligence across six semesters.
  - title: "Curriculum"
    symbol: "menu_book"
    suffix: "180 ECTS"
    content: |
      Core modules span semesters 1–4, followed by specialization tracks and the Bachelor's thesis in semesters 5–6.
      * **Mandatory Modules:** 120 ECTS
      * **Elective Specialization:** 45 ECTS
      * **Bachelor's Thesis:** 15 ECTS
  - title: "Application"
    symbol: "edit_calendar"
    content: |
      Applications for the winter semester open in **May** and close on **July 15** via the FAU **Campo** portal.
tabs_text_only:
  - title: "Winter Semester"
    content: |
      Lectures begin in **mid-October** and run through **early February**.
  - title: "Summer Semester"
    content: |
      Lectures begin in **mid-April** and run through **late July**.
---

{% include elements/tabs.html id="docs-tabs-primary" items=page.tabs_items %}

{% capture code_primary %}
```yaml
---
tabs_items:
  - title: "Overview"
    symbol: "info"
    content: |
      The **B.Sc. Computer Science** program covers algorithms,
      software engineering, and artificial intelligence.
  - title: "Curriculum"
    symbol: "menu_book"
    suffix: "180 ECTS"
    content: |
      Core modules span semesters 1–4, followed by electives.
      * **Mandatory Modules:** 120 ECTS
      * **Elective Specialization:** 45 ECTS
      * **Bachelor's Thesis:** 15 ECTS
  - title: "Application"
    symbol: "edit_calendar"
    content: |
      Applications open in **May** and close on **July 15**.
---
```

```liquid
{% raw %}{% include elements/tabs.html
   id="docs-tabs-primary"
   items=page.tabs_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Tabs** component (`_includes/elements/tabs.html`) organizes related content sections into an accessible ARIA `tablist` (`role="tablist" class="manual"`) with switchable `tabpanel` containers. On `window.load`, the upstream `TabsManual` script activates the first tab, hides inactive panels with `.is-hidden`, and enables switching via pointer clicks or keyboard navigation (`ArrowLeft`, `ArrowRight`, `Home`, `End`). When printed, all tab panels expand sequentially using hidden `.print-only` headings controlled by `heading_level`. It originates from the WordPress plugin **rrze-elements-blocks** (`wp-block-rrze-elements-tabs`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/tabs.html`:

{% capture params_tabs %}
**`items`** *(required)*: Array of tab objects defined in page front matter or a `_data` file. Each item supports:

* **`title`**: Label displayed inside the `[role="tab"]` button and inside the `.print-only` heading of its panel.
* **`content`**: Body content rendered via Jekyll's `markdownify` filter inside `.wp-block-rrze-elements-tab[role="tabpanel"]`.
* **`symbol`** / **`icon`**: Optional icon rendered before the tab label. Plain names (e.g., `"info"`) resolve to the `symbols` SVG set; space- or slash-delimited values (e.g., `"solid/circle-info"`) pass directly to `{% raw %}{% icon %}{% endraw %}`.
* **`suffix`**: Optional short badge/label rendered inside `<span class="tab-suffix">` after the title (e.g., `"180 ECTS"`).
* **`id`**: Custom HTML `id` for the tab button (defaults to `<id>-tab-<index>`), linking `aria-controls` and `aria-labelledby` to `tab-<id>_tabpanel_tab-label-<tab_id>`.

**`id`** *(optional)*: Unique HTML `id` prefix for the tablist container (`id="tabs-<id>"`, defaults to `'tabs-1'`). Use distinct `id` values when placing multiple tab groups on the same page.

**`color`** *(optional)*: Legacy color modifier class appended to `.rrze-elements-tabs.primary` (`primary`, `zentral`, `phil`, `med`, `nat`, `rw`, `tf`). In `FAU-Elemental`, faculty tab colors are intentionally disabled by `rrze-elements-blocks-elemental-compatibility.css`, so all tabs use the unified FAU-Elemental palette (`#dfe2e7`).

**`heading_level`** *(optional)*: Numeric heading level (`2`–`6`, default `3`) used for `<h{{ heading_level }} class="print-only">` inside each tabpanel when printing.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the component in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue surfaces.

**`class`** *(optional)*: Custom CSS class for the outer wrapper (defaults to `'wp-block-rrze-elements-tabs'`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_tabs %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Minimal Text-Only Tabs (items without symbol or suffix)" level="h3" %}

Demonstrates a compact two-tab bar without icons (`symbol`) or badges (`suffix`).

{% include elements/tabs.html id="docs-tabs-minimal" items=page.tabs_text_only %}

{% capture code_minimal %}
```yaml
---
tabs_text_only:
  - title: "Winter Semester"
    content: |
      Lectures begin in **mid-October** and run through **early February**.
  - title: "Summer Semester"
    content: |
      Lectures begin in **mid-April** and run through **late July**.
---
```

```liquid
{% raw %}{% include elements/tabs.html
   id="docs-tabs-minimal"
   items=page.tabs_text_only
%}{% endraw %}
```
{% endcapture %}
{% capture details_minimal %}{% include components/details.html summary="Show code" content=code_minimal %}{% endcapture %}
{% include elements/alert.html style="example" content=details_minimal %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Print Heading Level Override (heading_level)" level="h3" %}

Demonstrates `heading_level=4` so the hidden `.print-only` headings rendered inside each `[role="tabpanel"]` use `<h4>` instead of the default `<h3>` when printing the page.

{% include elements/tabs.html id="docs-tabs-heading" heading_level=4 items=page.tabs_items %}

{% capture code_heading %}
```yaml
---
tabs_items:
  - title: "Overview"
    symbol: "info"
    content: |
      The **B.Sc. Computer Science** program overview.
  - title: "Curriculum"
    symbol: "menu_book"
    suffix: "180 ECTS"
    content: |
      Core modules and specialization tracks.
---
```

```liquid
{% raw %}{% include elements/tabs.html
   id="docs-tabs-heading"
   heading_level=4
   items=page.tabs_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_heading %}{% include components/details.html summary="Show code" content=code_heading %}{% endcapture %}
{% include elements/alert.html style="example" content=details_heading %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Dark Mode (dark=true)" level="h3" %}

Demonstrates `dark=true`, which wraps the tabs in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue sections.

{% include elements/tabs.html id="docs-tabs-dark" dark=true items=page.tabs_items %}

{% capture code_dark %}
```yaml
---
tabs_items:
  - title: "Overview"
    symbol: "info"
    content: |
      The **B.Sc. Computer Science** program overview.
  - title: "Curriculum"
    symbol: "menu_book"
    suffix: "180 ECTS"
    content: |
      Core modules and specialization tracks.
---
```

```liquid
{% raw %}{% include elements/tabs.html
   id="docs-tabs-dark"
   dark=true
   items=page.tabs_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

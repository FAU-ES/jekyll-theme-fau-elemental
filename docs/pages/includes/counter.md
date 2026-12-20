---
layout: page
title: "Counter"
permalink: /includes/counter/
counter_primary:
  - title: "40000"
    description: "Enrolled Students"
    button_text: "Study at FAU"
    button_url: "/includes/"
  - title: "650"
    description: "Professors & Chairs"
    button_text: "Faculties"
    button_url: "/includes/"
  - title: "265"
    description: "Degree Programs"
    button_text: "Explore Programs"
    button_url: "/includes/"
  - title: "1743"
    description: "Year Founded"
counter_outlined:
  - title: "1200"
    description: "Research Projects (is-style-outlined)"
    font_size: "medium"
    button_text: "Research"
    button_url: "/includes/"
    aria_label: "Explore FAU research projects"
  - title: "500"
    description: "Partner Universities Worldwide"
    font_size: "medium"
    button_text: "International"
    button_url: "/includes/"
    aria_label: "View international partner universities"
  - title: "70"
    description: "Partner Countries"
    font_size: "medium"
counter_dark:
  - title: "5"
    description: "Faculties"
  - title: "3"
    description: "Campus Cities"
  - title: "1"
    description: "Excellence University"
---

{% include elements/counter.html columns=4 items=page.counter_primary %}

{% capture code_primary %}
```yaml
---
counter_primary:
  - title: "40000"
    description: "Enrolled Students"
    button_text: "Study at FAU"
    button_url: "/includes/"
  - title: "650"
    description: "Professors & Chairs"
    button_text: "Faculties"
    button_url: "/includes/"
  - title: "265"
    description: "Degree Programs"
    button_text: "Explore Programs"
    button_url: "/includes/"
  - title: "1743"
    description: "Year Founded"
---
```

```liquid
{% raw %}{% include elements/counter.html
   columns=4
   items=page.counter_primary
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Counter** component (`_includes/elements/counter.html`) renders a responsive multi-column row (`wp-block-rrze-elements-counter-row rrze-elements-column-<columns>`) of animated key-figure cards (`<dl class="rrze-elements-counter">`). Numeric values inside `.fau-counter-data` animate smoothly with GSAP (`2` seconds duration) when scrolled into view using configurable `start_value` and `stagger` (in seconds) attributes, formatting integers with German thousands separators (`.`). It supports standard FAU-Elemental divider columns, `class="is-style-outlined"`, three figure sizes (`large`, `medium`, `normal`), optional ghost action links, and dark mode sections (`dark=true`). It originates from the WordPress plugin **rrze-elements-blocks** (`rrze-elements/counter-row`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/counter.html`:

{% capture params_counter %}
**`items`** *(required)*: Array of counter items defined in page front matter or a `_data` file. Each item supports:
* **`title`** *(required)*: Numeric figure rendered inside `<span class="fau-counter-data rrze-counter-<font_size>">` (alias: `value`).
* **`description`** *(required)*: Supporting caption rendered inside `<dd>` (alias: `label`).
* **`button_text`** *(optional)*: Label for the optional `.standard-btn.ghost-btn` link below `description`. Both `button_text` and `button_url` (or `url`) must be non-empty for the button to appear.
* **`button_url`** *(optional)*: Target URL for the action link, processed with `relative_url` (alias: `url`).
* **`aria_label`** *(optional)*: Accessible `aria-label` attribute added to the action link.
* **`font_size`** *(optional)*: Per-item figure size override (`large`, `medium`, or `normal`), overriding row-level `font_size`.
* **`duration`** *(optional)*: Per-item `data-duration` attribute in seconds (default `1`).
* **`stagger`** *(optional)*: Per-item `data-stagger` attribute in seconds.

**`columns`** *(optional)*: Number of grid columns (`1`–`4`, defaults to `items.size`, clamped to a maximum of `4`).

**`font_size`** *(optional)*: Default figure size class `rrze-counter-<font_size>` applied to all items in the row (defaults to `'large'`). Supported CSS values: `large` (`4rem`), `medium` (`1.25rem`), `normal` (`1rem`).

**`start_value`** *(optional)*: Initial numeric value (`data-startValue`, default `0`) from which counters begin counting when scrolled into view. Can be lower (counting up) or higher (counting down) than `title`.

**`stagger`** *(optional)*: Stagger delay in **seconds** (`data-stagger`, typically `0` to `0.5`, e.g., `0.25`) between consecutive counter animations in the row.

**`duration`** *(optional)*: Default `data-duration` attribute in seconds passed to each counter item.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Adds `is-style-dark` to the outer `.wp-block-group` wrapper.

**`class`** *(optional)*: Additional CSS class(es) appended to `.wp-block-rrze-elements-counter-row` (e.g., `class="is-style-outlined"`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_counter %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Outlined Style, Medium Figure Size & Custom Start Value (class=&quot;is-style-outlined&quot;, start_value=0, font_size=&quot;medium&quot;)" level="h3" %}

Demonstrates `class="is-style-outlined"`, `start_value=0`, `font_size="medium"`, and accessible `aria_label` attributes.

{% include elements/counter.html columns=3 class="is-style-outlined" start_value=0 items=page.counter_outlined %}

{% capture code_outlined %}
```yaml
---
counter_outlined:
  - title: "1200"
    description: "Research Projects (is-style-outlined)"
    font_size: "medium"
    button_text: "Research"
    button_url: "/includes/"
    aria_label: "Explore FAU research projects"
  - title: "500"
    description: "Partner Universities Worldwide"
    font_size: "medium"
    button_text: "International"
    button_url: "/includes/"
    aria_label: "View international partner universities"
  - title: "70"
    description: "Partner Countries"
    font_size: "medium"
---
```

```liquid
{% raw %}{% include elements/counter.html
   columns=3
   class="is-style-outlined"
   start_value=0
   stagger=0.25
   items=page.counter_outlined
%}{% endraw %}
```
{% endcapture %}
{% capture details_outlined %}{% include components/details.html summary="Show code" content=code_outlined %}{% endcapture %}
{% include elements/alert.html style="example" content=details_outlined %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Dark Mode Section Without Action Buttons (dark=true)" level="h3" %}

Demonstrates `dark=true` for dark FAU-Blue landing page sections with compact text-only counter cards.

{% include elements/counter.html columns=3 items=page.counter_dark dark=true %}

{% capture code_dark %}
```yaml
---
counter_dark:
  - title: "5"
    description: "Faculties"
  - title: "3"
    description: "Campus Cities"
  - title: "1"
    description: "Excellence University"
---
```

```liquid
{% raw %}{% include elements/counter.html
   columns=3
   items=page.counter_dark
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


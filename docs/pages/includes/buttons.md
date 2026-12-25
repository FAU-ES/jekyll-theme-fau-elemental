---
layout: page
title: "Buttons"
permalink: /includes/buttons/
button_row:
  - text: "Primary Button"
    url: "/configuration/"
    style: "primary"
  - text: "Secondary Button"
    url: "/configuration/"
    style: "secondary"
  - text: "Tertiary Button"
    url: "/configuration/"
    style: "ternary"
---

{% include components/buttons.html items=page.button_row %}

{% capture code_primary %}
```yaml
---
button_row:
  - text: "Primary Button"
    url: "/configuration/"
    style: "primary"
  - text: "Secondary Button"
    url: "/configuration/"
    style: "secondary"
  - text: "Tertiary Button"
    url: "/configuration/"
    style: "ternary"
---
```

```liquid
{% raw %}{% include components/buttons.html items=page.button_row %}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Buttons** component (`_includes/components/buttons.html`) renders FAU-Elemental call-to-action button containers (`<div class="wp-block-buttons is-layout-flex wp-block-buttons-is-layout-flex">`) with one or more `<div class="wp-block-button">` items. It supports three visual styles—**primary** (solid dark-blue bar with FAU-Blue arrow box), **secondary** (outlined button with dark-blue arrow box), and **tertiary / ternary** (inline text link with animated arrow)—in both **single-button mode** (`text`, `url`, `style`) and **multi-button row mode** (`items`), as well as dark FAU-Blue sections (`dark=true`). It originates from the WordPress theme **FAU-Elemental** (`core/buttons` and `core/button`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/buttons.html`:

{% capture params_buttons %}
**Single-Button Mode:**
* **`text`** *(required when `items` is omitted)*: Button label text (defaults to `''`; nothing renders when empty).
* **`url`** *(optional)*: Destination path or external URL (defaults to `'#'`; relative paths are automatically processed with `relative_url`).
* **`style`** *(optional)*: Visual button style (`primary`, `secondary`, or `ternary` / `tertiary`; defaults to `'primary'`).

**Multi-Button Group Mode:**
* **`items`** *(optional)*: Array of button objects defined in page front matter or a `_data` file. When provided, `items` takes precedence over single-button parameters and renders all buttons side by side inside a single `.wp-block-buttons` flex container. Each item supports:
  * **`text`** *(required)*: Button label text.
  * **`url`** *(optional)*: Destination path or external URL (defaults to `'#'`).
  * **`style`** *(optional)*: Visual button style (`primary`, `secondary`, or `ternary` / `tertiary`; defaults to `'primary'`).

**Shared Display Options:**
* **`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the `.wp-block-buttons` container in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue sections.
{% endcapture %}
{% include elements/alert.html style="info" content=params_buttons %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Single Primary Button (Default Style)" level="h3" %}

Demonstrates a standalone primary button using `text` and `url` without specifying `style` (defaults to `"primary"`).

{% include components/buttons.html
   text="Explore Degree Programs"
   url="/configuration/"
%}

{% capture code_single_primary %}
```liquid
{% raw %}{% include components/buttons.html
   text="Explore Degree Programs"
   url="/configuration/"
%}{% endraw %}
```
{% endcapture %}
{% capture details_single_primary %}{% include components/details.html summary="Show code" content=code_single_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_single_primary %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Single Secondary Button (style=&quot;secondary&quot;)" level="h3" %}

Demonstrates a standalone outlined secondary button with `style="secondary"`.

{% include components/buttons.html
   text="Download Study Regulations"
   url="/includes/"
   style="secondary"
%}

{% capture code_single_secondary %}
```liquid
{% raw %}{% include components/buttons.html
   text="Download Study Regulations"
   url="/includes/"
   style="secondary"
%}{% endraw %}
```
{% endcapture %}
{% capture details_single_secondary %}{% include components/details.html summary="Show code" content=code_single_secondary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_single_secondary %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Single Ternary / Tertiary Button (style=&quot;ternary&quot;)" level="h3" %}

Demonstrates a standalone inline arrow button using `style="ternary"` (alias: `"tertiary"`).

{% include components/buttons.html
   text="View All Research Groups"
   url="/includes/"
   style="ternary"
%}

{% capture code_single_ternary %}
```liquid
{% raw %}{% include components/buttons.html
   text="View All Research Groups"
   url="/includes/"
   style="ternary"
%}{% endraw %}
```
{% endcapture %}
{% capture details_single_ternary %}{% include components/details.html summary="Show code" content=code_single_ternary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_single_ternary %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="4. Multi-Button Row in Dark Mode (items, dark=true)" level="h3" %}

Demonstrates rendering a primary, secondary, and ternary button group inside a dark FAU-Blue section (`dark=true`).

{% include components/buttons.html items=page.button_row dark=true %}

{% capture code_dark %}
```liquid
{% raw %}{% include components/buttons.html
   items=page.button_row
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


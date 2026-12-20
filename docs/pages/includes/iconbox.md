---
layout: page
title: "Icon Box"
permalink: /includes/iconbox/
iconbox_primary:
  - symbol: "school"
    title: "Material Symbol Icon"
    description: "Resolves canonical Material Symbol names ('school') automatically to the symbols SVG set."
    button_text: "Explore Includes"
    button_url: "/includes/"
  - symbol: "solid server"
    title: "Font Awesome Solid Icon"
    description: "Supports space- or slash-delimited Font Awesome icons ('solid server')."
    button_text: "View Architecture"
    button_url: "/includes/"
  - symbol: "fau-icons fau_engineering"
    title: "FAU Custom Sprite Icon"
    description: "Supports FAU custom icon sets ('fau-icons fau_engineering')."
    button_text: "Faculty Guidelines"
    button_url: "/includes/"
iconbox_two_small:
  - symbol: "memory"
    title: "Edge & Cloud Systems"
    description: "Uses font_size=\"small\" (rrze-iconbox-small) for compact sub-feature headings."
    button_text: "Explore"
    button_url: "/includes/"
    aria_label: "Explore Edge and Cloud Systems research"
  - symbol: "shield"
    title: "Byzantine Fault Tolerance"
    description: "Resilient consensus protocols verified under adversarial network conditions."
    button_text: "Details"
    button_url: "/includes/"
    aria_label: "View details on Byzantine Fault Tolerance"
iconbox_four:
  - symbol: "eco"
    title: "Column 1"
    description: "First box in a 4-column iconbox row without action buttons."
  - symbol: "public"
    title: "Column 2"
    description: "Second box in a 4-column iconbox row without action buttons."
  - symbol: "science"
    title: "Column 3"
    description: "Third box in a 4-column iconbox row without action buttons."
  - symbol: "groups"
    title: "Column 4"
    description: "Fourth box in a 4-column iconbox row without action buttons."
---

{% include elements/iconbox.html columns=3 items=page.iconbox_primary %}

{% capture code_primary %}
```yaml
---
iconbox_primary:
  - symbol: "school"
    title: "Material Symbol Icon"
    description: "Resolves canonical Material Symbol names ('school') automatically."
    button_text: "Explore Includes"
    button_url: "/includes/"
  - symbol: "solid server"
    title: "Font Awesome Solid Icon"
    description: "Supports space- or slash-delimited Font Awesome icons ('solid server')."
    button_text: "View Architecture"
    button_url: "/includes/"
  - symbol: "fau-icons fau_engineering"
    title: "FAU Custom Sprite Icon"
    description: "Supports FAU custom icon sets ('fau-icons fau_engineering')."
    button_text: "Faculty Guidelines"
    button_url: "/includes/"
---
```

```liquid
{% raw %}{% include elements/iconbox.html
   columns=3
   items=page.iconbox_primary
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Icon Box** component (`_includes/elements/iconbox.html`) renders a responsive multi-column row (`wp-block-rrze-elements-iconbox-row rrze-elements-column-<columns>`) of feature callouts pairing an inline SVG icon (`.rrze-iconbox-icon`) with a definition-list headline (`<dt>`), body description (`<dd>`), and optional ghost action link (`a.standard-btn.ghost-btn`). It originates from the WordPress plugin **rrze-elements-blocks** (`rrze-elements/iconbox-row`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/iconbox.html`:

{% capture params_iconbox %}
**`items`** *(required)*: Array of iconbox entries defined in page front matter or a `_data` file. An item renders only when `title`, `description`, and `symbol` (or `icon`) are all non-empty. Each item supports:
* **`symbol`** *(required)*: Icon identifier (alias: `icon`). Plain names (e.g., `"school"`) resolve to `symbols <name>`; space- or slash-delimited values (e.g., `"solid server"`, `"fau-icons fau_engineering"`) pass directly to `{% raw %}{% icon %}{% endraw %}`.
* **`title`** *(required)*: Box headline rendered inside `<span class="fau-iconbox-data rrze-iconbox-<font_size>">`.
* **`description`** *(required)*: Supporting text rendered inside `<dd>`.
* **`button_text`** *(optional)*: Label for the optional `.standard-btn.ghost-btn` link below `description`. Both `button_text` and `button_url` (or `url`) must be set for the button to appear.
* **`button_url`** *(optional)*: Target URL for the action link, processed with `relative_url` (alias: `url`).
* **`aria_label`** *(optional)*: Accessible `aria-label` attribute added to the action link.
* **`font_size`** *(optional)*: Per-item headline size override (`large` or `small`), overriding the row-level `font_size`.

**`columns`** *(optional)*: Number of grid columns (`1`–`4`, defaults to `items.size`, clamped to a maximum of `4`).

**`font_size`** *(optional)*: Default headline size class `rrze-iconbox-<font_size>` applied to all items in the row (defaults to `'large'`). Supported CSS values: `large`, `small`.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the row in `<div class="wp-block-group is-style-dark">`.

**`class`** *(optional)*: Additional CSS class(es) appended to `.wp-block-rrze-elements-iconbox-row`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_iconbox %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Two-Column Row With Compact Titles & Accessible Button Labels (columns=2, font_size=&quot;small&quot;, aria_label)" level="h3" %}

Demonstrates `columns=2`, `font_size="small"` (`.rrze-iconbox-small`), and explicit per-item `aria_label` attributes on the action buttons.

{% include elements/iconbox.html columns=2 font_size="small" items=page.iconbox_two_small %}

{% capture code_two_small %}
```yaml
---
iconbox_two_small:
  - symbol: "memory"
    title: "Edge & Cloud Systems"
    description: "Uses font_size=\"small\" (rrze-iconbox-small) for compact sub-feature headings."
    button_text: "Explore"
    button_url: "/includes/"
    aria_label: "Explore Edge and Cloud Systems research"
  - symbol: "shield"
    title: "Byzantine Fault Tolerance"
    description: "Resilient consensus protocols verified under adversarial network conditions."
    button_text: "Details"
    button_url: "/includes/"
    aria_label: "View details on Byzantine Fault Tolerance"
---
```

```liquid
{% raw %}{% include elements/iconbox.html
   columns=2
   font_size="small"
   items=page.iconbox_two_small
%}{% endraw %}
```
{% endcapture %}
{% capture details_two_small %}{% include components/details.html summary="Show code" content=code_two_small %}{% endcapture %}
{% include elements/alert.html style="example" content=details_two_small %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Four-Column Dark Mode Row Without Buttons (columns=4, dark=true)" level="h3" %}

Demonstrates `columns=4` and `dark=true` with items that omit `button_text` and `button_url`.

{% include elements/iconbox.html columns=4 items=page.iconbox_four dark=true %}

{% capture code_four_dark %}
```yaml
---
iconbox_four:
  - symbol: "eco"
    title: "Column 1"
    description: "First box in a 4-column iconbox row without action buttons."
  - symbol: "public"
    title: "Column 2"
    description: "Second box in a 4-column iconbox row without action buttons."
  - symbol: "science"
    title: "Column 3"
    description: "Third box in a 4-column iconbox row without action buttons."
  - symbol: "groups"
    title: "Column 4"
    description: "Fourth box in a 4-column iconbox row without action buttons."
---
```

```liquid
{% raw %}{% include elements/iconbox.html
   columns=4
   items=page.iconbox_four
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_four_dark %}{% include components/details.html summary="Show code" content=code_four_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_four_dark %}


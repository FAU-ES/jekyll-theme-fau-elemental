---
layout: page
title: "Facts Grid"
permalink: /includes/facts-grid/
facts_primary:
  - symbol: "school"
    description: "Over 40,000 students enrolled across five faculties in Erlangen and Nürnberg."
    button_text: "Study at FAU"
    button_url: "/includes/"
  - symbol: "science"
    description: "Top-ranked German university in patent applications and third-party research funding."
    button_text: "Research Profile"
    button_url: "/includes/"
  - symbol: "public"
    description: "More than 500 university partnerships in over 70 countries worldwide."
    button_text: "International"
    button_url: "/includes/"
  - symbol: "groups"
    description: "Over 650 professors and 6,000 academic staff driving interdisciplinary innovation."
facts_mixed_icons:
  - symbol: "solid server"
    description: "High-performance computing clusters serving researchers across Bavaria and Germany."
    button_text: "Infrastructure"
    button_url: "/includes/"
  - symbol: "fau-icons fau_engineering"
    description: "Interdisciplinary engineering research combining materials science, AI, and medical technology."
    button_text: "Engineering"
    button_url: "/includes/"
---

{% include elements/facts-grid.html anchor="docs-facts-primary" title="Full University Profile" facts=page.facts_primary %}

{% capture code_primary %}
```yaml
---
facts_primary:
  - symbol: "school"
    description: "Over 40,000 students enrolled across five faculties in Erlangen and Nürnberg."
    button_text: "Study at FAU"
    button_url: "/includes/"
  - symbol: "science"
    description: "Top-ranked German university in patent applications and third-party research funding."
    button_text: "Research Profile"
    button_url: "/includes/"
  - symbol: "public"
    description: "More than 500 university partnerships in over 70 countries worldwide."
    button_text: "International"
    button_url: "/includes/"
  - symbol: "groups"
    description: "Over 650 professors and 6,000 academic staff driving interdisciplinary innovation."
---
```

```liquid
{% raw %}{% include elements/facts-grid.html
   anchor="docs-facts-primary"
   title="Full University Profile"
   facts=page.facts_primary
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Facts Grid** component (`_includes/elements/facts-grid.html`) renders a responsive full-bleed grid (`wp-block-rrze-elements-facts-grid` / `<section class="facts alignfull">`) of key institutional highlights pairing an inline SVG icon (`.facts__icon`), a truncated summary statement (`.facts__text`, `120` characters max with `newline_to_br`), and an optional tertiary arrow link (`wp-block-button is-style-tertiary`). It originates from the WordPress plugin **rrze-elements-blocks** (`rrze-elements/facts-grid`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/facts-grid.html`:

{% capture params_facts_grid %}
**`facts`** *(required)*: Array of fact items defined in page front matter or a `_data` file (alias: `items`). An item renders only when both `symbol` (or `icon`) and `description` (or `text`) are non-empty. Each item supports:
* **`symbol`** *(required)*: Icon identifier (alias: `icon`). Plain names (e.g., `"school"`) resolve to `symbols <name>`; space- or slash-delimited values (e.g., `"solid server"`, `"fau-icons fau_engineering"`) pass directly to `{% raw %}{% icon %}{% endraw %}`.
* **`description`** *(required)*: Fact statement rendered inside `<p class="facts__text">`, truncated to `120` characters with `…` and preserving newlines via `newline_to_br` (alias: `text`).
* **`button_text`** *(optional)*: Label for the optional `.wp-block-button.is-style-tertiary` arrow link. Both `button_text` and `button_url` (or `url`) must be non-empty for the button to appear.
* **`button_url`** *(optional)*: Target URL for the action link, processed with `relative_url` (alias: `url`).

**`title`** *(optional)*: Section meta-headline rendered above the grid (`<h{{ heading_level }} id="{{ anchor }}" class="wp-block-fau-elemental-fau-meta-headline">`).

**`heading_level`** *(optional)*: Heading tag level for `title` (`2`–`6`, default `3`).

**`hide_heading`** *(optional)*: Boolean (`true` / `false`, default `false`). Suppresses rendering the `title` heading when `true`.

**`anchor`** *(optional)*: HTML `id` on the heading referenced by `<section aria-labelledby="{{ anchor }}">` (defaults to `'facts-heading'`). Pass a distinct `anchor` when rendering multiple grids on the same page.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Adds `is-style-dark` to the outer `.wp-block-group.facts-grid-section` wrapper for dark FAU-Blue sections.
{% endcapture %}
{% include elements/alert.html style="info" content=params_facts_grid %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Two-Column Layout With Custom Heading Level & Mixed Icon Sets (heading_level=2)" level="h3" %}

Demonstrates `heading_level=2`, `anchor="docs-facts-mixed"`, and mixing Font Awesome (`"solid server"`) with FAU custom sprite icons (`"fau-icons fau_engineering"`).

{% include elements/facts-grid.html anchor="docs-facts-mixed" heading_level=2 title="Research Infrastructure & Engineering" facts=page.facts_mixed_icons %}

{% capture code_mixed %}
```yaml
---
facts_mixed_icons:
  - symbol: "solid server"
    description: "High-performance computing clusters serving researchers across Bavaria and Germany."
    button_text: "Infrastructure"
    button_url: "/includes/"
  - symbol: "fau-icons fau_engineering"
    description: "Interdisciplinary engineering research combining materials science, AI, and medical technology."
    button_text: "Engineering"
    button_url: "/includes/"
---
```

```liquid
{% raw %}{% include elements/facts-grid.html
   anchor="docs-facts-mixed"
   heading_level=2
   title="Research Infrastructure & Engineering"
   facts=page.facts_mixed_icons
%}{% endraw %}
```
{% endcapture %}
{% capture details_mixed %}{% include components/details.html summary="Show code" content=code_mixed %}{% endcapture %}
{% include elements/alert.html style="example" content=details_mixed %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Dark Mode Section With Hidden Heading (dark=true, hide_heading=true)" level="h3" %}

Demonstrates `dark=true` for dark FAU-Blue sections and `hide_heading=true` when a preceding section heading already introduces the grid.

{% include elements/facts-grid.html anchor="docs-facts-dark" title="Hidden Heading" hide_heading=true facts=page.facts_primary dark=true %}

{% capture code_dark %}
```liquid
{% raw %}{% include elements/facts-grid.html
   anchor="docs-facts-dark"
   title="Hidden Heading"
   hide_heading=true
   facts=page.facts_primary
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


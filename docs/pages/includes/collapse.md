---
layout: page
title: "Collapse"
permalink: /includes/collapse/
collapse_items:
  - title: "What is the difference between Collapse and Accordion?"
    symbol: "help"
    open: true
    content: |
      **Collapse** (`_includes/elements/collapse.html`) maps to the upstream `rrze-elements/collapsibles` + `rrze-elements/collapse` blocks, supporting both multi-item lists (`items`) and standalone single-panel usage (`title` + `content`), plus optional **Schema.org FAQPage** microdata (`faq_schema=true`).
  - title: "How do deep-link jump names work?"
    symbol: "link"
    suffix: "Jump Link"
    content: |
      Each panel sets `id`, `name`, `data-name`, and `data-href="#<id>"` so linking directly to `#<id>` opens and scrolls to that panel automatically.
  - title: "Can multiple panels be expanded simultaneously?"
    symbol: "unfold_more"
    content: |
      Yes. Set `expand_all=true` to display an **Expand all / Collapse all** toggle button above the panels.
---

{% include elements/collapse.html id="docs-collapse-primary" expand_all=true items=page.collapse_items %}

{% capture code_primary %}
```yaml
---
collapse_items:
  - title: "What is the difference between Collapse and Accordion?"
    symbol: "help"
    open: true
    content: |
      **Collapse** supports both multi-item lists and standalone
      single-panel usage, plus optional **Schema.org FAQPage** markup.
  - title: "How do deep-link jump names work?"
    symbol: "link"
    suffix: "Jump Link"
    content: |
      Each panel sets `id`, `name`, `data-name`, and `data-href="#<id>"`.
  - title: "Can multiple panels be expanded simultaneously?"
    symbol: "unfold_more"
    content: |
      Yes. Set `expand_all=true` to display an **Expand all** button.
---
```

```liquid
{% raw %}{% include elements/collapse.html
   id="docs-collapse-primary"
   expand_all=true
   items=page.collapse_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Collapse** component (`_includes/elements/collapse.html`) renders collapsible disclosure panels (`wp-block-rrze-elements-collapsibles` / `wp-block-rrze-elements-collapse`) with deep-link anchor support (`data-name` / `data-href`) and optional Schema.org `FAQPage` microdata (`faq_schema=true`). Unlike `elements/accordion.html`, it can be invoked either with an `items` array or inline with single-panel `title` and `content` parameters.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/collapse.html`:

{% capture params_collapse %}
**`items`** *(optional)*: Array of panel objects defined in page front matter or a `_data` file. Required unless `title` or `content` is passed for single-panel mode. Each item supports:

* **`title`**: Heading text inside the toggle button (defaults to `'…'`).
* **`content`**: Body text rendered via Jekyll's `markdownify` filter inside `.accordion-inner`.
* **`symbol`** / **`icon`**: Icon rendered before the title. Plain names (e.g., `"help"`) resolve to `symbols`; space- or slash-delimited values (e.g., `"solid/circle-info"`) pass directly to `{% raw %}{% icon %}{% endraw %}`.
* **`suffix`**: Short badge/label rendered inside `<span class="accordion-suffix">` after the title.
* **`color`**: Per-item faculty accent class (`phil`, `nat`, `med`, `rw`, `tf`), overriding the top-level `color` parameter.
* **`open`**: Boolean (`true` / `false`, default `false`). Expands the panel on initial page load.
* **`id`**: Custom HTML `id` and `data-name` jump anchor (defaults to `<id>-<index>`).

**`title`** & **`content`** *(optional)*: Inline single-panel fallback when `items` is omitted. Also accepts top-level `symbol`/`icon`, `suffix`, `open`, and `id`.

**`id`** *(optional)*: Base HTML `id` prefix for panels (defaults to `'collapse-1'`).

**`accordion_id`** *(optional)*: Custom HTML `id` for the `.accordion` wrapper (defaults to `<id>-group`).

**`heading_level`** *(optional)*: Numeric heading level (`2`–`6`, default `3`) used for `<h{{ heading_level }} class="accordion-heading">`.

**`faq_schema`** *(optional)*: Boolean (`true` / `false`, default `false`). Adds Schema.org `FAQPage` microdata (`itemscope`, `itemprop="mainEntity"`, `itemprop="name"`, `itemprop="acceptedAnswer"`, `itemprop="text"`).

**`expand_all`** *(optional)*: Boolean (`true` / `false`, default `false`). Renders the `.expand-all` button bar above multi-item lists.

**`expand_label`** *(optional)*: Custom label for the expand-all button (defaults to `'Expand all'`).

**`color`** *(optional)*: Default faculty accent class applied to `.accordion-group`. Supported CSS values: `phil`, `nat`, `med`, `rw`, `tf`.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the component in `<div class="wp-block-group is-style-dark">`.

**`class`** & **`accordion_class`** *(optional)*: Extra CSS classes appended to `.wp-block-rrze-elements-collapsibles` and `.accordion`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_collapse %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Standalone Single-Panel Mode (title, content, open, symbol, suffix)" level="h3" %}

Demonstrates invoking `elements/collapse.html` directly with `title` and `content` without defining a front-matter `items` array.

{% include elements/collapse.html id="docs-collapse-single" title="Standalone Single Collapse Panel" symbol="info" suffix="Inline" open=true content="This single panel is rendered directly from `include.title` and `include.content` without needing a YAML list." %}

{% capture code_single %}
```liquid
{% raw %}{% include elements/collapse.html
   id="docs-collapse-single"
   title="Standalone Single Collapse Panel"
   symbol="info"
   suffix="Inline"
   open=true
   content="Rendered directly from `include.title` and `include.content`."
%}{% endraw %}
```
{% endcapture %}
{% capture details_single %}{% include components/details.html summary="Show code" content=code_single %}{% endcapture %}
{% include elements/alert.html style="example" content=details_single %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Schema.org FAQ Microdata & Faculty Color (faq_schema=true, color=&quot;tf&quot;)" level="h3" %}

Demonstrates `faq_schema=true` (emitting `mainEntity` / `acceptedAnswer` microdata attributes) paired with `color="tf"` and `heading_level=4`.

{% include elements/collapse.html id="docs-collapse-faq" faq_schema=true color="tf" heading_level=4 items=page.collapse_items %}

{% capture code_faq %}
```yaml
---
collapse_items:
  - title: "What is the difference between Collapse and Accordion?"
    symbol: "help"
    open: true
    content: |
      **Collapse** supports both multi-item lists and single panels.
  - title: "How do deep-link jump names work?"
    symbol: "link"
    suffix: "Jump Link"
    content: |
      Each panel sets `id`, `name`, `data-name`, and `data-href`.
---
```

```liquid
{% raw %}{% include elements/collapse.html
   id="docs-collapse-faq"
   faq_schema=true
   color="tf"
   heading_level=4
   items=page.collapse_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_faq %}{% include components/details.html summary="Show code" content=code_faq %}{% endcapture %}
{% include elements/alert.html style="example" content=details_faq %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Dark Mode (dark=true)" level="h3" %}

Demonstrates `dark=true` for dark FAU-Blue sections.

{% include elements/collapse.html id="docs-collapse-dark" dark=true expand_all=true items=page.collapse_items %}

{% capture code_dark %}
```yaml
---
collapse_items:
  - title: "What is the difference between Collapse and Accordion?"
    symbol: "help"
    open: true
    content: |
      **Collapse** supports both multi-item lists and single panels.
  - title: "How do deep-link jump names work?"
    symbol: "link"
    suffix: "Jump Link"
    content: |
      Each panel sets `id`, `name`, `data-name`, and `data-href`.
---
```

```liquid
{% raw %}{% include elements/collapse.html
   id="docs-collapse-dark"
   dark=true
   expand_all=true
   items=page.collapse_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

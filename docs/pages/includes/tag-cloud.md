---
layout: page
title: "Tag Cloud"
permalink: /includes/tag-cloud/
topic_tags:
  - text: "FAU-Elemental"
    url: "/archive/"
  - text: "Jekyll 4"
    url: "/archive/"
  - text: "RRZE Elements"
    url: "/archive/"
  - text: "Accessibility"
    url: "/archive/"
  - text: "Corporate Design"
    url: "/archive/"
plain_tags:
  - "Machine Learning"
  - "Distributed Systems"
  - "Quantum Optics"
  - "Medical Engineering"
---

{% include components/tag-cloud.html items=page.topic_tags %}

{% capture code_primary %}
```yaml
---
topic_tags:
  - text: "FAU-Elemental"
    url: "/archive/"
  - text: "Jekyll 4"
    url: "/archive/"
  - text: "RRZE Elements"
    url: "/archive/"
  - text: "Accessibility"
    url: "/archive/"
  - text: "Corporate Design"
    url: "/archive/"
---
```

```liquid
{% raw %}{% include components/tag-cloud.html items=page.topic_tags %}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Tag Cloud** component (`_includes/components/tag-cloud.html`) renders a semantic `<p class="wp-block-tag-cloud">` container filled with FAU-styled `<a class="tag-cloud-link">` pill links. It accepts either structured `{ text, url }` objects or a simple list of string labels (optionally combined with `base_url` to auto-generate anchor links), and supports automatic color inversion via `dark=true` for dark FAU-Blue sections. It originates from the WordPress theme **FAU-Elemental** (`core/tag-cloud`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/tag-cloud.html`:

{% capture params_tag_cloud %}
**`items`** *(required)*: Array of tag entries defined in page front matter or a `_data` file (alias: `tags`). Each entry can be either:
* An object with **`text`** *(required; aliases: `name`, `title`)* and **`url`** *(optional; defaults to `'#'` or `<base_url>#<slug>` when `base_url` is set)*.
* A plain string label (e.g., `"Quantum Optics"`).

**`base_url`** *(optional)*: Base path (e.g., `"/archive/"`) prepended as `<base_url>#<slug>` whenever an item omits `url`.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps `<p class="wp-block-tag-cloud">` in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue sections.
{% endcapture %}
{% include elements/alert.html style="info" content=params_tag_cloud %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Plain String Array With Automatic Anchor URLs (items, base_url)" level="h3" %}

Demonstrates passing a simple YAML list of strings (`plain_tags`) together with `base_url="/archive/"` so each tag automatically links to `/archive/#<slug>`.

{% include components/tag-cloud.html
   items=page.plain_tags
   base_url="/archive/"
%}

{% capture code_plain %}
```yaml
---
plain_tags:
  - "Machine Learning"
  - "Distributed Systems"
  - "Quantum Optics"
  - "Medical Engineering"
---
```

```liquid
{% raw %}{% include components/tag-cloud.html
   items=page.plain_tags
   base_url="/archive/"
%}{% endraw %}
```
{% endcapture %}
{% capture details_plain %}{% include components/details.html summary="Show code" content=code_plain %}{% endcapture %}
{% include elements/alert.html style="example" content=details_plain %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Rendering Dynamic Jekyll Site Tags (site.tags)" level="h3" %}

Demonstrates iterating over Jekyll's built-in `site.tags` keys via `map: "first"` to render all post tags across the site automatically.

{% assign all_post_tags = site.tags | map: "first" %}
{% include components/tag-cloud.html
   items=site.tags
   base_url="/archive/"
%}

{% capture code_site_tags %}
```liquid
{% raw %}{% include components/tag-cloud.html
   items=site.tags
   base_url="/archive/"
%}{% endraw %}
```
{% endcapture %}
{% capture details_site_tags %}{% include components/details.html summary="Show code" content=code_site_tags %}{% endcapture %}
{% include elements/alert.html style="example" content=details_site_tags %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Dark Mode Tag Cloud (dark=true)" level="h3" %}

Demonstrates `dark=true` inside a dark FAU-Blue section (`wp-block-group is-style-dark`) with inverted tag borders and hover states.

{% include components/tag-cloud.html
   items=page.topic_tags
   dark=true
%}

{% capture code_dark %}
```liquid
{% raw %}{% include components/tag-cloud.html
   items=page.topic_tags
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


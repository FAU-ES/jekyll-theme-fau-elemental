---
layout: page
title: "Meta Headline"
permalink: /includes/meta-headline/
---

{% include components/meta-headline.html text="Research Focus Areas & Institutes" %}

{% capture code_primary %}
```liquid
{% raw %}{% include components/meta-headline.html
   text="Research Focus Areas & Institutes"
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Meta Headline** component (`_includes/components/meta-headline.html`) renders an uppercase section eyebrow or kicker heading (`<{{ level }} class="wp-block-fau-elemental-fau-meta-headline">`) used to introduce content bands, grids, lists, and sub-sections. By design in **FAU-Elemental**, all semantic heading levels (`h2`–`h6`) share identical visual styling so you can maintain a valid accessible heading hierarchy without altering the visual presentation. It originates from the WordPress theme **FAU-Elemental** (`fau-elemental/fau-meta-headline`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/meta-headline.html`:

{% capture params_meta_headline %}
**`text`** *(required)*: Headline text rendered inside the `<{{ level }}>` tag. Nothing is rendered when `text` is empty.

**`level`** *(optional)*: Semantic HTML heading tag name (`h2`, `h3`, `h4`, `h5`, or `h6`, defaults to `'h2'`). Visually identical across all levels by design.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the heading in `<div class="wp-block-group is-style-dark">` so the meta-headline renders in white on dark FAU-Blue sections.
{% endcapture %}
{% include elements/alert.html style="info" content=params_meta_headline %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Dark Mode Meta Headline (dark=true)" level="h3" %}

Demonstrates `dark=true` to wrap the heading in `.wp-block-group.is-style-dark` with inverted white typography.

{% include components/meta-headline.html text="Dark Section Eyebrow" level="h3" dark=true %}

{% capture code_dark %}
```liquid
{% raw %}{% include components/meta-headline.html
   text="Dark Section Eyebrow"
   level="h3"
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

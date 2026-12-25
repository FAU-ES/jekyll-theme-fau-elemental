---
layout: page
title: "Verse"
permalink: /includes/verse/
---

{% capture motto_verse -%}
FRIDERICIANA ALEXANDRINA
  Wissen in Bewegung — Knowledge in Motion
  Gegründet 1743 · Erlangen & Nürnberg
{%- endcapture %}

{% include components/verse.html text=motto_verse %}

{% capture code_primary %}
```liquid
{% raw %}{% capture motto_verse -%}
FRIDERICIANA ALEXANDRINA
  Wissen in Bewegung — Knowledge in Motion
  Gegründet 1743 · Erlangen & Nürnberg
{%- endcapture %}

{% include components/verse.html text=motto_verse %}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Verse** component (`_includes/components/verse.html`) renders an HTML `<pre class="wp-block-verse">` block that preserves explicit line breaks, leading spaces, and indentation without switching to a monospace code box. It is suited for university mottos, historical inscriptions, poetry, and formatted epigraphs, and supports automatic color inversion on dark FAU-Blue sections via `dark=true`. It originates from the WordPress theme **FAU-Elemental** (`core/verse`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/verse.html`:

{% capture params_verse %}
**`text`** *(required)*: Multi-line text rendered inside `<pre class="wp-block-verse">` with HTML escaping (`escape`) and preserved whitespace (alias: `content`; nothing renders when empty).

**`class`** *(optional)*: Additional CSS class(es) appended to `wp-block-verse`.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps `<pre class="wp-block-verse">` in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue sections.
{% endcapture %}
{% include elements/alert.html style="info" content=params_verse %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Multi-Line Inscription With Indentation (capture + text)" level="h3" %}

Demonstrates capturing multi-line text with `{% raw %}{%- capture -%}{% endraw %}` to preserve exact line breaks and two-space stanza indentation.

{% capture inscription_verse -%}
Schlossplatz 4, 91054 Erlangen
  Markgrafenschloss · Aula & Senatssaal
    Friedrich-Alexander-Universität
{%- endcapture %}

{% include components/verse.html text=inscription_verse %}

{% capture code_indent %}
```liquid
{% raw %}{% capture inscription_verse -%}
Schlossplatz 4, 91054 Erlangen
  Markgrafenschloss · Aula & Senatssaal
    Friedrich-Alexander-Universität
{%- endcapture %}

{% include components/verse.html text=inscription_verse %}{% endraw %}
```
{% endcapture %}
{% capture details_indent %}{% include components/details.html summary="Show code" content=code_indent %}{% endcapture %}
{% include elements/alert.html style="example" content=details_indent %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Dark Mode Verse Block (dark=true)" level="h3" %}

Demonstrates `dark=true` inside a dark FAU-Blue section (`wp-block-group is-style-dark`) with inverted typography.

{% include components/verse.html
   text=motto_verse
   dark=true
%}

{% capture code_dark %}
```liquid
{% raw %}{% include components/verse.html
   text=motto_verse
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


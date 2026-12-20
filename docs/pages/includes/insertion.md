---
layout: page
title: "Insertion (Pull-Out Aside)"
permalink: /includes/insertion/
---

{% include elements/insertion.html alignment="right" title="Key Fact" content="Founded in **1743**, FAU is one of Germany's largest research universities with over **40,000 students**." %}

The **Insertion** component (`_includes/elements/insertion.html`) floats an `<aside>` callout box to the right or left edge of surrounding body text so short side notes, definitions, or key figures sit alongside long-form articles without interrupting reading flow. On narrow viewports, the floated box stacks cleanly above or within the text column.

<div style="clear: both;"></div>

{% capture code_primary %}
```liquid
{% raw %}{% include elements/insertion.html
   alignment="right"
   title="Key Fact"
   content="Founded in **1743**, FAU has over **40,000 students**."
%}

Surrounding body paragraphs flow naturally around the floated `<aside>`.{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Insertion** component (`_includes/elements/insertion.html`) outputs a semantic `<aside class="wp-block-rrze-elements-insertion pull-<alignment>">` containing an optional `<h3>` heading and Markdown body text. It originates from the WordPress plugin **rrze-elements-blocks** (`rrze-elements/insertion`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/insertion.html`:

{% capture params_insertion %}
**`title`** *(optional)*: Heading rendered inside `<h3>` at the top of the `<aside>`. At least one of `title` or `content` must be provided.

**`content`** *(optional)*: Markdown body text rendered via Jekyll's `markdownify` filter (alias: `text`).

**`alignment`** *(optional)*: Float direction class suffix `pull-<alignment>` (defaults to `'right'`). Supported CSS values: `right`, `left`.

**`class`** *(optional)*: Additional CSS class(es) appended to `.wp-block-rrze-elements-insertion`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_insertion %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Left-Aligned Insertion (alignment=&quot;left&quot;)" level="h3" %}

Demonstrates `alignment="left"` (`.pull-left`), floating the callout box to the left side of the accompanying paragraph.

{% include elements/insertion.html alignment="left" title="Quick Definition" content="**ECTS** (European Credit Transfer System) measures student workload; one academic year corresponds to **60 ECTS credits**." %}

Each module in the degree program is assigned a fixed number of ECTS credits reflecting lectures, tutorials, self-study, and examination preparation. Including a left-aligned insertion lets editors highlight terminology right next to the paragraph where it is introduced.

<div style="clear: both;"></div>

{% capture code_left %}
```liquid
{% raw %}{% include elements/insertion.html
   alignment="left"
   title="Quick Definition"
   content="**ECTS** measures student workload; one year equals **60 ECTS**."
%}

Each module in the degree program is assigned a fixed number of credits...{% endraw %}
```
{% endcapture %}
{% capture details_left %}{% include components/details.html summary="Show code" content=code_left %}{% endcapture %}
{% include elements/alert.html style="example" content=details_left %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Insertion Without Heading (title omitted)" level="h3" %}

Demonstrates omitting `title` so the `<aside>` renders only Markdown body content.

{% include elements/insertion.html alignment="right" content="*Note:* Office hours take place online via Zoom during the lecture-free period." %}

Students seeking academic advising during August and September can book a 15-minute video slot through StudOn without traveling to Erlangen.

<div style="clear: both;"></div>

{% capture code_notitle %}
```liquid
{% raw %}{% include elements/insertion.html
   alignment="right"
   content="*Note:* Office hours take place online via Zoom."
%}

Students seeking academic advising can book a video slot through StudOn...{% endraw %}
```
{% endcapture %}
{% capture details_notitle %}{% include components/details.html summary="Show code" content=code_notitle %}{% endcapture %}
{% include elements/alert.html style="example" content=details_notitle %}


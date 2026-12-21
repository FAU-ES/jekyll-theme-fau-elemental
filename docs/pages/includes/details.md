---
layout: page
title: "Details"
permalink: /includes/details/
faq_items:
  - summary: "How do I apply for a master's degree program at FAU?"
    open: true
    content: |
      Applications are submitted online via the **campo** portal before
      the respective semester deadline:
      * Winter semester: July 15 (check program-specific exceptions)
      * Summer semester: January 15
  - title: "Where can international students find housing support?"
    text: "The Accommodation Service at FAU assists exchange and degree-seeking international students with dormitories and private rooms."
  - summary: "Which language certificates are accepted?"
    content: "Depending on the degree program, FAU accepts **DSH-2**, **TestDaF (TDN 4)**, **TOEFL iBT**, or **IELTS Academic**."
---

{% include components/details.html
   summary="Application Deadlines & Required Documents"
   content="Submit your certified transcripts, curriculum vitae, and proof of language proficiency via the **campo** application portal before the semester deadline."
%}

{% capture code_primary %}
```liquid
{% raw %}{% capture req_docs %}
Submit your certified transcripts, curriculum vitae, and proof of
language proficiency via the **campo** application portal before
the semester deadline.
{% endcapture %}

{% include components/details.html
   summary="Application Deadlines & Required Documents"
   content=req_docs
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Details** component (`_includes/components/details.html`) renders native semantic HTML `<details class="wp-block-details">` disclosure widgets with FAU-styled `<summary>` toggle bars and animated chevron indicators. It works in two modes: **single-item mode** (passing `summary` and `content` or `text` directly) and **multi-item group mode** (passing a front-matter array via `items`, which stacks multiple `<details>` panels seamlessly with shared top and bottom borders). Rich Markdown passed via `content` is compiled with `markdownify`, while `text` renders escaped plain text inside `<p>`, and `dark=true` wraps the disclosure group in a dark FAU-Blue band. It originates from the WordPress theme **FAU-Elemental** (`core/details`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/details.html`:

{% capture params_details %}
**Single-Item Mode:**
* **`summary`** *(required when `items` is omitted)*: Clickable heading text inside `<summary>`.
* **`content`** *(optional)*: Rich Markdown or HTML body rendered inside the expanded panel via `markdownify`.
* **`text`** *(optional)*: Plain-text fallback rendered inside `<p>...</p>` with HTML escaping when `content` is not provided.
* **`open`** *(optional)*: Boolean (`true` / `false`, default `false`). Adds the `open` attribute so the panel starts expanded on page load.

**Multi-Item Group Mode:**
* **`items`** *(optional)*: Array of disclosure objects defined in page front matter or a `_data` file. When provided, `items` takes precedence over single-item parameters and renders a contiguous stack of `<details class="wp-block-details">` blocks. Each item supports:
  * **`summary`** *(required)*: Toggle heading text (alias: `title`).
  * **`content`** *(optional)*: Rich Markdown/HTML body rendered via `markdownify`.
  * **`text`** *(optional)*: Escaped plain-text paragraph fallback when `content` is omitted.
  * **`open`** *(optional)*: Boolean (`true` / `false`) to expand that specific item initially.

**Shared Display Options:**
* **`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the single `<details>` or entire `items` stack in `<div class="wp-block-group is-style-dark">` with white borders, headings, and inverted chevron buttons.
{% endcapture %}
{% include elements/alert.html style="info" content=params_details %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Initially Expanded Disclosure With Captured Rich Markdown (open=true, content)" level="h3" %}

Demonstrates `open=true` paired with `{% raw %}{% capture %}{% endraw %}` to embed multi-paragraph Markdown lists, bold text, and links inside `content`.

{% capture details_rich_body %}
Before enrolling at Friedrich-Alexander-Universität Erlangen-Nürnberg, please prepare:

* **Admission letter** downloaded from the campo portal
* **Health insurance confirmation** (electronic notification from a German statutory insurer)
* **Passport or national ID** for identity verification
{% endcapture %}

{% include components/details.html
   summary="Enrollment Checklist for Incoming Students"
   content=details_rich_body
   open=true
%}

{% capture code_open_rich %}
```liquid
{% raw %}{% capture details_rich_body %}
Before enrolling at Friedrich-Alexander-Universität
Erlangen-Nürnberg, please prepare:

* **Admission letter** downloaded from the campo portal
* **Health insurance confirmation** (electronic notification
  from a German statutory insurer)
* **Passport or national ID** for identity verification
{% endcapture %}

{% include components/details.html
   summary="Enrollment Checklist for Incoming Students"
   content=details_rich_body
   open=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_open_rich %}{% include components/details.html summary="Show code" content=code_open_rich %}{% endcapture %}
{% include elements/alert.html style="example" content=details_open_rich %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Plain-Text Escaped Mode (text)" level="h3" %}

Demonstrates `text` instead of `content` when rendering user-supplied or plain strings that should be HTML-escaped inside `<p>` without Markdown parsing.

{% include components/details.html
   summary="Plain-Text Notice"
   text="Special characters like <, >, and & are automatically HTML-escaped when passed via the text parameter."
%}

{% capture code_plain_text %}
```liquid
{% raw %}{% capture notice_text -%}
Special characters like <, >, and & are automatically HTML-escaped
when passed via the text parameter.
{%- endcapture %}

{% include components/details.html
   summary="Plain-Text Notice"
   text=notice_text
%}{% endraw %}
```
{% endcapture %}
{% capture details_plain_text %}{% include components/details.html summary="Show code" content=code_plain_text %}{% endcapture %}
{% include elements/alert.html style="example" content=details_plain_text %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Multi-Item Stacked Group From Front Matter (items)" level="h3" %}

Demonstrates passing `items=page.faq_items` to render multiple consecutive `<details>` elements with shared top/bottom borders, `title` alias support, and selective `open: true` on the first item.

{% include components/details.html items=page.faq_items %}

{% capture code_group %}
```yaml
---
faq_items:
  - summary: "How do I apply for a master's degree program at FAU?"
    open: true
    content: |
      Applications are submitted online via the **campo** portal
      before the respective semester deadline:
      * Winter semester: July 15 (check program-specific exceptions)
      * Summer semester: January 15
  - title: "Where can international students find housing support?"
    text: >
      The Accommodation Service at FAU assists exchange and
      degree-seeking international students with dormitories and
      private rooms.
  - summary: "Which language certificates are accepted?"
    content: >
      Depending on the degree program, FAU accepts **DSH-2**,
      **TestDaF (TDN 4)**, **TOEFL iBT**, or **IELTS Academic**.
---
```

```liquid
{% raw %}{% include components/details.html
   items=page.faq_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_group %}{% include components/details.html summary="Show code" content=code_group %}{% endcapture %}
{% include elements/alert.html style="example" content=details_group %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="4. Dark Mode Disclosure Group (items, dark=true)" level="h3" %}

Demonstrates `dark=true` on a multi-item disclosure stack inside a dark FAU-Blue band (`wp-block-group is-style-dark`).

{% include components/details.html items=page.faq_items dark=true %}

{% capture code_dark %}
```liquid
{% raw %}{% include components/details.html
   items=page.faq_items
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

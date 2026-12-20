---
layout: page
title: "Call to Action (CTA)"
permalink: /includes/cta/
---

{% include elements/cta.html title="Apply for a Master's Program at FAU" subtitle="Explore over 130 English- and German-taught degree programs across five faculties." button_text="View Degree Programs" button_url="/includes/" image="/images/examples/schloss-blau.webp" alt="FAU Schloss Erlangen" %}

{% capture code_primary %}
```liquid
{% raw %}{% include elements/cta.html
   title="Apply for a Master's Program at FAU"
   subtitle="Explore over 130 degree programs across five faculties."
   button_text="View Degree Programs"
   button_url="/includes/"
   image="/images/examples/schloss-blau.webp"
   alt="FAU Schloss Erlangen"
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Call to Action (CTA)** component (`_includes/elements/cta.html`) renders a prominent promotional banner (`wp-block-rrze-elements-cta` / `.rrze-elements-cta`) combining a headline, subtitle, optional side image, and either an action link button or an embedded search form (`is_search=true`).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: When `image` is provided (`.rrze-elements-cta.has-image`), the `.cta-image` container sits alongside `.cta-content` on desktop viewports and spans full width on narrow mobile viewports. When `image` is omitted, `.rrze-elements-cta.no-image` expands the text and button area across the full banner width.
* **Aspect ratio & cropping**: `.cta-image img` fills its container cleanly; use landscape images (`16:9` or `3:2`) to avoid excessive vertical height.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/cta.html`:

{% capture params_cta %}
**`title`** *(optional)*: Primary headline rendered inside `<span class="cta-title">`.

**`subtitle`** *(optional)*: Supporting description rendered inside `<span class="cta-subtitle">`.

**`button_text`** *(optional)*: Label for the CTA link button (alias: `buttonText`).

**`button_url`** *(optional)*: Target URL for the CTA button, processed with `relative_url` (alias: `buttonUrl`).

**`image`** *(optional)*: Path or URL to an image rendered inside `.cta-image` (processed with `relative_url`, alias: `url`). Adds `.has-image` when set or `.no-image` when omitted.

**`alt`** *(optional)*: Accessible `alt` text for `image` (`alt=""` by default).

**`icon`** *(optional)*: Icon rendered inside the CTA button or search submit button (defaults to `'solid arrow-right'`). Accepts Font Awesome strings (e.g., `'solid download'`, `'solid calendar-days'`) or Material Symbols (e.g., `'symbols arrow_outward'`). Pass `icon=""` to omit the icon.

**`new_tab`** *(optional)*: Boolean (`true` / `false`, default `false`). Opens `button_url` in a new tab with `target="_blank" rel="noopener noreferrer"` (also triggered by `target="_blank"`).

**`aria_label`** *(optional)*: Custom `aria-label` on the CTA anchor link (alias: `ariaLabel`).

**`show_button`** *(optional)*: Boolean (`true` / `false`, default `true`). Set `false` to render a text/image banner without a button.

**`is_search`** *(optional)*: Boolean (`true` / `false`, default `false`). Replaces the CTA button with an inline `<form role="search">` widget (alias: `isSearch`). Supports:
* **`search_action`**: Form `action` URL (defaults to `button_url` or `'/'`).
* **`search_parameter`**: Query input `name` (defaults to `'q'`).
* **`placeholder`**: Input placeholder text (defaults to `'Search for...'`).
* **`additional_link`** & **`additional_link_text`**: Optional secondary link button below the search bar.
* **`id`**: HTML `id` for the search `<input>` (defaults to `'cta-search-input'`).

**`background`** *(optional)*: Legacy color/style class appended to `.rrze-elements-cta` (e.g., `color-fau`, `color-phil`, `color-med`, `color-nat`, `color-rw`, `color-tf`, `style-small`).

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the component in `<div class="wp-block-group is-style-dark">`.

**`class`** *(optional)*: Additional CSS class(es) appended to `.wp-block-rrze-elements-cta` (e.g., `"is-style-light"`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_cta %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Text-Only CTA Without Image (no-image, new_tab=true)" level="h3" %}

Demonstrates omitting `image` (`.no-image` layout) and setting `new_tab=true` with a custom `aria_label`.

{% include elements/cta.html title="Register on StudOn" subtitle="Access lecture materials, exercise groups, and course announcements." button_text="Open StudOn" button_url="https://fau.de" new_tab=true aria_label="Open StudOn learning platform in a new tab" %}

{% capture code_noimg %}
```liquid
{% raw %}{% include elements/cta.html
   title="Register on StudOn"
   subtitle="Access lecture materials and course announcements."
   button_text="Open StudOn"
   button_url="https://fau.de"
   new_tab=true
   aria_label="Open StudOn learning platform in a new tab"
%}{% endraw %}
```
{% endcapture %}
{% capture details_noimg %}{% include components/details.html summary="Show code" content=code_noimg %}{% endcapture %}
{% include elements/alert.html style="example" content=details_noimg %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Custom CTA Button Icons (icon)" level="h3" %}

Demonstrates overriding the default `solid arrow-right` button icon with a Font Awesome download icon (`icon="solid download"`) and a Material Symbol (`icon="symbols event_available"`).

{% include elements/cta.html title="Download Module Handbook (PDF)" subtitle="Complete module descriptions, credit distribution, and examination regulations for Winter 2026/27." button_text="Download PDF" button_url="/includes/" icon="solid download" %}

{% capture code_icons %}
```liquid
{% raw %}{% include elements/cta.html
   title="Download Module Handbook (PDF)"
   subtitle="Complete module descriptions and examination regulations."
   button_text="Download PDF"
   button_url="/includes/"
   icon="solid download"
%}{% endraw %}
```
{% endcapture %}
{% capture details_icons %}{% include components/details.html summary="Show code" content=code_icons %}{% endcapture %}
{% include elements/alert.html style="example" content=details_icons %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Embedded Search CTA (is_search=true)" level="h3" %}

Demonstrates `is_search=true`, which renders an accessible `<form role="search">` input and an optional `additional_link`.

{% include elements/cta.html id="docs-cta-search" title="Search the Documentation" subtitle="Find includes, configuration keys, and layout examples." is_search=true search_action="/search/" search_parameter="q" placeholder="Search components..." icon="solid magnifying-glass" additional_link="/archive/" additional_link_text="Browse All Pages" %}

{% capture code_search %}
```liquid
{% raw %}{% include elements/cta.html
   id="docs-cta-search"
   title="Search the Documentation"
   subtitle="Find includes, configuration keys, and layout examples."
   is_search=true
   search_action="/search/"
   search_parameter="q"
   placeholder="Search components..."
   icon="solid magnifying-glass"
   additional_link="/archive/"
   additional_link_text="Browse All Pages"
%}{% endraw %}
```
{% endcapture %}
{% capture details_search %}{% include components/details.html summary="Show code" content=code_search %}{% endcapture %}
{% include elements/alert.html style="example" content=details_search %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="4. Light Style Inside Dark Section (class=&quot;is-style-light&quot;, dark=true)" level="h3" %}

Demonstrates `class="is-style-light"` inside a `dark=true` wrapper so the CTA card contrasts cleanly against dark FAU-Blue sections.

{% include elements/cta.html dark=true class="is-style-light" title="Join Our Research Group" subtitle="Open PhD and student assistant positions in Erlangen." button_text="Current Openings" button_url="/includes/" icon="symbols arrow_outward" %}

{% capture code_dark %}
```liquid
{% raw %}{% include elements/cta.html
   dark=true
   class="is-style-light"
   title="Join Our Research Group"
   subtitle="Open PhD and student assistant positions in Erlangen."
   button_text="Current Openings"
   button_url="/includes/"
   icon="symbols arrow_outward"
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

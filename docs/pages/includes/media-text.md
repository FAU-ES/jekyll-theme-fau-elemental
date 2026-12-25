---
layout: page
title: "Media & Text"
permalink: /includes/media-text/
---

{% include components/media-text.html
   image="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus"
   title="Media on the Left (Default)"
   text="Pairs a feature image on the left with structured prose and call-to-action buttons on the right."
   button_text="Inspect Includes"
   button_url="/includes/"
   button_style="ternary"
%}

{% capture code_primary %}
```liquid
{% raw %}{% include components/media-text.html
   image="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus"
   title="Media on the Left (Default)"
   text="Pairs a feature image on the left with structured prose and
         call-to-action buttons on the right."
   button_text="Inspect Includes"
   button_url="/includes/"
   button_style="ternary"
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Media & Text** component (`_includes/components/media-text.html`) renders an asymmetric two-column `<div class="wp-block-media-text">` split pairing a `<figure class="wp-block-media-text__media">` image with a `<div class="wp-block-media-text__content">` prose and action column. It supports placing the image on either the left (`media_position="left"`, default) or right (`media_position="right"`), rich Markdown via `content` or plain paragraphs via `text`, an optional integrated button (`button_text`, `button_url`, `button_style`), responsive mobile stacking (`stacked_on_mobile`, default `true`), and dark FAU-Blue sections (`dark=true`). It originates from the WordPress theme **FAU-Elemental** (`core/media-text`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/media-text.html`:

{% capture params_media_text %}
**Media Options:**
* **`image`** *(required)*: Local path or external URL of the feature image (alias: `src`; relative paths are processed with `relative_url`).
* **`alt`** *(optional)*: Accessible alternative text for the image (defaults to `title` or empty string).
* **`media_position`** *(optional)*: Placement of the media column (`"left"` default, or `"right"` which adds `.has-media-on-the-right`).
* **`stacked_on_mobile`** *(optional)*: Boolean (`true` / `false`, default `true`). Adds `.is-stacked-on-mobile` so the image stacks above the text column on narrow viewports.

**Content & Action Options:**
* **`title`** *(optional)*: Section heading inside `.wp-block-media-text__content`.
* **`level`** *(optional)*: Heading tag level when `title` is set (`h2`, `h3`, `h4`; defaults to `'h3'`).
* **`content`** *(optional)*: Rich Markdown or HTML body compiled with `markdownify` (supports lists, bold text, links, and nested includes).
* **`text`** *(optional)*: Plain paragraph fallback rendered inside `<p>...</p>` when `content` is omitted.
* **`button_text`** *(optional)*: Label for an optional action button rendered via `_includes/components/buttons.html`.
* **`button_url`** *(optional)*: Destination URL for the optional button (defaults to `'#'`).
* **`button_style`** *(optional)*: Button style (`primary`, `secondary`, or `ternary` / `tertiary`; defaults to `'primary'`).
* **`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the block in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue sections.
{% endcapture %}
{% include elements/alert.html style="info" content=params_media_text %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Media on the Right (media_position=&quot;right&quot;)" level="h3" %}

Demonstrates `media_position="right"` (`.has-media-on-the-right`), flipping the image to the right side on desktop while keeping image-first stacking on mobile.

{% include components/media-text.html
   image="/assets/images/hero-portal.webp"
   alt="Students at FAU"
   media_position="right"
   title="Media on the Right"
   text="Flips the image to the right side on desktop while still stacking image-first on mobile screens."
%}

{% capture code_right %}
```liquid
{% raw %}{% include components/media-text.html
   image="/assets/images/hero-portal.webp"
   alt="Students at FAU"
   media_position="right"
   title="Media on the Right"
   text="Flips the image to the right side on desktop while still
         stacking image-first on mobile screens."
%}{% endraw %}
```
{% endcapture %}
{% capture details_right %}{% include components/details.html summary="Show code" content=code_right %}{% endcapture %}
{% include elements/alert.html style="example" content=details_right %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Captured Rich Markdown Content With List & Primary Button (content)" level="h3" %}

Demonstrates passing multi-line Markdown with bullet lists via `content` alongside a primary call-to-action button.

{% capture campus_rich_content %}
Home to the Faculty of Engineering and major natural science institutes in southern Erlangen:

* Modern cleanroom and robotics laboratories
* Direct S-Bahn and bus connections to Erlangen city center
{% endcapture %}

{% include components/media-text.html
   image="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus Erlangen"
   title="Südgelände Campus Erlangen"
   content=campus_rich_content
   button_text="Explore Campus Map"
   button_url="/style/layout-tools/"
   button_style="primary"
%}

{% capture code_rich %}
```liquid
{% raw %}{% capture campus_rich_content %}
Home to the Faculty of Engineering and major natural science
institutes in southern Erlangen:

* Modern cleanroom and robotics laboratories
* Direct S-Bahn and bus connections to Erlangen city center
{% endcapture %}

{% include components/media-text.html
   image="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus Erlangen"
   title="Südgelände Campus Erlangen"
   content=campus_rich_content
   button_text="Explore Campus Map"
   button_url="/style/layout-tools/"
   button_style="primary"
%}{% endraw %}
```
{% endcapture %}
{% capture details_rich %}{% include components/details.html summary="Show code" content=code_rich %}{% endcapture %}
{% include elements/alert.html style="example" content=details_rich %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Dark Mode Media & Text (dark=true)" level="h3" %}

Demonstrates `dark=true` inside a dark FAU-Blue band (`wp-block-group is-style-dark`) with inverted typography and tertiary action button.

{% include components/media-text.html
   image="/assets/images/hero-portal.webp"
   alt="International Students at FAU"
   title="Studying at FAU"
   text="More than 270 degree programs across five faculties in Erlangen and Nürnberg."
   button_text="Degree Programs"
   button_url="/includes/"
   button_style="ternary"
   dark=true
%}

{% capture code_dark %}
```liquid
{% raw %}{% include components/media-text.html
   image="/assets/images/hero-portal.webp"
   alt="International Students at FAU"
   title="Studying at FAU"
   text="More than 270 degree programs across five faculties in
         Erlangen and Nürnberg."
   button_text="Degree Programs"
   button_url="/includes/"
   button_style="ternary"
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

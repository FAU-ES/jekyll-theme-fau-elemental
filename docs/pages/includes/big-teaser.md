---
layout: page
title: "Big Teaser"
permalink: /includes/big-teaser/
---

{% include components/big-teaser.html headline="Research & Teaching at FAU" teaser_text="Highlights a flagship initiative, research center, or degree program with an overlapping headline card, truncated excerpt, and action button." link_text="Explore Includes" link_url="/includes/" image="/assets/images/hero-faculty-tf.webp" image_alt="FAU Faculty of Engineering campus" %}

{% capture code_primary %}
```liquid
{% raw %}{% include components/big-teaser.html
   headline="Research & Teaching at FAU"
   teaser_text="Highlights a flagship initiative, research center, or degree program."
   link_text="Explore Includes"
   link_url="/includes/"
   image="/assets/images/hero-faculty-tf.webp"
   image_alt="FAU Faculty of Engineering campus"
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Big Teaser** component (`_includes/components/big-teaser.html`) renders an editorial hero/feature banner (`wp-block-fau-elemental-fau-big-teaser fau-big-teaser`) pairing a wide photograph with an overlapping content card, truncated headline (`100` characters max) and teaser text (`200` characters max), and an optional tertiary action button (`40` characters max).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: The `.fau-big-teaser__image` container occupies the full teaser width (`--wide-max-width` / `1320px`) with the `.fau-big-teaser__content` box overlapping the lower-left edge on desktop viewports and stacking cleanly on mobile.
* **Aspect ratio & cropping**: Images are cropped with `object-fit: cover`; use high-resolution landscape photos (`16:9` or `21:9`, at least `1320px` wide) so focal subjects remain centered above the overlapping card.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/big-teaser.html`:

{% capture params_big_teaser %}
**`headline`** *(optional)*: Primary headline rendered inside `<{{ heading_level }} class="fau-big-teaser__headline">`, truncated to `100` characters.

**`teaser_text`** *(optional)*: Supporting body paragraph rendered inside `<p class="fau-big-teaser__teaser-text">`, truncated to `200` characters (alias: `description`).

**`link_text`** *(optional)*: Button label truncated to `40` characters (alias: `button_text`). Both `link_text` and `link_url` must be non-empty for the button to render.

**`link_url`** *(optional)*: Target URL for the action button, processed with `relative_url` (alias: `url`).

**`image`** *(optional)*: Path or URL to the teaser photograph, processed with `relative_url` (defaults to `site.fau_theme.fallback_image` or `'/assets/images/logo.svg'`).

**`image_alt`** *(optional)*: Accessible `alt` text for the image (defaults to `headline`).

**`heading_level`** *(optional)*: Heading tag for `headline` (`h2`–`h6`, default `'h3'`).

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the section in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue sections.
{% endcapture %}
{% include elements/alert.html style="info" content=params_big_teaser %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Heading Level & Without Action Button (heading_level=&quot;h2&quot;, link omitted)" level="h3" %}

Demonstrates promoting the headline to `heading_level="h2"` and omitting `link_text` / `link_url` to render an editorial feature card without a CTA button.

{% include components/big-teaser.html heading_level="h2" headline="Editorial Feature Without Button" teaser_text="When link_text or link_url is omitted, the tertiary button wrapper is suppressed cleanly." image="/assets/images/hero-fau.webp" image_alt="FAU Erlangen-Nürnberg main building" %}

{% capture code_nobutton %}
```liquid
{% raw %}{% include components/big-teaser.html
   heading_level="h2"
   headline="Editorial Feature Without Button"
   teaser_text="When link_text or link_url is omitted, the button is suppressed."
   image="/assets/images/hero-fau.webp"
   image_alt="FAU Erlangen-Nürnberg main building"
%}{% endraw %}
```
{% endcapture %}
{% capture details_nobutton %}{% include components/details.html summary="Show code" content=code_nobutton %}{% endcapture %}
{% include elements/alert.html style="example" content=details_nobutton %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Dark Mode Variant (dark=true)" level="h3" %}

Demonstrates `dark=true`, wrapping the teaser in `<div class="wp-block-group is-style-dark">` with inverted typography.

{% include components/big-teaser.html headline="Dark Big Teaser (dark=true)" teaser_text="Setting dark=true wraps the teaser in a dark-blue FAU section with inverted surface colors." link_text="Explore Configuration" link_url="/configuration/" image="/assets/images/hero-portal.webp" dark=true %}

{% capture code_dark %}
```liquid
{% raw %}{% include components/big-teaser.html
   headline="Dark Big Teaser (dark=true)"
   teaser_text="Setting dark=true wraps the teaser in a dark-blue FAU section."
   link_text="Explore Configuration"
   link_url="/configuration/"
   image="/assets/images/hero-portal.webp"
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


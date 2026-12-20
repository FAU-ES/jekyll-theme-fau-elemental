---
layout: page
title: "Info Card"
permalink: /includes/info-card/
---

{% include elements/info-card.html id="docs-info-card-primary" subtitle="Research Infrastructure" title="High-Performance Edge & Cloud Testbed" image="/assets/images/hero-faculty-tf.webp" alt="FAU Südgelände Campus" overlay=true url="/includes/" %}

{% capture code_primary %}
```liquid
{% raw %}{% include elements/info-card.html
   id="docs-info-card-primary"
   subtitle="Research Infrastructure"
   title="High-Performance Edge & Cloud Testbed"
   image="/assets/images/hero-faculty-tf.webp"
   alt="FAU Südgelände Campus"
   overlay=true
   url="/includes/"
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Info Card** component (`_includes/elements/info-card.html`) renders an interactive feature card (`wp-block-rrze-elements-info-card` / `.rrze-elements-blocks__info-card`) with a background photograph or solid brand surface, subtitle, headline, optional gradient overlay (`overlay=true`), and either a direct navigation link (`url`, displaying an arrow button) or an expandable `<dialog>` modal (`modal_content`, displaying a `+` button). It supports `marketing` and `scientific` visual styles, responsive breakpoint images (`mobile_image`, `tablet_image`, `image`), alignment controls, and carousel/list-item mode (`list_item=true`). It originates from the WordPress plugin **rrze-elements-blocks** (`rrze-elements/info-card`).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: Standalone cards span the content width at `--card-height` (`380px` default), while carousel/list items (`list_item=true`) use `--rrze-card-size` (`360px` default).
* **Aspect ratio & cropping**: Background images render inside a `<picture>` element with `object-fit: cover` (`object_fit="cover"` default, or `contain`) centered at `50% 50%`. Supply landscape photographs (`16:9` or `3:2`) via `image`, with optional portrait/square crops for `tablet_image` (`<= 1024px`) and `mobile_image` (`<= 734px`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/info-card.html`:

{% capture params_info_card %}
**`title`** *(optional)*: Primary card headline rendered inside `<p class="rrze-elements-blocks__carousel_feature_card_text">`.

**`subtitle`** *(optional)*: Overline/kicker label rendered inside `<h3 class="rrze-elements-blocks__carousel_feature_card_subtitle">`.

**`image`** *(optional)*: Desktop background image path or URL, processed with `relative_url` (alias: `desktop_image`).

**`tablet_image`** *(optional)*: Responsive `<source>` image for viewports `<= 1024px`, processed with `relative_url`.

**`mobile_image`** *(optional)*: Responsive `<source>` image for viewports `<= 734px`, processed with `relative_url`.

**`alt`** *(optional)*: Accessible `alt` text for the card background image (`alt=""` by default).

**`url`** *(optional)*: Direct link URL, processed with `relative_url`. When non-empty, renders the right-arrow link control (`a.rrze-elements-blocks__carousel_feature_card_link`) and suppresses `modal_content`.

**`modal_content`** *(optional)*: Markdown or HTML content rendered via `markdownify` inside an accessible `<dialog>` fullscreen modal (alias: `content`). Active when `url` is empty; displays a `+` button that opens `#<id>`.

**`id`** *(optional)*: Unique HTML `id` for the `<dialog>` modal and its `aria-controls` / `data-modal-id` trigger (defaults to `'rrze-elements-modal-1'`). Always pass a unique `id` when placing multiple modal cards on the same page.

**`style`** *(optional)*: Card appearance class `is-style-<style>` (defaults to `'marketing'`). Supported CSS values: `marketing`, `scientific`.

**`scientific_text`** *(optional)*: Caption or figure description rendered below the card inside `.rrze-elements-blocks__carousel_feature_card_scientific-text` via `markdownify`.

**`overlay`** *(optional)*: Boolean (`true` / `false`, default `false`). Enables `data-background-overlay="true"` to tint the background image for higher text contrast.

**`overlay_gradient`** *(optional)*: Custom CSS gradient for `--rrze-card-overlay-gradient` when `overlay=true` (defaults to `'linear-gradient(160deg, rgba(0, 0, 0, 0.45) 0%, rgba(0, 0, 0, 0.05) 70%)'`).

**`background_color`** *(optional)*: Solid card background color `--background-color` (defaults to `'#04316a'`), visible when no `image` is provided or when `object_fit="contain"`.

**`text_color`** *(optional)*: Card text color `--desktop-text-color` / `--tablet-text-color` / `--mobile-text-color` (defaults to `'#fff'`).

**`text_shadow`** *(optional)*: Boolean (`true` / `false`, default `true`). Applies `--card-text-shadow: 1px 1px 2px #222` when a background image is present.

**`height`** *(optional)*: Card height in pixels (`--card-height`, default `380`).

**`content_width`** *(optional)*: Card width token in pixels (`--rrze-card-size`, default `360`).

**`object_fit`** *(optional)*: CSS `object-fit` mode for the background image (`--image-object-fit`, default `'cover'`). Supported values: `cover`, `contain`.

**`justify`** *(optional)*: Flexbox vertical distribution `--marketing-content-justify` (defaults to `'center'`; e.g., `'flex-start'`, `'center'`, `'flex-end'`, `'space-between'`).

**`align`** *(optional)*: Flexbox horizontal alignment `--marketing-content-align` (defaults to `'flex-start'`; e.g., `'flex-start'`, `'center'`, `'flex-end'`).

**`text_align`** *(optional)*: CSS `text-align` value `--marketing-content-text-align` (defaults to `'left'`; e.g., `'left'`, `'center'`, `'right'`).

**`list_item`** *(optional)*: Boolean (`true` / `false`, default `false`). Renders `<li role="listitem">` with `.rrze-elements-blocks__carousel-content-list-item` instead of a standalone `<div>`.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the card in `<div class="wp-block-group is-style-dark">`.

**`class`** *(optional)*: Additional CSS class(es) appended to `.wp-block-rrze-elements-info-card`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_info_card %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Scientific Modal Card With Figure Caption (style=&quot;scientific&quot;, modal_content, scientific_text)" level="h3" %}

Demonstrates `style="scientific"`, `scientific_text`, and `modal_content` (rendered inside `<dialog id="docs-info-card-modal">`), which displays a `+` button to open the fullscreen detail dialog.

{% capture info_card_modal %}
### Cluster Hardware & Capabilities

Our testbed combines deterministic Time-Sensitive Networking (TSN) switches with heterogeneous ARM and x86 edge nodes for reproducible distributed systems experiments.
{% endcapture %}

{% include elements/info-card.html id="docs-info-card-modal" style="scientific" subtitle="Interactive Modal Card" title="Click '+' to Open Fullscreen Details" image="/assets/images/hero-portal.webp" alt="Students working at FAU" overlay=true scientific_text="**Figure 1:** Interactive scientific InfoCard with expandable modal dialog." modal_content=info_card_modal %}

{% capture code_scientific %}
```liquid
{% raw %}{% capture info_card_modal %}
### Cluster Hardware & Capabilities

Our testbed combines deterministic Time-Sensitive Networking (TSN) switches with heterogeneous ARM and x86 edge nodes for reproducible distributed systems experiments.
{% endcapture %}

{% include elements/info-card.html
   id="docs-info-card-modal"
   style="scientific"
   subtitle="Interactive Modal Card"
   title="Click '+' to Open Fullscreen Details"
   image="/assets/images/hero-portal.webp"
   alt="Students working at FAU"
   overlay=true
   scientific_text="**Figure 1:** Interactive scientific InfoCard with expandable modal dialog."
   modal_content=info_card_modal
%}{% endraw %}
```
{% endcapture %}
{% capture details_scientific %}{% include components/details.html summary="Show code" content=code_scientific %}{% endcapture %}
{% include elements/alert.html style="example" content=details_scientific %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Typographic Brand Surface Card Without Image (background_color, text_color, height, justify, align, text_align)" level="h3" %}

Demonstrates omitting `image` to render a solid brand surface (`background_color="#041e42"`, `text_color="#fff"`), customized `height=260`, and centered alignment (`justify="center"`, `align="center"`, `text_align="center"`).

{% include elements/info-card.html id="docs-info-card-solid" subtitle="Faculty of Engineering" title="Over 12,000 Students & 50 Research Chairs" background_color="#041e42" text_color="#fff" height=260 justify="center" align="center" text_align="center" url="/includes/" %}

{% capture code_solid %}
```liquid
{% raw %}{% include elements/info-card.html
   id="docs-info-card-solid"
   subtitle="Faculty of Engineering"
   title="Over 12,000 Students & 50 Research Chairs"
   background_color="#041e42"
   text_color="#fff"
   height=260
   justify="center"
   align="center"
   text_align="center"
   url="/includes/"
%}{% endraw %}
```
{% endcapture %}
{% capture details_solid %}{% include components/details.html summary="Show code" content=code_solid %}{% endcapture %}
{% include elements/alert.html style="example" content=details_solid %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Responsive Breakpoint Images & Custom Overlay Gradient (mobile_image, tablet_image, overlay_gradient, dark=true)" level="h3" %}

Demonstrates `mobile_image` (`<= 734px`), `tablet_image` (`<= 1024px`), `image` (`> 1024px`), a custom `overlay_gradient`, and `dark=true`.

{% include elements/info-card.html id="docs-info-card-responsive" subtitle="Campus Erlangen" title="Schlossgarten & Botanical Garden" image="/assets/images/hero-fau.webp" tablet_image="/assets/images/hero-portal.webp" mobile_image="/assets/images/hero-faculty-tf.webp" alt="FAU Schloss Erlangen" overlay=true overlay_gradient="linear-gradient(180deg, rgba(4, 30, 66, 0.75) 0%, rgba(4, 30, 66, 0.2) 85%)" height=320 url="/includes/" dark=true %}

{% capture code_responsive %}
```liquid
{% raw %}{% include elements/info-card.html
   id="docs-info-card-responsive"
   subtitle="Campus Erlangen"
   title="Schlossgarten & Botanical Garden"
   image="/assets/images/hero-fau.webp"
   tablet_image="/assets/images/hero-portal.webp"
   mobile_image="/assets/images/hero-faculty-tf.webp"
   alt="FAU Schloss Erlangen"
   overlay=true
   overlay_gradient="linear-gradient(180deg, rgba(4, 30, 66, 0.75) 0%, rgba(4, 30, 66, 0.2) 85%)"
   height=320
   url="/includes/"
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_responsive %}{% include components/details.html summary="Show code" content=code_responsive %}{% endcapture %}
{% include elements/alert.html style="example" content=details_responsive %}


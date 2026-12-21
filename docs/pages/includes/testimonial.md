---
layout: page
title: "Testimonial"
permalink: /includes/testimonial/
testimonials_multi:
  - quote: "FAU provides an ideal environment to bridge foundational distributed systems theory with real-world industrial testbeds."
    author: "Prof. Dr.-Ing. Alex Weber"
    role: "Chair of Distributed Systems"
    image: "/assets/images/Demo-Cover.webp"
    image_alt: "Portrait of Prof. Dr.-Ing. Alex Weber"
  - quote: "Close collaboration across Computer Science and Electrical Engineering accelerates our work on energy-proportional edge clusters."
    author: "Dr. Sarah Lindner"
    role: "Senior Researcher"
    image: "/assets/images/Demo-Cover.webp"
  - quote: "Testimonial item without an author portrait image to verify fallback typographic alignment."
    author: "Markus Hoffmann, M.Sc."
    role: "Doctoral Candidate"
---

{% include components/testimonial.html items=page.testimonials_multi %}

{% capture code_primary %}
```yaml
---
testimonials_multi:
  - quote: "FAU provides an ideal environment to bridge foundational distributed systems theory with real-world industrial testbeds."
    author: "Prof. Dr.-Ing. Alex Weber"
    role: "Chair of Distributed Systems"
    image: "/assets/images/Demo-Cover.webp"
    image_alt: "Portrait of Prof. Dr.-Ing. Alex Weber"
  - quote: "Close collaboration across Computer Science and Electrical Engineering accelerates our work on energy-proportional edge clusters."
    author: "Dr. Sarah Lindner"
    role: "Senior Researcher"
    image: "/assets/images/Demo-Cover.webp"
  - quote: "Testimonial item without an author portrait image to verify fallback typographic alignment."
    author: "Markus Hoffmann, M.Sc."
    role: "Doctoral Candidate"
---
```

```liquid
{% raw %}{% include components/testimonial.html
   items=page.testimonials_multi
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Testimonial** component (`_includes/components/testimonial.html`) renders either a standalone quote card (`.fau-testimonial-item` when passed a single item or inline parameters) or an interactive multi-slide testimonial carousel (`.wp-block-fau-elemental-fau-testimonial.testimonial-carousel` with `.carousel-controls`, previous/next arrow buttons, and `.carousel-dots` pagination when passed `items` with `2` or more entries). Each quote pairs an optional portrait `<figure class="testimonial-image">` with a `<blockquote>` and `<cite>` attribution, supporting both light surfaces and dark FAU-Blue sections (`dark=true`). It originates from the WordPress theme **FAU-Elemental** (`fau-elemental/fau-testimonial`).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: Author portraits render inside `<figure class="testimonial-image">` at `120px × 120px` (or `160px × 160px` on desktop) depending on viewport width.
* **Aspect ratio & cropping**: Images use `object-fit: cover` inside a square/circular portrait frame; supply square (`1:1`, at least `320px × 320px`) headshots centered on the speaker's face via `image`.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/testimonial.html`:

{% capture params_testimonial %}
**`items`** *(optional)*: Array of testimonial objects defined in page front matter or a `_data` file. When `items.size == 1`, renders a single `.fau-testimonial-item`; when `items.size > 1`, renders the interactive `.testimonial-carousel` slider. Each item supports:
* **`quote`** *(required)*: Quotation text rendered inside `<blockquote>` (alias: `content`).
* **`citation`** *(optional)*: Full formatted attribution string rendered inside `<cite>` (overrides `author` + `role`).
* **`author`** *(optional)*: Speaker name rendered inside `<cite>` when `citation` is omitted.
* **`role`** *(optional)*: Speaker title, chair, or affiliation appended to `author` as `", <role>"` when `citation` is omitted.
* **`image`** *(optional)*: Portrait image path or URL, processed with `relative_url`. Omit for a text-only quote card.
* **`image_alt`** *(optional)*: Accessible `alt` text for the portrait image (defaults to the resolved `citation`).

**`quote`** *(optional)*: Inline quotation text for a single standalone testimonial when `items` is not provided (alias: `content`).

**`citation`** *(optional)*: Inline full `<cite>` attribution for a single standalone testimonial (overrides inline `author` + `role`).

**`author`** *(optional)*: Inline speaker name for a single standalone testimonial when `citation` is omitted.

**`role`** *(optional)*: Inline speaker role/affiliation appended to inline `author` as `", <role>"`.

**`image`** *(optional)*: Inline portrait image path or URL for a single standalone testimonial, processed with `relative_url`.

**`image_alt`** *(optional)*: Accessible `alt` text for the inline portrait image (defaults to the resolved citation).

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the testimonial or carousel in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue sections.
{% endcapture %}
{% include elements/alert.html style="info" content=params_testimonial %}

<div style="margin-block-start: var(--Spacing-12x);"></div>


## Usage

{% include components/meta-headline.html text="1. Standalone Testimonial With Portrait & Inline Attribution (quote, author, role, image)" level="h3" %}

Demonstrates rendering a single `.fau-testimonial-item` directly from inline include parameters (`quote`, `author`, `role`, `image`) without a front-matter array.

{% include components/testimonial.html
   quote="Single testimonial card with portrait image and institutional role metadata."
   author="Prof. Dr.-Ing. Alex Weber"
   role="Chair of Distributed Systems"
   image="/assets/images/Demo-Cover.webp"
%}

{% capture code_single %}
```liquid
{% raw %}{% include components/testimonial.html
   quote="Single testimonial card with portrait image and institutional role metadata."
   author="Prof. Dr.-Ing. Alex Weber"
   role="Chair of Distributed Systems"
   image="/assets/images/Demo-Cover.webp"
%}{% endraw %}
```
{% endcapture %}
{% capture details_single %}{% include components/details.html summary="Show code" content=code_single %}{% endcapture %}
{% include elements/alert.html style="example" content=details_single %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Dark Mode Testimonial Carousel (items, dark=true)" level="h3" %}

Demonstrates `dark=true` on the multi-slide testimonial carousel inside a dark FAU-Blue section.

{% include components/testimonial.html items=page.testimonials_multi dark=true %}

{% capture code_dark_carousel %}
```liquid
{% raw %}{% include components/testimonial.html
   items=page.testimonials_multi
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark_carousel %}{% include components/details.html summary="Show code" content=code_dark_carousel %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark_carousel %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Dark Mode Text-Only Quote With Custom Citation (quote, citation, dark=true)" level="h3" %}

Demonstrates a standalone dark-mode quote using `citation` directly and omitting `image`.

{% include components/testimonial.html
   quote="Single testimonial card without a portrait image on a dark surface."
   citation="Dr. Sarah Lindner — Senior Researcher, FAU Erlangen-Nürnberg"
   dark=true
%}

{% capture code_dark_quote %}
```liquid
{% raw %}{% include components/testimonial.html
   quote="Single testimonial card without a portrait image on a dark surface."
   citation="Dr. Sarah Lindner — Senior Researcher, FAU Erlangen-Nürnberg"
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark_quote %}{% include components/details.html summary="Show code" content=code_dark_quote %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark_quote %}

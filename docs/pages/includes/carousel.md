---
layout: page
title: "Carousel"
permalink: /includes/carousel/
carousel_primary:
  - subtitle: "Campus Erlangen"
    title: "Faculty of Engineering"
    image: "/assets/images/hero-faculty-tf.webp"
    alt: "Südgelände Campus"
    overlay: true
    url: "/includes/"
  - subtitle: "Student Life"
    title: "Over 40,000 Students Worldwide"
    image: "/assets/images/hero-portal.webp"
    alt: "Students at FAU"
    overlay: true
    url: "/includes/"
  - subtitle: "Research Excellence"
    title: "Distributed Systems & Edge Lab"
    background_color: "#04316a"
    modal_content: |
      ### Distributed Systems & Edge Lab
      Explore testbed hardware, consensus prototypes, and current research projects in an interactive modal dialog.
  - subtitle: "Innovation"
    title: "Patent Leader Among German Universities"
    background_color: "#005a9f"
    url: "/includes/"
carousel_scientific:
  - subtitle: "Figure 1"
    title: "Südgelände Testbed Topology"
    image: "/assets/images/hero-faculty-tf.webp"
    alt: "Südgelände Testbed"
    scientific_text: "**Testbed Node A:** Deterministic Time-Sensitive Networking switches."
    modal_content: |
      ### Südgelände Testbed Topology
      Detailed hardware layout for deterministic edge experiments.
  - subtitle: "Figure 2"
    title: "Campus Erlangen Main Building"
    image: "/assets/images/hero-fau.webp"
    alt: "Schloss Erlangen"
    scientific_text: "**Campus Overview:** Historic administrative seat in central Erlangen."
    url: "/includes/"
  - subtitle: "Figure 3"
    title: "Collaborative Study Spaces"
    image: "/assets/images/hero-portal.webp"
    alt: "Students collaborating"
    scientific_text: "**Learning Commons:** Interdisciplinary workspaces across faculties."
    url: "/includes/"
---

{% include elements/carousel.html id="docs-carousel-primary" title="Discover FAU" items=page.carousel_primary %}

{% capture code_primary %}
```yaml
---
carousel_primary:
  - subtitle: "Campus Erlangen"
    title: "Faculty of Engineering"
    image: "/assets/images/hero-faculty-tf.webp"
    alt: "Südgelände Campus"
    overlay: true
    url: "/includes/"
  - subtitle: "Student Life"
    title: "Over 40,000 Students Worldwide"
    image: "/assets/images/hero-portal.webp"
    alt: "Students at FAU"
    overlay: true
    url: "/includes/"
  - subtitle: "Research Excellence"
    title: "Distributed Systems & Edge Lab"
    background_color: "#04316a"
    modal_content: |
      ### Distributed Systems & Edge Lab
      Explore testbed hardware and current research projects in an interactive modal dialog.
  - subtitle: "Innovation"
    title: "Patent Leader Among German Universities"
    background_color: "#005a9f"
    url: "/includes/"
---
```

```liquid
{% raw %}{% include elements/carousel.html
   id="docs-carousel-primary"
   title="Discover FAU"
   items=page.carousel_primary
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Carousel** component (`_includes/elements/carousel.html`) renders a full-bleed horizontal scroll-snap track (`wp-block-rrze-elements-carousel` / `.rrze-elements-blocks__carousel`) of `info-card` slides (`list_item=true`) with previous/next square navigation buttons (`.rrze-elements-blocks__carousel-navigation`). Each slide delegates to `_includes/elements/info-card.html`, supporting `marketing` (default) and `scientific` styles, direct links (`url`), fullscreen `<dialog>` modals (`modal_content`), custom brand surface colors, and dark mode sections (`dark=true`). It originates from the WordPress plugin **rrze-elements-blocks** (`rrze-elements/carousel`).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: Each carousel card renders at `--rrze-card-preferred-size` (`360px` wide on desktop, `312px` on tablet `<= 1024px`) and `--card-height` (`520px` default).
* **Aspect ratio & cropping**: Card background images render with `object-fit: cover`; supply vertical or square-ish high-resolution images (`3:4` or `4:3`) via `image`, with optional `tablet_image` (`<= 1024px`) and `mobile_image` (`<= 734px`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/carousel.html`:

{% capture params_carousel %}
**`items`** *(required)*: Array of card objects passed to `_includes/elements/info-card.html` (`list_item=true`). Each item supports:
* **`title`**: Card headline.
* **`subtitle`**: Overline/kicker label above `title`.
* **`image`** / **`tablet_image`** / **`mobile_image`**: Background image paths or URLs across desktop, tablet (`<= 1024px`), and mobile (`<= 734px`).
* **`alt`**: Accessible `alt` text for the background image.
* **`url`**: Direct link URL (renders the right-arrow link control).
* **`modal_content`**: Markdown/HTML content opened in a fullscreen `<dialog>` modal (`id="<id>-modal-<index>"`) when `url` is omitted (renders a `+` button).
* **`style`**: Per-item style override (`marketing` or `scientific`), overriding carousel-level `style`.
* **`scientific_text`**: Markdown caption rendered below the card when `style="scientific"`.
* **`background_color`** / **`text_color`**: Solid card surface and text colors (defaults `#04316a` / `#fff`).
* **`overlay`**: Boolean (`true` / `false`) enabling gradient contrast tint over `image`.

**`title`** *(optional)*: Section heading rendered inside `<h{{ heading_level }} id="{{ uid }}-header" class="rrze-elements-blocks__carousel-section-header-headline">` and referenced by `aria-labelledby` on the card list.

**`heading_level`** *(optional)*: Heading tag level for `title` (`2`–`6`, default `2`).

**`height`** *(optional)*: Card height in pixels (`--card-height`, default `520`).

**`style`** *(optional)*: Default card appearance passed to every slide (`marketing` or `scientific`, default `'marketing'`).

**`id`** *(optional)*: Unique HTML `id` prefix for the container (`<id>-content`), header (`<id>-header`), and per-slide modal dialogs (`<id>-modal-<index>`) (defaults to `'carousel-1'`). Always pass a distinct `id` when placing multiple carousels on one page.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the carousel in `<div class="wp-block-group is-style-dark">` with inverted navigation buttons.

**`class`** *(optional)*: Additional CSS class(es) appended to `.wp-block-rrze-elements-carousel`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_carousel %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Scientific Card Style, Custom Height & Heading Level (style=&quot;scientific&quot;, height=380, heading_level=3)" level="h3" %}

Demonstrates `style="scientific"` with `scientific_text` captions below each slide, `height=380`, and `heading_level=3`.

{% include elements/carousel.html id="docs-carousel-scientific" title="Research Highlights" heading_level=3 style="scientific" height=380 items=page.carousel_scientific %}

{% capture code_scientific %}
```liquid
{% raw %}{% include elements/carousel.html
   id="docs-carousel-scientific"
   title="Research Highlights"
   heading_level=3
   style="scientific"
   height=380
   items=page.carousel_scientific
%}{% endraw %}
```
{% endcapture %}
{% capture details_scientific %}{% include components/details.html summary="Show code" content=code_scientific %}{% endcapture %}
{% include elements/alert.html style="example" content=details_scientific %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Dark Mode Carousel Without Section Heading (dark=true, title omitted)" level="h3" %}

Demonstrates `dark=true` (inverting the navigation buttons to white with FAU-Blue icons) and omitting `title`.

{% include elements/carousel.html id="docs-carousel-dark" height=420 items=page.carousel_primary dark=true %}

{% capture code_dark %}
```liquid
{% raw %}{% include elements/carousel.html
   id="docs-carousel-dark"
   height=420
   items=page.carousel_primary
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


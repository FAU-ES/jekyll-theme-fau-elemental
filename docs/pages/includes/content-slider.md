---
layout: page
title: "Content Slider"
permalink: /includes/content-slider/
slider_primary:
  - subtitle: "Research Excellence"
    title: "Distributed Systems & Edge Lab"
    image: "/assets/images/hero-faculty-tf.webp"
    alt: "Südgelände Campus"
    overlay: true
    scientific_text: "**Figure 1:** Deterministic Time-Sensitive Networking testbed at Erlangen Südgelände."
    modal_content: |
      ### Distributed Systems & Edge Lab
      Explore testbed hardware, consensus prototypes, and current research projects in an interactive modal dialog.
  - subtitle: "Student Life"
    title: "Over 40,000 Students Worldwide"
    image: "/assets/images/hero-portal.webp"
    alt: "Students at FAU"
    overlay: true
    scientific_text: "**Figure 2:** Interdisciplinary degree programs across five faculties."
    url: "/includes/"
  - subtitle: "Campus Erlangen"
    title: "Historic University Seat"
    image: "/assets/images/hero-fau.webp"
    alt: "Schloss Erlangen"
    overlay: true
    scientific_text: "**Figure 3:** Main administrative building and Schlossgarten in central Erlangen."
    url: "/includes/"
slider_marketing:
  - subtitle: "Innovation"
    title: "Patent Leader Among German Universities"
    background_color: "#04316a"
    url: "/includes/"
  - subtitle: "Global Network"
    title: "500+ Partner Universities in 70 Countries"
    background_color: "#005a9f"
    url: "/includes/"
  - subtitle: "Academic Tradition"
    title: "Founded in 1743 — Over 280 Years of Research"
    background_color: "#041e42"
    url: "/includes/"
---

{% include elements/content-slider.html id="docs-content-slider-primary" title="Research & Theme Highlights" items=page.slider_primary %}

{% capture code_primary %}
```yaml
---
slider_primary:
  - subtitle: "Research Excellence"
    title: "Distributed Systems & Edge Lab"
    image: "/assets/images/hero-faculty-tf.webp"
    alt: "Südgelände Campus"
    overlay: true
    scientific_text: "**Figure 1:** Deterministic TSN testbed at Erlangen Südgelände."
    modal_content: |
      ### Distributed Systems & Edge Lab
      Explore testbed hardware and current research projects in an interactive modal dialog.
  - subtitle: "Student Life"
    title: "Over 40,000 Students Worldwide"
    image: "/assets/images/hero-portal.webp"
    alt: "Students at FAU"
    overlay: true
    scientific_text: "**Figure 2:** Interdisciplinary degree programs across five faculties."
    url: "/includes/"
---
```

```liquid
{% raw %}{% include elements/content-slider.html
   id="docs-content-slider-primary"
   title="Research & Theme Highlights"
   items=page.slider_primary
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Content Slider** component (`_includes/elements/content-slider.html`) renders a centered, wide-card scroll-snap showcase (`wp-block-rrze-elements-content-slider` / `.rrze-elements-blocks__content-slider`) where the active slide scales to `100%` (`min(80%, 960px)` wide) while adjacent slides peek at `0.9` scale on either side. Below the viewport, `.rrze-elements-blocks__content-slider-navigation` provides previous/next controls and a live slide counter (`1 / 3`). Unlike `carousel.html` (which defaults to `style="marketing"` and `height=520`), `content-slider.html` defaults to `style="scientific"` and `height=420`. It originates from the WordPress plugin **rrze-elements-blocks** (`rrze-elements/content-slider`).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: Each active slide spans `--slider-card-size` (`min(80%, 960px)` wide) by `--card-height` (`420px` default).
* **Aspect ratio & cropping**: Card images render inside `<picture>` with `object-fit: cover`; supply wide landscape photographs (`16:9` or `21:9`, at least `960px` wide) via `image`, with optional `tablet_image` (`<= 1024px`) and `mobile_image` (`<= 734px`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/content-slider.html`:

{% capture params_content_slider %}
**`items`** *(required)*: Array of card objects passed to `_includes/elements/info-card.html`. Each item supports:
* **`title`**: Card headline (visible when `style="marketing"`).
* **`subtitle`**: Overline/kicker label above `title` (visible when `style="marketing"`).
* **`image`** / **`tablet_image`** / **`mobile_image`**: Background image paths or URLs across desktop, tablet (`<= 1024px`), and mobile (`<= 734px`).
* **`alt`**: Accessible `alt` text for the background image.
* **`url`**: Direct link URL (renders the right-arrow link control).
* **`modal_content`**: Markdown/HTML content opened in a fullscreen `<dialog>` modal (`id="<id>-modal-<index>"`) when `url` is omitted (renders a `+` button).
* **`style`**: Per-item style override (`scientific` or `marketing`), overriding slider-level `style`.
* **`scientific_text`**: Markdown figure caption rendered below the card when `style="scientific"`.
* **`background_color`** / **`text_color`**: Solid card surface and text colors (defaults `#04316a` / `#fff`).
* **`overlay`**: Boolean (`true` / `false`) enabling gradient contrast tint over `image`.

**`title`** *(optional)*: Section heading rendered inside `<h{{ heading_level }} class="rrze-elements-blocks__content-slider-heading">` and used as the accessible `aria-label` (falls back to `'Content Slider'` / `'Inhalts-Slider'` when omitted).

**`heading_level`** *(optional)*: Heading tag level for `title` (`2`–`6`, default `2`).

**`height`** *(optional)*: Card height in pixels (`--card-height`, default `420`).

**`style`** *(optional)*: Default card appearance passed to every slide (`scientific` or `marketing`, default `'scientific'`).

**`id`** *(optional)*: Unique HTML `id` for the `.rrze-elements-blocks__content-slider-viewport` element, referenced by `aria-controls` on the navigation buttons and used to prefix modal IDs (`<id>-modal-<index>`) (defaults to `'content-slider-1'`). Always pass a distinct `id` when placing multiple sliders on one page.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the slider in `<div class="wp-block-group is-style-dark">` with white navigation controls and white scientific captions.

**`class`** *(optional)*: Additional CSS class(es) appended to `.wp-block-rrze-elements-content-slider`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_content_slider %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Marketing Card Style With Custom Height & Heading Level (style=&quot;marketing&quot;, height=300, heading_level=3)" level="h3" %}

Demonstrates `style="marketing"` (displaying `subtitle` and `title` inside each wide slide), `height=300`, and `heading_level=3`.

{% include elements/content-slider.html id="docs-content-slider-marketing" title="Key Institutional Metrics" heading_level=3 style="marketing" height=300 items=page.slider_marketing %}

{% capture code_marketing %}
```liquid
{% raw %}{% include elements/content-slider.html
   id="docs-content-slider-marketing"
   title="Key Institutional Metrics"
   heading_level=3
   style="marketing"
   height=300
   items=page.slider_marketing
%}{% endraw %}
```
{% endcapture %}
{% capture details_marketing %}{% include components/details.html summary="Show code" content=code_marketing %}{% endcapture %}
{% include elements/alert.html style="example" content=details_marketing %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Dark Mode Scientific Slider Without Title (dark=true, title omitted)" level="h3" %}

Demonstrates `dark=true` (inverting the navigation buttons and `scientific_text` captions to white) and omitting `title` (falling back to the localized `aria-label`).

{% include elements/content-slider.html id="docs-content-slider-dark" height=360 items=page.slider_primary dark=true %}

{% capture code_dark %}
```liquid
{% raw %}{% include elements/content-slider.html
   id="docs-content-slider-dark"
   height=360
   items=page.slider_primary
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

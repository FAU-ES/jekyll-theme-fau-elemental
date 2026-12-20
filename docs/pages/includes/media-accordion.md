---
layout: page
title: "Media Accordion"
permalink: /includes/media-accordion/
media_accordion_items:
  - title: "FAU Schloss Erlangen"
    open: true
    image: "/images/examples/schloss-blau.webp"
    alt: "FAU Schloss building in central Erlangen"
    caption: "Historic FAU Schloss in central Erlangen."
    content: |
      Located in the heart of Erlangen, the **Schloss** hosts central university administration and academic ceremonies.
  - title: "Campus & Research Facilities"
    image: "/images/examples/campus-demo.webp"
    alt: "Modern FAU research and lecture campus"
    caption: "Modern lecture halls and research facilities."
    content: |
      Interdisciplinary research centers and laboratories support collaborative teaching across all five faculties.
  - title: "Faculty of Engineering (TechFak)"
    image: "/images/examples/faculty-tf.webp"
    alt: "Faculty of Engineering campus view"
    caption: "Faculty of Engineering on the Southern Campus."
    content: |
      Brings together computer science, electrical engineering, mechanical engineering, and materials science.
media_accordion_tall_content:
  - title: "Detailed Research Overview (Tall Accordion Column)"
    open: true
    image: "/images/examples/fau-800x400.png"
    alt: "FAU wide banner graphic"
    caption: "Vertical alignment becomes visible when the accordion is taller than the image."
    content: |
      Because the open accordion panel is taller than the `800x400` image on the right, `media_alignment="center"` or `media_alignment="bottom"` shifts the image vertically within the media column.

      * **Top (`top`)**: Aligns the image to the top edge of the accordion.
      * **Center (`center`)**: Vertically centers the image alongside the open content.
      * **Bottom (`bottom`)**: Aligns the image to the bottom edge of the accordion.
  - title: "Second Research Topic"
    image: "/images/examples/campus-demo.webp"
    alt: "Modern FAU research and lecture campus"
    caption: "Modern lecture halls and research facilities."
    content: |
      Additional details for the second research area.
media_accordion_alt_fallback:
  - title: "Missing Image Demonstrating Alt Text Fallback"
    open: true
    image: "/images/examples/non-existent-campus-photo.webp"
    alt: "Fallback alt text: Aerial view of the FAU Southern Campus"
    caption: "Caption rendered below the broken-image alt text."
    content: |
      When an `image` path cannot be loaded, the browser displays the item's `alt` attribute text inside the media column.
  - title: "Valid Second Panel Image"
    image: "/images/examples/demo-cover.webp"
    alt: "FAU Elemental demo cover graphic"
    caption: "Clicking this panel swaps in a valid image."
    content: |
      Switching panels updates `src`, `alt`, and `<figcaption>` dynamically.
media_accordion_no_images:
  - title: "Panel Without Image 1"
    open: true
    content: |
      When no item defines an `image`, the container receives `.has-no-images` and renders as a single-column accordion.
  - title: "Panel Without Image 2"
    content: |
      Useful when converting a text-only accordion without changing include tags.
---

{% include elements/media-accordion.html id="docs-media-accordion-primary" view_ratio="2:1" media_alignment="top" caption_alignment="left" items=page.media_accordion_items %}

{% capture code_primary %}
```yaml
---
media_accordion_items:
  - title: "FAU Schloss Erlangen"
    open: true
    image: "/images/examples/schloss-blau.webp"
    alt: "FAU Schloss building in central Erlangen"
    caption: "Historic FAU Schloss in central Erlangen."
    content: |
      Located in the heart of Erlangen, the **Schloss** hosts central administration.
  - title: "Campus & Research Facilities"
    image: "/images/examples/campus-demo.webp"
    alt: "Modern FAU research and lecture campus"
    caption: "Modern lecture halls and research facilities."
    content: |
      Interdisciplinary research centers support collaborative teaching.
  - title: "Faculty of Engineering (TechFak)"
    image: "/images/examples/faculty-tf.webp"
    alt: "Faculty of Engineering campus view"
    caption: "Faculty of Engineering on the Southern Campus."
    content: |
      Brings together computer science and engineering departments.
---
```

```liquid
{% raw %}{% include elements/media-accordion.html
   id="docs-media-accordion-primary"
   view_ratio="2:1"
   media_alignment="top"
   caption_alignment="left"
   items=page.media_accordion_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Media Accordion** component (`_includes/elements/media-accordion.html`) pairs an interactive vertical accordion on the left with a synchronized media column (`figure.media-accordion__media`) on the right. Clicking or expanding an accordion panel dynamically swaps the displayed image, `alt` text, and `<figcaption>` using embedded `<template data-media-accordion-template>` elements (and injects inline mobile slots below `1100px` viewport width). It originates from the WordPress plugin **rrze-elements-blocks** (`wp-block-rrze-elements-media-accordion`) and spans `--wide-max-width` (`1320px`) inside `FAU-Elemental`.

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: On viewports wider than `1100px`, the component uses a two-column CSS Grid controlled by `view_ratio`: `2:1` gives the media column `1fr` (`~428px` wide inside `1320px`, minimum `14rem`), while `1:2` expands the media column to `2fr` (`~868px` wide). Below `1100px`, the layout collapses to a single column (`1fr`) and images span `100%` of the panel width.
* **Aspect ratio & cropping**: Images are **not cropped** automatically. `.media-accordion__image` uses `width: 100%; height: 100%; max-height: 40rem; object-fit: contain;`, so each image retains its natural aspect ratio and adjusts the media figure's height when switching between images of different proportions.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/media-accordion.html`:

{% capture params_media_accordion %}
**`items`** *(required)*: Array of panel objects defined in page front matter or a `_data` file. Each item supports:

* **`title`**: Heading text displayed inside the clickable toggle button (defaults to `'…'`).
* **`content`**: Body text rendered via Jekyll's `markdownify` filter inside `.accordion-body`.
* **`image`**: Path or URL to the image shown when this panel is active (processed via `relative_url`). If no item specifies an `image`, the component falls back to `.has-no-images` single-column mode.
* **`alt`**: Accessible alternative text for the image (`alt=""` by default).
* **`caption`**: Optional caption rendered inside `<figcaption class="wp-element-caption">` below the image.
* **`open`**: Boolean (`true` / `false`, default `false`). Marks the initially expanded panel and selects its image on page load (defaults to the first item with an image if none is marked `open: true`).
* **`id`**: Custom HTML `id` for the panel container (defaults to `<id>-panel-<index>`).

**`id`** *(optional)*: Unique HTML `id` prefix for the accordion and its panels (defaults to `'media-accordion-1'`). Use distinct `id` values when placing multiple media accordions on the same page.

**`view_ratio`** *(optional)*: Controls the **Content-to-Image column width ratio** on desktop viewports (`> 1100px`). Supported CSS values from upstream `block.json`:
* `2:1` *(default)*: 2/3 accordion content, 1/3 image (`grid-template-columns: minmax(0, 2fr) minmax(14rem, 1fr)`).
* `1:2`: 1/3 accordion content, 2/3 image (`grid-template-columns: minmax(0, 1fr) minmax(14rem, 2fr)`, class `.media-accordion-1-2`).

**`media_alignment`** *(optional)*: Controls the **vertical alignment** of the image inside the media column when the accordion is taller than the image (defaults to `'top'`). Generates `.media-accordion-align-<value>`. Supported CSS values: `top`, `center`, `bottom`.

**`caption_alignment`** *(optional)*: Horizontal text alignment of `<figcaption>` below the image (defaults to `'left'`). Generates `.media-accordion-caption-align-<value>`. Supported CSS values: `left`, `center`, `right`.

**`heading_level`** *(optional)*: Numeric heading level (`2`–`6`, default `3`) used for `.accordion-heading` (`<h3 class="accordion-heading">` by default).

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the component in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue surfaces.

**`class`** *(optional)*: Additional CSS class(es) appended to the outer `.wp-block-rrze-elements-media-accordion` wrapper.
{% endcapture %}
{% include elements/alert.html style="info" content=params_media_accordion %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Expanded Image Column Ratio & Centered Caption (view_ratio=&quot;1:2&quot;, caption_alignment=&quot;center&quot;)" level="h3" %}

Demonstrates `view_ratio="1:2"` (giving the image column `2fr` width and the accordion column `1fr` width on desktop) paired with `caption_alignment="center"`.

{% include elements/media-accordion.html id="docs-media-accordion-1-2" view_ratio="1:2" caption_alignment="center" items=page.media_accordion_items %}

{% capture code_ratio_1_2 %}
```yaml
---
media_accordion_items:
  - title: "FAU Schloss Erlangen"
    open: true
    image: "/images/examples/schloss-blau.webp"
    alt: "FAU Schloss building in central Erlangen"
    caption: "Historic FAU Schloss in central Erlangen."
    content: |
      Located in the heart of Erlangen.
  - title: "Campus & Research Facilities"
    image: "/images/examples/campus-demo.webp"
    alt: "Modern FAU research and lecture campus"
    caption: "Modern lecture halls and research facilities."
    content: |
      Interdisciplinary research centers.
---
```

```liquid
{% raw %}{% include elements/media-accordion.html
   id="docs-media-accordion-1-2"
   view_ratio="1:2"
   caption_alignment="center"
   items=page.media_accordion_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_ratio_1_2 %}{% include components/details.html summary="Show code" content=code_ratio_1_2 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_ratio_1_2 %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Vertical Center Alignment & Right-Aligned Caption (media_alignment=&quot;center&quot;, caption_alignment=&quot;right&quot;)" level="h3" %}

Demonstrates `media_alignment="center"`, which stretches the media column to match the accordion height and vertically centers the image (`justify-content: center; object-position: center center`), paired with `caption_alignment="right"`.

{% include elements/media-accordion.html id="docs-media-accordion-center" view_ratio="2:1" media_alignment="center" caption_alignment="right" items=page.media_accordion_tall_content %}

{% capture code_center %}
```yaml
---
media_accordion_tall_content:
  - title: "Detailed Research Overview (Tall Accordion Column)"
    open: true
    image: "/images/examples/fau-800x400.png"
    alt: "FAU wide banner graphic"
    caption: "Vertical alignment becomes visible when accordion is taller."
    content: |
      Because the open accordion panel is taller than the image,
      `media_alignment="center"` centers the image vertically.
  - title: "Second Research Topic"
    image: "/images/examples/campus-demo.webp"
    alt: "Modern FAU research and lecture campus"
    caption: "Modern lecture halls and research facilities."
    content: |
      Additional details for the second research area.
---
```

```liquid
{% raw %}{% include elements/media-accordion.html
   id="docs-media-accordion-center"
   view_ratio="2:1"
   media_alignment="center"
   caption_alignment="right"
   items=page.media_accordion_tall_content
%}{% endraw %}
```
{% endcapture %}
{% capture details_center %}{% include components/details.html summary="Show code" content=code_center %}{% endcapture %}
{% include elements/alert.html style="example" content=details_center %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Vertical Bottom Alignment & Heading Level Override (media_alignment=&quot;bottom&quot;, heading_level=4)" level="h3" %}

Demonstrates `media_alignment="bottom"` (aligning the image to the bottom edge of the accordion via `justify-content: flex-end; object-position: bottom center`) and `heading_level=4`.

{% include elements/media-accordion.html id="docs-media-accordion-bottom" view_ratio="2:1" media_alignment="bottom" heading_level=4 items=page.media_accordion_tall_content %}

{% capture code_bottom %}
```yaml
---
media_accordion_tall_content:
  - title: "Detailed Research Overview (Tall Accordion Column)"
    open: true
    image: "/images/examples/fau-800x400.png"
    alt: "FAU wide banner graphic"
    caption: "Vertical alignment becomes visible when accordion is taller."
    content: |
      Because the open accordion panel is taller than the image,
      `media_alignment="bottom"` aligns the image to the bottom edge.
---
```

```liquid
{% raw %}{% include elements/media-accordion.html
   id="docs-media-accordion-bottom"
   view_ratio="2:1"
   media_alignment="bottom"
   heading_level=4
   items=page.media_accordion_tall_content
%}{% endraw %}
```
{% endcapture %}
{% capture details_bottom %}{% include components/details.html summary="Show code" content=code_bottom %}{% endcapture %}
{% include elements/alert.html style="example" content=details_bottom %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="4. Missing Image / Alt Text Fallback (alt)" level="h3" %}

Demonstrates how `alt` text renders inside the media column when an `image` path does not resolve.

{% include elements/media-accordion.html id="docs-media-accordion-alt" view_ratio="2:1" media_alignment="top" items=page.media_accordion_alt_fallback %}

{% capture code_alt %}
```yaml
---
media_accordion_alt_fallback:
  - title: "Missing Image Demonstrating Alt Text Fallback"
    open: true
    image: "/images/examples/non-existent-campus-photo.webp"
    alt: "Fallback alt text: Aerial view of the FAU Southern Campus"
    caption: "Caption rendered below the broken-image alt text."
    content: |
      Displays the item's `alt` attribute text when the image fails.
  - title: "Valid Second Panel Image"
    image: "/images/examples/demo-cover.webp"
    alt: "FAU Elemental demo cover graphic"
    caption: "Clicking this panel swaps in a valid image."
    content: |
      Switching panels updates `src`, `alt`, and `<figcaption>`.
---
```

```liquid
{% raw %}{% include elements/media-accordion.html
   id="docs-media-accordion-alt"
   view_ratio="2:1"
   media_alignment="top"
   items=page.media_accordion_alt_fallback
%}{% endraw %}
```
{% endcapture %}
{% capture details_alt %}{% include components/details.html summary="Show code" content=code_alt %}{% endcapture %}
{% include elements/alert.html style="example" content=details_alt %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="5. No-Image Single-Column Fallback (items without image)" level="h3" %}

Demonstrates the `.has-no-images` single-column fallback when none of the items specify an `image`.

{% include elements/media-accordion.html id="docs-media-accordion-noimg" items=page.media_accordion_no_images %}

{% capture code_noimg %}
```yaml
---
media_accordion_no_images:
  - title: "Panel Without Image 1"
    open: true
    content: |
      Renders with `.has-no-images` in single-column mode.
  - title: "Panel Without Image 2"
    content: |
      Useful when converting a text-only accordion.
---
```

```liquid
{% raw %}{% include elements/media-accordion.html
   id="docs-media-accordion-noimg"
   items=page.media_accordion_no_images
%}{% endraw %}
```
{% endcapture %}
{% capture details_noimg %}{% include components/details.html summary="Show code" content=code_noimg %}{% endcapture %}
{% include elements/alert.html style="example" content=details_noimg %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="6. Dark Mode (dark=true)" level="h3" %}

Demonstrates `dark=true`, which wraps the media accordion in `<div class="wp-block-group is-style-dark">` so borders, toggle icons, captions, and text invert cleanly for dark FAU-Blue sections.

{% include elements/media-accordion.html id="docs-media-accordion-dark" dark=true view_ratio="2:1" media_alignment="top" items=page.media_accordion_items %}

{% capture code_dark %}
```yaml
---
media_accordion_items:
  - title: "FAU Schloss Erlangen"
    open: true
    image: "/images/examples/schloss-blau.webp"
    alt: "FAU Schloss building in central Erlangen"
    caption: "Historic FAU Schloss in central Erlangen."
    content: |
      Located in the heart of Erlangen.
  - title: "Campus & Research Facilities"
    image: "/images/examples/campus-demo.webp"
    alt: "Modern FAU research and lecture campus"
    caption: "Modern lecture halls and research facilities."
    content: |
      Interdisciplinary research centers.
---
```

```liquid
{% raw %}{% include elements/media-accordion.html
   id="docs-media-accordion-dark"
   dark=true
   view_ratio="2:1"
   media_alignment="top"
   items=page.media_accordion_items
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

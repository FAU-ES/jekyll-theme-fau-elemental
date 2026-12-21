---
layout: page
title: "Gallery"
permalink: /includes/gallery/
gallery_two:
  - src: "/assets/images/hero-faculty-tf.webp"
    alt: "Faculty of Engineering Campus"
    caption: "Südgelände Campus in Erlangen"
  - src: "/assets/images/hero-portal.webp"
    alt: "FAU Students"
    caption: "Collaborative research and teaching at FAU"
gallery_four:
  - src: "/assets/images/hero-faculty-tf.webp"
    alt: "Faculty of Engineering Campus"
    caption: "Südgelände Campus in Erlangen"
  - src: "/assets/images/hero-portal.webp"
    alt: "FAU Students"
    caption: "Collaborative research and teaching at FAU"
  - src: "/assets/images/hero-fau.webp"
    alt: "FAU Erlangen-Nürnberg"
    caption: "Friedrich-Alexander-Universität Erlangen-Nürnberg"
  - src: "/assets/images/Default_FAU_Schloss_blau.webp"
    alt: "Schloss Erlangen Facade"
    caption: "Historic Schloss Erlangen main administrative building"
gallery_strings:
  - "/assets/images/hero-faculty-tf.webp"
  - "/assets/images/hero-fau.webp"
  - "/assets/images/hero-chair.webp"
gallery_aliases:
  - image: "/assets/images/hero-faculty-phil.webp"
    alt: "Faculty of Humanities, Social Sciences, and Theology"
    caption: "Bismarckstraße Campus in Erlangen (using image alias)"
  - url: "/assets/images/hero-faculty-rw.webp"
    alt: "School of Business, Economics and Society"
    caption: "Findelgasse Campus in Nürnberg (using url alias)"
gallery_single:
  - src: "/assets/images/faue-demo-1.webp"
    alt: "FAU Campus Atmosphere"
    caption: "Single-slide gallery automatically omits the 1/1 slide counter badge"
gallery_five_faculties:
  - src: "/assets/images/hero-faculty-phil.webp"
    alt: "Faculty of Humanities, Social Sciences, and Theology"
    caption: "Faculty of Humanities, Social Sciences, and Theology"
  - src: "/assets/images/hero-faculty-rw.webp"
    alt: "Faculty of Business, Economics, and Law"
    caption: "Faculty of Business, Economics, and Law"
  - src: "/assets/images/hero-faculty.webp"
    alt: "Faculty of Medicine"
    caption: "Faculty of Medicine"
  - src: "/assets/images/Default_FAU_Schloss_blau.webp"
    alt: "Faculty of Sciences"
    caption: "Faculty of Sciences"
  - src: "/assets/images/hero-faculty-tf.webp"
    alt: "Faculty of Engineering"
    caption: "Faculty of Engineering"
---

{% include components/gallery.html images=page.gallery_two %}

{% capture code_primary %}
```yaml
---
gallery_two:
  - src: "/assets/images/hero-faculty-tf.webp"
    alt: "Faculty of Engineering Campus"
    caption: "Südgelände Campus in Erlangen"
  - src: "/assets/images/hero-portal.webp"
    alt: "FAU Students"
    caption: "Collaborative research and teaching at FAU"
---
```

```liquid
{% raw %}{% include components/gallery.html
   images=page.gallery_two
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Gallery** component (`_includes/components/gallery.html`) renders an interactive horizontal image slider (`.wp-block-gallery-container` containing `<figure class="wp-block-gallery has-nested-images is-cropped">`) enhanced at runtime by `gallery-slider.js` with previous/next navigation controls. Each slide renders an inner `<figure class="wp-block-image size-full">` with an automatic slide counter badge (`<span class="gallery-index-display">1/4</span>`) in `<figcaption class="wp-element-caption">` whenever `images.size > 1`. It accepts either structured image objects (`src`, `alt`, `caption`) or plain image path strings, and supports dark FAU-Blue sections (`dark=true`). It originates from the WordPress theme **FAU-Elemental** (`core/gallery`).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: Slides span the gallery viewport width (`--wide-max-width` / content column) at a `3:2` aspect ratio (`aspect-ratio: 3/2` with `object-fit: contain` on slide images).
* **Aspect ratio & cropping**: Supply consistent landscape photographs (`3:2` or `16:9`, at least `1200px × 800px`) across all slides in a gallery so slide heights align uniformly.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/gallery.html`:

{% capture params_gallery %}
**`images`** *(required)*: Array of image objects or plain image path strings defined in page front matter or a `_data` file (alias: `items`). Each object supports:
* **`src`** *(required)*: Image path or URL, processed with `relative_url` (aliases: `image`, `url`, or a plain string entry).
* **`alt`** *(optional)*: Accessible `alt` text for the slide image (defaults to `""`).
* **`caption`** *(optional)*: Slide caption rendered inside `<figcaption class="wp-element-caption">` alongside the automatic `<span class="gallery-index-display">` counter (`1/N` when `images.size > 1`).

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the gallery in `<div class="wp-block-group is-style-dark">` with inverted caption and slider control colors.
{% endcapture %}
{% include elements/alert.html style="info" content=params_gallery %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Four-Slide Gallery in Dark Mode (images, dark=true)" level="h3" %}

Demonstrates a 4-slide gallery with automatic `1/4`–`4/4` index counters inside a dark FAU-Blue section (`dark=true`).

{% include components/gallery.html images=page.gallery_four dark=true %}

{% capture code_dark %}
```yaml
---
gallery_four:
  - src: "/assets/images/hero-faculty-tf.webp"
    alt: "Faculty of Engineering Campus"
    caption: "Südgelände Campus in Erlangen"
  - src: "/assets/images/hero-portal.webp"
    alt: "FAU Students"
    caption: "Collaborative research and teaching at FAU"
  - src: "/assets/images/hero-fau.webp"
    alt: "FAU Erlangen-Nürnberg"
    caption: "Friedrich-Alexander-Universität Erlangen-Nürnberg"
  - src: "/assets/images/Default_FAU_Schloss_blau.webp"
    alt: "Schloss Erlangen Facade"
    caption: "Historic Schloss Erlangen main administrative building"
---
```

```liquid
{% raw %}{% include components/gallery.html
   images=page.gallery_four
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Shorthand String Array & items Alias (items)" level="h3" %}

Demonstrates passing a simple YAML list of image path strings via the `items` alias without explicit `caption` or `alt` keys, rendering only the automatic `1/3` index counter.

{% include components/gallery.html items=page.gallery_strings %}

{% capture code_strings %}
```yaml
---
gallery_strings:
  - "/assets/images/hero-faculty-tf.webp"
  - "/assets/images/hero-fau.webp"
  - "/assets/images/hero-chair.webp"
---
```

```liquid
{% raw %}{% include components/gallery.html
   items=page.gallery_strings
%}{% endraw %}
```
{% endcapture %}
{% capture details_strings %}{% include components/details.html summary="Show code" content=code_strings %}{% endcapture %}
{% include elements/alert.html style="example" content=details_strings %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Item Path Aliases (image and url Keys)" level="h3" %}

Demonstrates using `image` and `url` as alternative keys to `src` on individual slide entries.

{% include components/gallery.html images=page.gallery_aliases %}

{% capture code_aliases %}
```yaml
---
gallery_aliases:
  - image: "/assets/images/hero-faculty-phil.webp"
    alt: "Faculty of Humanities, Social Sciences, and Theology"
    caption: "Bismarckstraße Campus in Erlangen (using image alias)"
  - url: "/assets/images/hero-faculty-rw.webp"
    alt: "School of Business, Economics and Society"
    caption: "Findelgasse Campus in Nürnberg (using url alias)"
---
```

```liquid
{% raw %}{% include components/gallery.html
   images=page.gallery_aliases
%}{% endraw %}
```
{% endcapture %}
{% capture details_aliases %}{% include components/details.html summary="Show code" content=code_aliases %}{% endcapture %}
{% include elements/alert.html style="example" content=details_aliases %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="4. Single-Image Gallery (Automatic Suppression of 1/1 Counter)" level="h3" %}

Demonstrates passing a 1-item array, which automatically suppresses `.gallery-index-display` (`total > 1` is false) while keeping the gallery container layout.

{% include components/gallery.html images=page.gallery_single %}

{% capture code_single %}
```yaml
---
gallery_single:
  - src: "/assets/images/faue-demo-1.webp"
    alt: "FAU Campus Atmosphere"
    caption: "Single-slide gallery automatically omits the 1/1 slide counter badge"
---
```

```liquid
{% raw %}{% include components/gallery.html
   images=page.gallery_single
%}{% endraw %}
```
{% endcapture %}
{% capture details_single %}{% include components/details.html summary="Show code" content=code_single %}{% endcapture %}
{% include elements/alert.html style="example" content=details_single %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="5. Five-Slide Faculty Tour (images)" level="h3" %}

Demonstrates a 5-slide sequential gallery (`1/5`–`5/5`) showcasing all five FAU faculties with descriptive captions.

{% include components/gallery.html images=page.gallery_five_faculties %}

{% capture code_five %}
```yaml
---
gallery_five_faculties:
  - src: "/assets/images/hero-faculty-phil.webp"
    alt: "Faculty of Humanities, Social Sciences, and Theology"
    caption: "Faculty of Humanities, Social Sciences, and Theology"
  - src: "/assets/images/hero-faculty-rw.webp"
    alt: "Faculty of Business, Economics, and Law"
    caption: "Faculty of Business, Economics, and Law"
  - src: "/assets/images/hero-faculty.webp"
    alt: "Faculty of Medicine"
    caption: "Faculty of Medicine"
  - src: "/assets/images/Default_FAU_Schloss_blau.webp"
    alt: "Faculty of Sciences"
    caption: "Faculty of Sciences"
  - src: "/assets/images/hero-faculty-tf.webp"
    alt: "Faculty of Engineering"
    caption: "Faculty of Engineering"
---
```

```liquid
{% raw %}{% include components/gallery.html
   images=page.gallery_five_faculties
%}{% endraw %}
```
{% endcapture %}
{% capture details_five %}{% include components/details.html summary="Show code" content=code_five %}{% endcapture %}
{% include elements/alert.html style="example" content=details_five %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="6. Dark Mode Shorthand Gallery Without Captions (items, dark=true)" level="h3" %}

Demonstrates combining the shorthand `items` string array with `dark=true`, displaying only the dark-mode index badge (`1/3`) and navigation arrows over each slide.

{% include components/gallery.html items=page.gallery_strings dark=true %}

{% capture code_dark_strings %}
```liquid
{% raw %}{% include components/gallery.html
   items=page.gallery_strings
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark_strings %}{% include components/details.html summary="Show code" content=code_dark_strings %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark_strings %}

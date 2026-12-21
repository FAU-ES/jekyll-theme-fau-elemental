---
layout: page
title: "Image"
permalink: /includes/image/
image_credits:
  - text: "FAU / Giulia Iannicelli"
    url: "https://fau.eu"
  - text: "FAU / Kurt Fuchs"
    url: "https://fau.eu"
---

{% include components/image.html
   src="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus Erlangen"
   caption="Large style image with subtle contrast overlay and interactive fullscreen lightbox button."
   copyright="FAU / Giulia Iannicelli"
   style="large"
%}

{% capture code_primary %}
```liquid
{% raw %}{% include components/image.html
   src="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus Erlangen"
   caption="Large style image with subtle contrast overlay and interactive fullscreen lightbox button."
   copyright="FAU / Giulia Iannicelli"
   style="large"
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Image** component (`_includes/components/image.html`) renders a responsive `<figure class="wp-block-image size-full is-style-<style>">` block with lazy loading (`loading="lazy" decoding="async"`), an optional subtle tint overlay (`has-overlay`), an interactive fullscreen lightbox button (`.image-fullscreen-btn` calling `window.openImageFullscreen`), and an optional `<figcaption class="wp-element-caption">` combining `caption` and `© copyright`. In `style="large"` (default), both `overlay` and `fullscreen` default to `true`. In `style="scientific"`, both default to `false` and the upstream **FAU-Elemental** stylesheet hides `.image-fullscreen-btn` (`display: none`) so technical figures, diagrams, and plates remain uncropped and unobscured. For page-wide footer attribution lists, pages can also define `image_credits` (`text`, `url`) in front matter. It originates from the WordPress theme **FAU-Elemental** (`core/image`).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: Spans the content column (`--small-max-width`, `870px`) or wide container (`--base-max-width`, `1094px` for `style="large"`), scaling height proportionally (`height: auto`).
* **Aspect ratio & cropping**: Supply high-resolution landscape photographs (`16:9` or `3:2`, at least `1200px` wide) for `style="large"`, and uncropped diagrams or charts at native aspect ratio for `style="scientific"`.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/image.html`:

{% capture params_image %}
**`src`** *(required)*: Path or URL to the image asset, processed with `relative_url` (alias: `image`).

**`alt`** *(optional)*: Accessible `alt` text describing the image (defaults to `""`).

**`style`** *(optional)*: Visual style variant applied as `is-style-<style>` (`large` or `scientific`, defaults to `'large'`).

**`caption`** *(optional)*: Caption text rendered inside `<figcaption class="wp-element-caption">`.

**`copyright`** *(optional)*: Photographer or rights-holder credit appended to `<figcaption>` as `© <copyright>` (separated by ` · ` when `caption` is also present). For consolidated footer credits across the page, define `image_credits` (`text`, `url`) in page front matter.

**`overlay`** *(optional)*: Boolean (`true` / `false`) toggling `.has-overlay`. Defaults to `true` when `style != 'scientific'`, and `false` when `style == 'scientific'`.

**`fullscreen`** *(optional)*: Boolean (`true` / `false`) toggling the `.image-fullscreen-btn` lightbox button on `style="large"` (defaults to `true` for `large`). In `style="scientific"`, upstream CSS hides `.image-fullscreen-btn` regardless of this flag.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the figure in `<div class="wp-block-group is-style-dark">` with inverted caption colors.
{% endcapture %}
{% include elements/alert.html style="info" content=params_image %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Scientific Figure Style (style=&quot;scientific&quot;)" level="h3" %}

Demonstrates `style="scientific"`, which renders an uncropped plate with an inline left-aligned caption below the image and no overlay shading or fullscreen corner button.

{% include components/image.html
   src="/assets/images/Default_FAU_Schloss_blau.webp"
   alt="Schloss Erlangen Main Facade"
   caption="Figure 1: Scientific style image (style='scientific') without overlay or fullscreen button."
   style="scientific"
%}

{% capture code_scientific %}
```liquid
{% raw %}{% include components/image.html
   src="/assets/images/Default_FAU_Schloss_blau.webp"
   alt="Schloss Erlangen Main Facade"
   caption="Figure 1: Scientific style image (style='scientific') without overlay or fullscreen button."
   style="scientific"
%}{% endraw %}
```
{% endcapture %}
{% capture details_scientific %}{% include components/details.html summary="Show code" content=code_scientific %}{% endcapture %}
{% include elements/alert.html style="example" content=details_scientific %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Scientific Figure With Copyright Attribution (style=&quot;scientific&quot;, copyright)" level="h3" %}

Demonstrates `style="scientific"` combined with both `caption` and `copyright` metadata rendered cleanly below the figure.

{% include components/image.html
   src="/assets/images/hero-faculty-phil.webp"
   alt="Faculty of Humanities, Social Sciences, and Theology"
   caption="Figure 2: Faculty of Humanities, Social Sciences, and Theology in Erlangen."
   copyright="FAU / Kurt Fuchs"
   style="scientific"
%}

{% capture code_scientific_copy %}
```liquid
{% raw %}{% include components/image.html
   src="/assets/images/hero-faculty-phil.webp"
   alt="Faculty of Humanities, Social Sciences, and Theology"
   caption="Figure 2: Faculty of Humanities, Social Sciences, and Theology in Erlangen."
   copyright="FAU / Kurt Fuchs"
   style="scientific"
%}{% endraw %}
```
{% endcapture %}
{% capture details_scientific_copy %}{% include components/details.html summary="Show code" content=code_scientific_copy %}{% endcapture %}
{% include elements/alert.html style="example" content=details_scientific_copy %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Copyright Credit Only Without Caption (copyright)" level="h3" %}

Demonstrates passing `copyright` while omitting `caption`, rendering `© <copyright>` alone inside `<figcaption>` without a leading separator dot.

{% include components/image.html
   src="/assets/images/hero-fau.webp"
   alt="Schloss Erlangen Main Building"
   copyright="FAU / Giulia Iannicelli"
%}

{% capture code_copyright_only %}
```liquid
{% raw %}{% include components/image.html
   src="/assets/images/hero-fau.webp"
   alt="Schloss Erlangen Main Building"
   copyright="FAU / Giulia Iannicelli"
%}{% endraw %}
```
{% endcapture %}
{% capture details_copyright_only %}{% include components/details.html summary="Show code" content=code_copyright_only %}{% endcapture %}
{% include elements/alert.html style="example" content=details_copyright_only %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="4. Caption Only Without Copyright Credit (caption)" level="h3" %}

Demonstrates passing `caption` while omitting `copyright`, rendering descriptive caption text alone inside `<figcaption>`.

{% include components/image.html
   src="/assets/images/hero-portal.webp"
   alt="Students collaborating on campus"
   caption="Students collaborating in the Erlangen learning commons."
%}

{% capture code_caption_only %}
```liquid
{% raw %}{% include components/image.html
   src="/assets/images/hero-portal.webp"
   alt="Students collaborating on campus"
   caption="Students collaborating in the Erlangen learning commons."
%}{% endraw %}
```
{% endcapture %}
{% capture details_caption_only %}{% include components/details.html summary="Show code" content=code_caption_only %}{% endcapture %}
{% include elements/alert.html style="example" content=details_caption_only %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="5. Large Image With Overlay Disabled & Fullscreen Enabled (overlay=false, fullscreen=true)" level="h3" %}

Demonstrates disabling the tint overlay (`overlay=false`) on a `style="large"` photograph while retaining the fullscreen lightbox button (`fullscreen=true`).

{% include components/image.html
   src="/assets/images/hero-faculty-rw.webp"
   alt="School of Business, Economics and Society in Nürnberg"
   caption="Findelgasse Campus in Nürnberg without contrast tint overlay."
   copyright="FAU / Giulia Iannicelli"
   overlay=false
   fullscreen=true
%}

{% capture code_no_overlay %}
```liquid
{% raw %}{% include components/image.html
   src="/assets/images/hero-faculty-rw.webp"
   alt="School of Business, Economics and Society in Nürnberg"
   caption="Findelgasse Campus in Nürnberg without contrast tint overlay."
   copyright="FAU / Giulia Iannicelli"
   overlay=false
   fullscreen=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_no_overlay %}{% include components/details.html summary="Show code" content=code_no_overlay %}{% endcapture %}
{% include elements/alert.html style="example" content=details_no_overlay %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="6. Large Image With Fullscreen Disabled (fullscreen=false)" level="h3" %}

Demonstrates disabling the fullscreen lightbox control (`fullscreen=false`) while keeping the subtle tint overlay (`overlay=true`).

{% include components/image.html
   src="/assets/images/hero-chair.webp"
   alt="Chair Research Laboratory"
   caption="Editorial banner photograph without fullscreen zoom trigger."
   copyright="FAU / Kurt Fuchs"
   fullscreen=false
%}

{% capture code_no_fullscreen %}
```liquid
{% raw %}{% include components/image.html
   src="/assets/images/hero-chair.webp"
   alt="Chair Research Laboratory"
   caption="Editorial banner photograph without fullscreen zoom trigger."
   copyright="FAU / Kurt Fuchs"
   fullscreen=false
%}{% endraw %}
```
{% endcapture %}
{% capture details_no_fullscreen %}{% include components/details.html summary="Show code" content=code_no_fullscreen %}{% endcapture %}
{% include elements/alert.html style="example" content=details_no_fullscreen %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="7. Minimal Uncaptioned Image Using image Alias (image, overlay=false, fullscreen=false)" level="h3" %}

Demonstrates the `image` parameter alias alongside `overlay=false` and `fullscreen=false` with neither `caption` nor `copyright`, omitting `<figcaption>` completely.

{% include components/image.html
   image="/assets/images/faue-demo-1.webp"
   alt="FAU Campus Atmosphere"
   overlay=false
   fullscreen=false
%}

{% capture code_uncaptioned %}
```liquid
{% raw %}{% include components/image.html
   image="/assets/images/faue-demo-1.webp"
   alt="FAU Campus Atmosphere"
   overlay=false
   fullscreen=false
%}{% endraw %}
```
{% endcapture %}
{% capture details_uncaptioned %}{% include components/details.html summary="Show code" content=code_uncaptioned %}{% endcapture %}
{% include elements/alert.html style="example" content=details_uncaptioned %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="8. Dark Mode Large Image With Full Caption & Copyright (dark=true)" level="h3" %}

Demonstrates `dark=true` on a default `style="large"` block, wrapping the figure in `.wp-block-group.is-style-dark` and inverting the `<figcaption>` background to FAU-Blue with white text.

{% include components/image.html
   src="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus Erlangen (Dark)"
   caption="Dark-mode large image block with overlay and fullscreen lightbox enabled."
   copyright="FAU / Giulia Iannicelli"
   dark=true
%}

{% capture code_dark_large %}
```liquid
{% raw %}{% include components/image.html
   src="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus Erlangen (Dark)"
   caption="Dark-mode large image block with overlay and fullscreen lightbox enabled."
   copyright="FAU / Giulia Iannicelli"
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark_large %}{% include components/details.html summary="Show code" content=code_dark_large %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark_large %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="9. Dark Mode Scientific Figure (style=&quot;scientific&quot;, dark=true)" level="h3" %}

Demonstrates combining `style="scientific"` with `dark=true` so uncropped scientific plates or architectural elevations sit cleanly on a dark FAU-Blue surface with white caption typography.

{% include components/image.html
   src="/assets/images/Default_FAU_Schloss_blau.webp"
   alt="Schloss Erlangen Facade on Dark Background"
   caption="Figure 3: Scientific figure rendered inside a dark FAU-Blue band."
   copyright="FAU / Archive"
   style="scientific"
   dark=true
%}

{% capture code_dark_scientific %}
```liquid
{% raw %}{% include components/image.html
   src="/assets/images/Default_FAU_Schloss_blau.webp"
   alt="Schloss Erlangen Facade on Dark Background"
   caption="Figure 3: Scientific figure rendered inside a dark FAU-Blue band."
   copyright="FAU / Archive"
   style="scientific"
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark_scientific %}{% include components/details.html summary="Show code" content=code_dark_scientific %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark_scientific %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="10. Dark Mode Image Without Overlay or Caption (dark=true, overlay=false, fullscreen=true)" level="h3" %}

Demonstrates a dark-mode photograph with `overlay=false`, `fullscreen=true`, and no caption or copyright metadata.

{% include components/image.html
   src="/assets/images/hero-fau.webp"
   alt="Schloss Erlangen Main Building (Dark)"
   overlay=false
   fullscreen=true
   dark=true
%}

{% capture code_dark_clean %}
```liquid
{% raw %}{% include components/image.html
   src="/assets/images/hero-fau.webp"
   alt="Schloss Erlangen Main Building (Dark)"
   overlay=false
   fullscreen=true
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark_clean %}{% include components/details.html summary="Show code" content=code_dark_clean %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark_clean %}

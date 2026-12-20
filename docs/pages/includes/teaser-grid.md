---
layout: page
title: "Teaser Grid"
permalink: /includes/teaser-grid/
custom_teaser_items:
  - title: "Department of Computer Science"
    description: "Research groups covering artificial intelligence, embedded systems, computer graphics, and IT security."
    url: "/includes/"
    image: "/assets/images/hero-faculty-tf.webp"
    category: "Faculty of Engineering"
  - title: "Erlangen National High Performance Computing Center"
    description: "Supercomputing infrastructure, parallel algorithms, and performance engineering."
    url: "/includes/"
    image: "/assets/images/hero-portal.webp"
    category: "Research Center"
  - title: "FAU Busan Campus"
    description: "International graduate programs and industry collaboration in South Korea."
    url: "/includes/"
    image: "/assets/images/hero-fau.webp"
    category: "International"
---

{% include components/teaser-grid.html id="docs-grid-primary" items=site.posts variant="post" layout="3m" limit=3 heading_level="h4" %}

{% capture code_primary %}
```liquid
{% raw %}{% include components/teaser-grid.html
   id="docs-grid-primary"
   items=site.posts
   variant="post"
   layout="3m"
   limit=3
   heading_level="h4"
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Teaser Grid** component (`_includes/components/teaser-grid.html`, delegating card rendering to `_includes/components/teaser-item.html`) displays collections of posts, pages, or custom front-matter entries in responsive multi-column grids (`wp-block-fau-elemental-fau-teaser-grid`). It supports all seven official `FAU-Elemental` layouts (`1xl`, `2l`, `3m`, `2s-left`, `2s-right`, `l2s`, `2sl`), localized `post` date badges, category labels, and dark mode (`dark=true`).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: Card thumbnails inside `.teaser-image` span `100%` of the card column width (`~440px` in 3-column `3m` grids, `~640px` in `2l`, wider on `1xl` and featured `l2s`/`2sl` lead tiles, and half-card width in horizontal `2s-left`/`2s-right` cards).
* **Aspect ratio & cropping**: Thumbnails enforce `aspect-ratio: 3/2` with `object-fit: cover`; supply landscape images (`3:2` or `16:9`) via `teaser_image` or `image` (falling back to `site.fau_theme.fallback_image` or `'/assets/images/fallback.jpg'`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/teaser-grid.html`:

{% capture params_teaser_grid %}
**`items`** *(optional)*: Collection or front-matter array of items (defaults to `site.posts`). Each item object supports:
* **`title`**: Card headline rendered inside `<{{ heading_level }} class="clamp-3">` (clamped to 3 lines).
* **`url`**: Destination link URL, processed with `relative_url`.
* **`excerpt`** / **`description`**: Summary text stripped of HTML and clamped to 3 lines (`.excerpt.clamp-3`).
* **`teaser_image`** / **`image`**: Card thumbnail path or URL (falls back to `site.fau_theme.fallback_image` or `'/assets/images/fallback.jpg'`).
* **`date`**: Publication date. When `variant="post"`, renders a visible `.teaser-meta` calendar badge (`DD` + `MON YYYY`, localized for `site.lang == 'de'`). When `variant="page"`, emits a hidden `<time class="date-meta-hidden">` element.
* **`categories`** / **`category`**: Category badge rendered above the title (`item.categories[0]` for `variant="post"`, or `item.category` for any variant).

**`variant`** *(optional)*: Card variant class `<variant>-teaser` (defaults to `'post'`). Common values: `post`, `page`.

**`layout`** *(optional)*: Grid arrangement (defaults to `'3m'`). All seven supported CSS layouts:
* `1xl`: Single full-width horizontal lead card per row (`1×XL`).
* `2l`: 2 equal large columns (`2×L`).
* `3m`: 3 equal medium columns (`3×M`) *(default)*.
* `2s-left`: 2 horizontal small cards with image on the left (`2S BLTR`).
* `2s-right`: 2 horizontal small cards with image on the right (`2S TLBR`).
* `l2s`: Asymmetric magazine pattern — 1 large lead card on the left + 2 stacked small cards on the right (`L+2S`).
* `2sl`: Asymmetric magazine pattern — 2 stacked small cards on the left + 1 large lead card on the right (`2S+L`).

**`limit`** *(optional)*: Maximum number of items to render (`0` renders all items, default `0`).

**`heading_level`** *(optional)*: Heading tag for item titles (`h2`–`h6`, default `'h4'`).

**`id`** *(optional)*: Unique HTML `id` and `data-grid-id` for the `<section>` container (defaults to `'fau-teaser-grid-main'`). Use distinct `id` values when placing multiple grids on the same page.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the grid list in `<div class="wp-block-group is-style-dark">` and applies `.dark-theme` to each card's `.teaser-content-wrapper`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_teaser_grid %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Full-Width Lead Row & Two-Column Large Grid (layout=&quot;1xl&quot;, layout=&quot;2l&quot;)" level="h3" %}

Demonstrates `layout="1xl"` for a single full-width horizontal feature card followed by `layout="2l"` for two large equal columns.

{% include components/teaser-grid.html id="docs-grid-1xl" items=site.posts variant="post" layout="1xl" limit=1 heading_level="h3" %}

<div style="margin-block-start: var(--Spacing-6x);"></div>

{% include components/teaser-grid.html id="docs-grid-2l" items=site.posts variant="post" layout="2l" limit=2 heading_level="h4" %}

{% capture code_1xl_2l %}
```liquid
{% raw %}{% include components/teaser-grid.html
   id="docs-grid-1xl"
   items=site.posts
   variant="post"
   layout="1xl"
   limit=1
   heading_level="h3"
%}

{% include components/teaser-grid.html
   id="docs-grid-2l"
   items=site.posts
   variant="post"
   layout="2l"
   limit=2
   heading_level="h4"
%}{% endraw %}
```
{% endcapture %}
{% capture details_1xl_2l %}{% include components/details.html summary="Show code" content=code_1xl_2l %}{% endcapture %}
{% include elements/alert.html style="example" content=details_1xl_2l %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Asymmetric Magazine Grid — Large Left, Two Small Right (layout=&quot;l2s&quot;)" level="h3" %}

Demonstrates `layout="l2s"`, grouping items into sets of 3 where the first card spans large alongside two stacked smaller cards.

{% include components/teaser-grid.html id="docs-grid-l2s" items=site.posts variant="post" layout="l2s" limit=6 heading_level="h4" %}

{% capture code_l2s %}
```liquid
{% raw %}{% include components/teaser-grid.html
   id="docs-grid-l2s"
   items=site.posts
   variant="post"
   layout="l2s"
   limit=6
   heading_level="h4"
%}{% endraw %}
```
{% endcapture %}
{% capture details_l2s %}{% include components/details.html summary="Show code" content=code_l2s %}{% endcapture %}
{% include elements/alert.html style="example" content=details_l2s %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Asymmetric Magazine Grid — Two Small Left, Large Right (layout=&quot;2sl&quot;, variant=&quot;page&quot;)" level="h3" %}

Demonstrates `layout="2sl"` paired with `variant="page"` (which omits the `.teaser-meta` date badge on thumbnails).

{% include components/teaser-grid.html id="docs-grid-2sl" items=site.posts variant="page" layout="2sl" limit=6 heading_level="h4" %}

{% capture code_2sl %}
```liquid
{% raw %}{% include components/teaser-grid.html
   id="docs-grid-2sl"
   items=site.posts
   variant="page"
   layout="2sl"
   limit=6
   heading_level="h4"
%}{% endraw %}
```
{% endcapture %}
{% capture details_2sl %}{% include components/details.html summary="Show code" content=code_2sl %}{% endcapture %}
{% include elements/alert.html style="example" content=details_2sl %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="4. Two-Column Horizontal Split — Image Left & Custom Items (layout=&quot;2s-left&quot;)" level="h3" %}

Demonstrates passing a custom YAML `items` array with `layout="2s-left"` and `variant="page"`.

{% include components/teaser-grid.html id="docs-grid-2s-left" items=page.custom_teaser_items variant="page" layout="2s-left" heading_level="h3" %}

{% capture code_2s_left %}
```yaml
---
custom_teaser_items:
  - title: "Department of Computer Science"
    description: "Research groups covering AI, embedded systems, and IT security."
    url: "/includes/"
    image: "/assets/images/hero-faculty-tf.webp"
    category: "Faculty of Engineering"
  - title: "Erlangen National High Performance Computing Center"
    description: "Supercomputing infrastructure and parallel algorithms."
    url: "/includes/"
    image: "/assets/images/hero-portal.webp"
    category: "Research Center"
---
```

```liquid
{% raw %}{% include components/teaser-grid.html
   id="docs-grid-2s-left"
   items=page.custom_teaser_items
   variant="page"
   layout="2s-left"
   heading_level="h3"
%}{% endraw %}
```
{% endcapture %}
{% capture details_2s_left %}{% include components/details.html summary="Show code" content=code_2s_left %}{% endcapture %}
{% include elements/alert.html style="example" content=details_2s_left %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="5. Two-Column Horizontal Split — Image Right (layout=&quot;2s-right&quot;)" level="h3" %}

Demonstrates `layout="2s-right"`, which mirrors the horizontal split so thumbnails sit on the right side of each card.

{% include components/teaser-grid.html id="docs-grid-2s-right" items=site.posts variant="post" layout="2s-right" limit=2 heading_level="h4" %}

{% capture code_2s_right %}
```liquid
{% raw %}{% include components/teaser-grid.html
   id="docs-grid-2s-right"
   items=site.posts
   variant="post"
   layout="2s-right"
   limit=2
   heading_level="h4"
%}{% endraw %}
```
{% endcapture %}
{% capture details_2s_right %}{% include components/details.html summary="Show code" content=code_2s_right %}{% endcapture %}
{% include elements/alert.html style="example" content=details_2s_right %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="6. Dark Mode Grid (dark=true)" level="h3" %}

Demonstrates `dark=true`, which wraps the grid in `.is-style-dark` and adds `.dark-theme` to each card's content wrapper.

{% include components/teaser-grid.html id="docs-grid-dark" items=site.posts variant="post" layout="3m" limit=3 heading_level="h4" dark=true %}

{% capture code_dark %}
```liquid
{% raw %}{% include components/teaser-grid.html
   id="docs-grid-dark"
   items=site.posts
   variant="post"
   layout="3m"
   limit=3
   heading_level="h4"
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

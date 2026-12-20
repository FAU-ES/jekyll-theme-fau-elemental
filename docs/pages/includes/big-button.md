---
layout: page
title: "Big Button"
permalink: /includes/big-button/
button_one:
  - title: "Single Big Button"
    excerpt: "Full-width callout card with title, excerpt, and animated arrow."
    url: "/includes/"
buttons_two:
  - title: "Configuration Guide"
    excerpt: "Set up _config.yml, navigation menus, and faculty colors."
    url: "/configuration/site-configuration/"
  - title: "Legal Templates"
    excerpt: "Configure Imprint, Privacy, and Accessibility pages."
    url: "/configuration/legal-configuration/"
buttons_three:
  - title: "Degree Programs"
    excerpt: "Explore Bachelor's and Master's programs across all five faculties."
    url: "/includes/"
  - title: "Research Centers"
    excerpt: "Discover interdisciplinary clusters and collaborative research."
    url: "/includes/"
  - title: "Campus & Life"
    excerpt: "Student services, libraries, housing, and international support."
    url: "/includes/"
buttons_three_colored:
  - title: "Faculty of Business, Economics, and Law"
    excerpt: "Applies per-item faculty_color=\"rw\" accent."
    url: "/includes/"
    faculty_color: "rw"
  - title: "Faculty of Sciences"
    excerpt: "Applies per-item faculty_color=\"nat\" accent."
    url: "/includes/"
    faculty_color: "nat"
  - title: "Faculty of Humanities, Social Sciences, and Theology"
    excerpt: "Applies per-item faculty_color=\"phil\" accent."
    url: "/includes/"
    faculty_color: "phil"
buttons_four:
  - title: "Winter Semester"
    excerpt: "Application deadline: July 15."
    url: "#winter"
  - title: "Summer Semester"
    excerpt: "Application deadline: January 15."
    url: "#summer"
  - title: "Exchange Students"
    excerpt: "ERASMUS+ and bilateral nominations."
    url: "#exchange"
  - title: "Doctoral Candidates"
    excerpt: "Graduate school admission guidelines."
    url: "#doctoral"
---

{% include components/big-button.html items=page.buttons_three size="large" variant="filled" %}

{% capture code_primary %}
```yaml
---
buttons_three:
  - title: "Degree Programs"
    excerpt: "Explore Bachelor's and Master's programs across all five faculties."
    url: "/includes/"
  - title: "Research Centers"
    excerpt: "Discover interdisciplinary clusters and collaborative research."
    url: "/includes/"
  - title: "Campus & Life"
    excerpt: "Student services, libraries, housing, and international support."
    url: "/includes/"
---
```

```liquid
{% raw %}{% include components/big-button.html
   items=page.buttons_three
   size="large"
   variant="filled"
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Big Button** component (`_includes/components/big-button.html`) renders a responsive grid of prominent navigation cards (`fau-big-button-teaser-group`) with a bold title, optional truncated excerpt (`80` characters max), and animated arrow indicator. It adapts automatically to 1–4+ items, supports `large` and `small` sizing, `filled` and `outline` surface styles, dark mode (`dark=true`), and university or faculty color schemes.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/big-button.html`:

{% capture params_big_button %}
**`items`** *(required)*: Array of button objects defined in page front matter or a `_data` file. Each item supports:

* **`title`** *(required)*: Primary button headline rendered inside `<p class="big-button-title">`.
* **`url`** *(required)*: Target link URL, processed with `relative_url` (alias: `link`).
* **`excerpt`** *(optional)*: Supporting description text, stripped of HTML and truncated to `80` characters (alias: `description`).
* **`faculty_color`** *(optional)*: Per-item faculty accent modifier (`phil`, `rw`, `med`, `nat`, `tf`, or `default`). Overrides `faculty_type` and `site.fau_theme.faculty` unless `force_fau_colors=true`.

**`size`** *(optional)*: Card height and padding preset (defaults to `'small'`). Supported CSS values: `small`, `large`.

**`variant`** *(optional)*: Surface style preset (defaults to `'filled'`). Supported CSS values: `filled`, `outline`.

**`faculty_type`** *(optional)*: Default faculty accent applied to all items when `site.fau_theme.website_type` is `'faculty'` or `'chair'` (defaults to `site.fau_theme.faculty` or `'tf'`). Supported values: `phil`, `rw`, `med`, `nat`, `tf`.

**`force_fau_colors`** *(optional)*: Boolean (`true` / `false`, default `false`). Ignores `faculty_type`, `site.fau_theme.faculty`, and per-item `faculty_color` so all buttons render in central FAU-Blue.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the component in `<div class="wp-block-group is-style-dark">` and adds `.fau-big-button-teaser-group--dark`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_big_button %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Single Full-Width Big Button (1 Item)" level="h3" %}

Demonstrates passing a single-item array (`button_one`), which expands across the container width.

{% include components/big-button.html items=page.button_one size="large" variant="filled" %}

{% capture code_one %}
```yaml
---
button_one:
  - title: "Single Big Button"
    excerpt: "Full-width callout card with title, excerpt, and animated arrow."
    url: "/includes/"
---
```

```liquid
{% raw %}{% include components/big-button.html
   items=page.button_one
   size="large"
   variant="filled"
%}{% endraw %}
```
{% endcapture %}
{% capture details_one %}{% include components/details.html summary="Show code" content=code_one %}{% endcapture %}
{% include elements/alert.html style="example" content=details_one %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Central FAU Colors Override (force_fau_colors=true)" level="h3" %}

Demonstrates `force_fau_colors=true`, which suppresses chair/faculty color inheritance and renders all buttons in central FAU-Blue.

{% include components/big-button.html items=page.buttons_three size="large" variant="filled" force_fau_colors=true %}

{% capture code_force_fau %}
```liquid
{% raw %}{% include components/big-button.html
   items=page.buttons_three
   size="large"
   variant="filled"
   force_fau_colors=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_force_fau %}{% include components/details.html summary="Show code" content=code_force_fau %}{% endcapture %}
{% include elements/alert.html style="example" content=details_force_fau %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Uniform Faculty Accent Override (faculty_type=&quot;med&quot;)" level="h3" %}

Demonstrates `faculty_type="med"` to apply the Faculty of Medicine color accent across all buttons in the group.

{% include components/big-button.html items=page.buttons_three size="large" variant="filled" faculty_type="med" %}

{% capture code_faculty_type %}
```liquid
{% raw %}{% include components/big-button.html
   items=page.buttons_three
   size="large"
   variant="filled"
   faculty_type="med"
%}{% endraw %}
```
{% endcapture %}
{% capture details_faculty_type %}{% include components/details.html summary="Show code" content=code_faculty_type %}{% endcapture %}
{% include elements/alert.html style="example" content=details_faculty_type %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="4. Mixed Per-Item Faculty Colors (item.faculty_color)" level="h3" %}

Demonstrates setting `faculty_color` individually on each item (`rw`, `nat`, `phil`) to mix faculty accents within one button group.

{% include components/big-button.html items=page.buttons_three_colored size="large" variant="filled" %}

{% capture code_mixed %}
```yaml
---
buttons_three_colored:
  - title: "Faculty of Business, Economics, and Law"
    excerpt: "Applies per-item faculty_color=\"rw\" accent."
    url: "/includes/"
    faculty_color: "rw"
  - title: "Faculty of Sciences"
    excerpt: "Applies per-item faculty_color=\"nat\" accent."
    url: "/includes/"
    faculty_color: "nat"
  - title: "Faculty of Humanities, Social Sciences, and Theology"
    excerpt: "Applies per-item faculty_color=\"phil\" accent."
    url: "/includes/"
    faculty_color: "phil"
---
```

```liquid
{% raw %}{% include components/big-button.html
   items=page.buttons_three_colored
   size="large"
   variant="filled"
%}{% endraw %}
```
{% endcapture %}
{% capture details_mixed %}{% include components/details.html summary="Show code" content=code_mixed %}{% endcapture %}
{% include elements/alert.html style="example" content=details_mixed %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="5. Two-Column Outline Variant (2 Items, variant=&quot;outline&quot;)" level="h3" %}

Demonstrates `variant="outline"` with a two-item array (`buttons_two`).

{% include components/big-button.html items=page.buttons_two size="large" variant="outline" %}

{% capture code_two_outline %}
```yaml
---
buttons_two:
  - title: "Configuration Guide"
    excerpt: "Set up _config.yml, navigation menus, and faculty colors."
    url: "/configuration/site-configuration/"
  - title: "Legal Templates"
    excerpt: "Configure Imprint, Privacy, and Accessibility pages."
    url: "/configuration/legal-configuration/"
---
```

```liquid
{% raw %}{% include components/big-button.html
   items=page.buttons_two
   size="large"
   variant="outline"
%}{% endraw %}
```
{% endcapture %}
{% capture details_two_outline %}{% include components/details.html summary="Show code" content=code_two_outline %}{% endcapture %}
{% include elements/alert.html style="example" content=details_two_outline %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="6. Compact Four-Item Grid (4 Items, size=&quot;small&quot;)" level="h3" %}

Demonstrates `size="small"` with a four-item array (`buttons_four`).

{% include components/big-button.html items=page.buttons_four size="small" variant="filled" %}

{% capture code_four_small %}
```yaml
---
buttons_four:
  - title: "Winter Semester"
    excerpt: "Application deadline: July 15."
    url: "#winter"
  - title: "Summer Semester"
    excerpt: "Application deadline: January 15."
    url: "#summer"
  - title: "Exchange Students"
    excerpt: "ERASMUS+ and bilateral nominations."
    url: "#exchange"
  - title: "Doctoral Candidates"
    excerpt: "Graduate school admission guidelines."
    url: "#doctoral"
---
```

```liquid
{% raw %}{% include components/big-button.html
   items=page.buttons_four
   size="small"
   variant="filled"
%}{% endraw %}
```
{% endcapture %}
{% capture details_four_small %}{% include components/details.html summary="Show code" content=code_four_small %}{% endcapture %}
{% include elements/alert.html style="example" content=details_four_small %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="7. Dark Mode Outline Variant (dark=true, size=&quot;small&quot;, variant=&quot;outline&quot;)" level="h3" %}

Demonstrates `dark=true` combined with `size="small"` and `variant="outline"`.

{% include components/big-button.html items=page.buttons_three size="small" variant="outline" dark=true %}

{% capture code_dark %}
```liquid
{% raw %}{% include components/big-button.html
   items=page.buttons_three
   size="small"
   variant="outline"
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


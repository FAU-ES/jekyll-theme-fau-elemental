---
layout: page
title: "Big Buttons Faculties"
permalink: /includes/big-buttons-faculties/
custom_faculty_items:
  - title: "Faculty of Engineering"
    excerpt: "Departments of Computer Science, Electrical, Mechanical, and Chemical Engineering."
    url: "/includes/"
    faculty_color: "tf"
  - title: "Faculty of Sciences"
    excerpt: "Mathematics, Physics, Chemistry, Biology, and Geography."
    url: "/includes/"
    faculty_color: "nat"
---

{% include components/big-buttons-faculties.html heading="Five Faculties, One University" description="Explore research and teaching across FAU's five faculties, each styled with its official faculty accent." %}

{% capture code_primary %}
```liquid
{% raw %}{% include components/big-buttons-faculties.html
   heading="Five Faculties, One University"
   description="Explore research and teaching across FAU's five faculties."
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Big Buttons Faculties** component (`_includes/components/big-buttons-faculties.html`) renders a complete faculty showcase section (`wp-block-group big-buttons-faculties`) featuring a meta-headline, optional `<h2>` heading and introductory paragraph, and the five official FAU faculty big buttons (`phil`, `rw`, `med`, `nat`, `tf`) localized automatically via `site.lang` (`de` vs. `en`). Alternatively, a custom `items` list can be passed to delegate rendering to `components/big-button.html`.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/big-buttons-faculties.html`:

{% capture params_faculties %}
**`meta_headline`** *(optional)*: Overline label rendered via `components/meta-headline.html` (defaults to `'Fakultäten'` when `site.lang == 'de'`, otherwise `'Faculties'`). Pass `meta_headline=""` to hide.

**`heading`** *(optional)*: Main section heading rendered inside `<h2 class="wp-block-heading">`.

**`description`** *(optional)*: Introductory paragraph rendered below `heading` (alias: `text`).

**`items`** *(optional)*: Custom array of button objects passed directly to `components/big-button.html`. When omitted, all five FAU faculties (`phil`, `rw`, `med`, `nat`, `tf`) are rendered automatically.

**`size`** *(optional)*: Button size preset passed to `fau-big-button-teaser-group` (defaults to `'large'`). Supported values: `large`, `small`.

**`variant`** *(optional)*: Button surface variant (defaults to `'filled'`). Supported values: `filled`, `outline`.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the section in `<div class="wp-block-group is-style-dark">`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_faculties %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Small Outline Variant Without Meta-Headline (size=&quot;small&quot;, variant=&quot;outline&quot;, meta_headline=&quot;&quot;)" level="h3" %}

Demonstrates `size="small"`, `variant="outline"`, and suppressing the default meta-headline with `meta_headline=""`.

{% include components/big-buttons-faculties.html meta_headline="" heading="Quick Faculty Links" size="small" variant="outline" %}

{% capture code_small_outline %}
```liquid
{% raw %}{% include components/big-buttons-faculties.html
   meta_headline=""
   heading="Quick Faculty Links"
   size="small"
   variant="outline"
%}{% endraw %}
```
{% endcapture %}
{% capture details_small_outline %}{% include components/details.html summary="Show code" content=code_small_outline %}{% endcapture %}
{% include elements/alert.html style="example" content=details_small_outline %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Custom Faculty Subset With Excerpts (items)" level="h3" %}

Demonstrates passing a custom `items` array with `excerpt` descriptions to showcase a subset of faculties.

{% include components/big-buttons-faculties.html meta_headline="Partner Faculties" heading="Joint Degree Programs" items=page.custom_faculty_items size="large" variant="filled" %}

{% capture code_custom_items %}
```yaml
---
custom_faculty_items:
  - title: "Faculty of Engineering"
    excerpt: "Departments of Computer Science, Electrical, Mechanical, and Chemical Engineering."
    url: "/includes/"
    faculty_color: "tf"
  - title: "Faculty of Sciences"
    excerpt: "Mathematics, Physics, Chemistry, Biology, and Geography."
    url: "/includes/"
    faculty_color: "nat"
---
```

```liquid
{% raw %}{% include components/big-buttons-faculties.html
   meta_headline="Partner Faculties"
   heading="Joint Degree Programs"
   items=page.custom_faculty_items
   size="large"
   variant="filled"
%}{% endraw %}
```
{% endcapture %}
{% capture details_custom_items %}{% include components/details.html summary="Show code" content=code_custom_items %}{% endcapture %}
{% include elements/alert.html style="example" content=details_custom_items %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Dark Mode Showcase (dark=true)" level="h3" %}

Demonstrates `dark=true` for dark FAU-Blue landing page sections.

{% include components/big-buttons-faculties.html dark=true heading="Faculties at FAU" description="Rendered inside a dark FAU-Blue surface wrapper." %}

{% capture code_dark %}
```liquid
{% raw %}{% include components/big-buttons-faculties.html
   dark=true
   heading="Faculties at FAU"
   description="Rendered inside a dark FAU-Blue surface wrapper."
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


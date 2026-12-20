---
layout: page
title: "Alert"
permalink: /includes/alert/
---

{% include elements/alert.html style="info" content="**Information:** Examination registration for the Winter Semester closes on **December 15** via Campo." %}

{% capture code_primary %}
```liquid
{% raw %}{% include elements/alert.html
   style="info"
   content="**Information:** Examination registration closes on **December 15**."
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Alert** component (`_includes/elements/alert.html`) displays prominent callout banners for status messages, warnings, confirmations, or dashed code/example frames. It originates from the WordPress plugin **rrze-elements-blocks** (`alert clearfix clear alert-<style>`) and renders its `content` through Jekyll's `markdownify` filter.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/alert.html`:

{% capture params_alert %}
**`content`** *(required)*: Markdown or HTML body text rendered inside the alert box (alias: `text`).

**`style`** *(optional)*: Visual style variant (defaults to `'default'`). Supported CSS values:
* `default`: Neutral FAU gray/blue surface (`#e9edf2`). Supports custom `color`, `border_color`, `text_color`, and `light_text`.
* `info`: Informational blue callout (`.alert-info`).
* `success`: Positive confirmation green callout (`.alert-success`).
* `warning`: Cautionary amber/yellow callout (`.alert-warning`).
* `danger`: Critical error/alert red callout (`.alert-danger`).
* `example`: Dashed frame with an `EXAMPLE` corner badge (`.alert-example`).

**`title`** *(optional)*: Sets the HTML `title` attribute on the container and automatically forces `style="example"` when non-empty.

**`color`** *(optional)*: Custom CSS background color (e.g., `"#04316a"`) applied only when `style="default"`.

**`border_color`** *(optional)*: Custom CSS border color (`1px solid <border_color>`) applied only when `style="default"` (alias: `borderColor`).

**`text_color`** *(optional)*: Custom CSS text color applied when `style="default"` and `color` is set (alias: `textColor`). Setting `#fff` or `#ffffff` also adds `.font-light`.

**`light_text`** *(optional)*: Boolean (`true` / `false`, default `false`). When `style="default"` and `color` is set without `text_color`, sets text color to `#ffffff` and adds `.font-light` instead of defaulting to `#000000`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_alert %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Default Alert (style=&quot;default&quot;)" level="h3" %}

Demonstrates the neutral `style="default"` alert box.

{% include elements/alert.html style="default" content="**Default Notice:** General announcements use `style=\"default\"`." %}

{% capture code_default %}
```liquid
{% raw %}{% include elements/alert.html
   style="default"
   content="**Default Notice:** General announcements use `style=\"default\"`."
%}{% endraw %}
```
{% endcapture %}
{% capture details_default %}{% include components/details.html summary="Show code" content=code_default %}{% endcapture %}
{% include elements/alert.html style="example" content=details_default %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Success Alert (style=&quot;success&quot;)" level="h3" %}

Demonstrates `style="success"` for positive confirmations and completed actions.

{% include elements/alert.html style="success" content="**Success:** Your module registration has been saved." %}

{% capture code_success %}
```liquid
{% raw %}{% include elements/alert.html
   style="success"
   content="**Success:** Your module registration has been saved."
%}{% endraw %}
```
{% endcapture %}
{% capture details_success %}{% include components/details.html summary="Show code" content=code_success %}{% endcapture %}
{% include elements/alert.html style="example" content=details_success %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Warning Alert (style=&quot;warning&quot;)" level="h3" %}

Demonstrates `style="warning"` for deadlines and cautionary notices.

{% include elements/alert.html style="warning" content="**Warning:** Please submit missing documents before the deadline." %}

{% capture code_warning %}
```liquid
{% raw %}{% include elements/alert.html
   style="warning"
   content="**Warning:** Please submit missing documents before the deadline."
%}{% endraw %}
```
{% endcapture %}
{% capture details_warning %}{% include components/details.html summary="Show code" content=code_warning %}{% endcapture %}
{% include elements/alert.html style="example" content=details_warning %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="4. Danger Alert (style=&quot;danger&quot;)" level="h3" %}

Demonstrates `style="danger"` for critical errors or urgent restrictions.

{% include elements/alert.html style="danger" content="**Error:** Enrollment is closed for this seminar." %}

{% capture code_danger %}
```liquid
{% raw %}{% include elements/alert.html
   style="danger"
   content="**Error:** Enrollment is closed for this seminar."
%}{% endraw %}
```
{% endcapture %}
{% capture details_danger %}{% include components/details.html summary="Show code" content=code_danger %}{% endcapture %}
{% include elements/alert.html style="example" content=details_danger %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="5. Example Style Alert (style=&quot;example&quot; and title)" level="h3" %}

Demonstrates `style="example"`, which renders a dashed border with the `EXAMPLE` badge (also triggered automatically whenever `title` is set).

{% include elements/alert.html style="example" title="Sample Configuration Snippet" content="**Example Box:** Used throughout this handbook to frame sample snippets and rendered previews." %}

{% capture code_example_style %}
```liquid
{% raw %}{% include elements/alert.html
   style="example"
   title="Sample Configuration Snippet"
   content="**Example Box:** Used to frame sample snippets and rendered previews."
%}{% endraw %}
```
{% endcapture %}
{% capture details_example_style %}{% include components/details.html summary="Show code" content=code_example_style %}{% endcapture %}
{% include elements/alert.html style="example" content=details_example_style %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="6. Custom Background & Light Text (color, light_text=true)" level="h3" %}

Demonstrates setting `color="#04316a"` with `light_text=true` on `style="default"`, which sets `color:#ffffff` and adds `.font-light` automatically.

{% include elements/alert.html style="default" color="#04316a" light_text=true content="**Custom Dark Background:** Uses `color=\"#04316a\"` and `light_text=true`." %}

{% capture code_light_text %}
```liquid
{% raw %}{% include elements/alert.html
   style="default"
   color="#04316a"
   light_text=true
   content="**Custom Dark Background:** Uses `color=\"#04316a\"` and `light_text=true`."
%}{% endraw %}
```
{% endcapture %}
{% capture details_light_text %}{% include components/details.html summary="Show code" content=code_light_text %}{% endcapture %}
{% include elements/alert.html style="example" content=details_light_text %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="7. Custom Background, Border & Explicit Text Color (color, border_color, text_color)" level="h3" %}

Demonstrates setting `color="#f3eedf"`, `border_color="#963b2f"`, and `text_color="#963b2f"` on `style="default"`.

{% include elements/alert.html style="default" color="#f3eedf" border_color="#963b2f" text_color="#963b2f" content="**Custom Faculty Palette:** Uses `color=\"#f3eedf\"`, `border_color=\"#963b2f\"`, and `text_color=\"#963b2f\"`." %}

{% capture code_text_color %}
```liquid
{% raw %}{% include elements/alert.html
   style="default"
   color="#f3eedf"
   border_color="#963b2f"
   text_color="#963b2f"
   content="**Custom Faculty Palette:** Uses `color`, `border_color`, and `text_color`."
%}{% endraw %}
```
{% endcapture %}
{% capture details_text_color %}{% include components/details.html summary="Show code" content=code_text_color %}{% endcapture %}
{% include elements/alert.html style="example" content=details_text_color %}

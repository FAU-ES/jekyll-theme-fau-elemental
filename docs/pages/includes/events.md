---
layout: page
title: "Events List"
permalink: /includes/events/
---

{% include events/events.html
   display="teaser"
   number=5
   page_link="/layouts/archive-event/"
   page_link_label="Show All Events"
%}

{% capture code_primary %}
~~~liquid
{% raw %}{% include events/events.html
   display="teaser"
   number=5
   page_link="/events/"
   page_link_label="Show All Events"
%}{% endraw %}
~~~
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Events List** component (`_includes/events/events.html`) renders chronological event feeds from Jekyll's `site.events` collection inside `<div class="rrze-calendar">`. It supports two visual display modes—**teaser** (`display="teaser"`, default, featuring square day/month calendar badges, time range, event link, and venue location) and **compact list** (`display="list"`, rendering `.events-list-short` with inline calendar/clock icons)—along with filtering by `featured`, `category`, and `tag`, Schema.org `Event` microdata, an optional archive CTA button (`page_link`), and full-bleed dark FAU-Blue sections (`dark=true`). It originates from the WordPress plugin **RRZE Calendar** (`[events]`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/events/events.html`:

{% capture params_events %}
**Display & Layout Options:**
* **`display`** *(optional)*: Rendering mode (`"teaser"` default with `.events-list` day/month badges, or `"list"` with compact `.events-list-short`; alias: `layout`).
* **`number`** *(optional)*: Maximum number of upcoming events to render (integer, defaults to `10`; alias: `count`).
* **`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps `.rrze-calendar` in `<div class="wp-block-group alignfull is-style-dark">` for dark FAU-Blue sections.

**Collection Filters (`site.events`):**
* **`featured`** *(optional)*: Boolean (`true` / `false`). When `true`, filters `site.events` to entries with `featured: true` in front matter.
* **`category`** *(optional)*: Filters `site.events` to events whose `categories` array contains the given string.
* **`tag`** *(optional)*: Filters `site.events` to events whose `tags` array contains the given string.

**Footer Call-to-Action:**
* **`page_link`** *(optional)*: Destination URL for a tertiary arrow button below the list (processed with `relative_url`).
* **`page_link_label`** *(optional)*: Button label when `page_link` is set (defaults to `"Show All Events"`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_events %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Compact Event List (display=&quot;list&quot;)" level="h3" %}

Demonstrates `display="list"` (`.events-list-short`), suited for narrow columns, sidebars, or dense event schedules.

{% include events/events.html
   display="list"
   number=5
%}

{% capture code_list %}
~~~liquid
{% raw %}{% include events/events.html
   display="list"
   number=5
%}{% endraw %}
~~~
{% endcapture %}
{% capture details_list %}{% include components/details.html summary="Show code" content=code_list %}{% endcapture %}
{% include elements/alert.html style="example" content=details_list %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Featured Events on Dark Background (featured=true, dark=true)" level="h3" %}

Demonstrates filtering to `featured: true` events inside a full-bleed dark FAU-Blue band (`dark=true`).

{% include events/events.html
   display="teaser"
   featured=true
   dark=true
%}

{% capture code_dark %}
~~~liquid
{% raw %}{% include events/events.html
   display="teaser"
   featured=true
   dark=true
%}{% endraw %}
~~~
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Filtering by Category (category)" level="h3" %}

Demonstrates filtering `site.events` by a specific event category name (`category="Maintenance"`).

{% include events/events.html
   display="teaser"
   category="Maintenance"
   number=3
%}

{% capture code_category %}
~~~liquid
{% raw %}{% include events/events.html
   display="teaser"
   category="Maintenance"
   number=3
%}{% endraw %}
~~~
{% endcapture %}
{% capture details_category %}{% include components/details.html summary="Show code" content=code_category %}{% endcapture %}
{% include elements/alert.html style="example" content=details_category %}


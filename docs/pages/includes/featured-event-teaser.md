---
layout: page
title: "Featured Event Teaser"
permalink: /includes/featured-event-teaser/
---

{% include components/featured-event-teaser.html title="FAU Winter Symposium on Distributed Systems 2026" description="Keynote talks, live architecture demonstrations, and poster sessions at the Südgelände campus in Erlangen." date="2026-12-18" button_text="View symposium details" url="/includes/" image="/assets/images/hero-portal.webp" image_alt="Symposium auditorium" %}

{% capture code_primary %}
```liquid
{% raw %}{% include components/featured-event-teaser.html
   title="FAU Winter Symposium on Distributed Systems 2026"
   description="Keynote talks, live architecture demonstrations, and poster sessions."
   date="2026-12-18"
   button_text="View symposium details"
   url="/includes/"
   image="/assets/images/hero-portal.webp"
   image_alt="Symposium auditorium"
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Featured Event Teaser** component (`_includes/components/featured-event-teaser.html`) highlights a single upcoming event (`wp-block-fau-elemental-featured-event-teaser`) with a two-column split layout: event title, description, and action button on the left (`.content-left`), paired with a localized calendar date badge (`<time>`) and event photograph on the right (`.content-right`). Month abbreviations localize automatically via `site.lang` (`Mär`, `Mai`, `Okt`, `Dez` in German vs. English `%b`).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: Inside `.content-right`, `.featured-event-image` sits alongside or beneath the `<time>` badge depending on viewport width and scales to fill the right column.
* **Aspect ratio & cropping**: Images are cropped with `object-fit: cover`; use landscape photographs (`4:3` or `16:9`) so key details are not clipped.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/featured-event-teaser.html`:

{% capture params_featured_event %}
**`title`** *(optional)*: Event title rendered inside `<h2>`.

**`description`** *(optional)*: Event summary paragraph rendered inside `<p>`.

**`date`** *(optional)*: ISO date string (`YYYY-MM-DD`, e.g., `"2026-12-18"`). Formatted into `<span class="date-day">` (`%-d`) and `<span class="date-month-year">` (`%b %Y`, localized for `site.lang == 'de'`) inside `<time datetime="...">`.

**`url`** *(optional)*: Destination link URL, processed with `relative_url`. When non-empty, renders the `.wp-block-button__link` action button.

**`button_text`** *(optional)*: Label for the action button (defaults to `'More details'`).

**`image`** *(optional)*: Path or URL to the event photograph rendered inside `.featured-event-image`, processed with `relative_url`.

**`image_alt`** *(optional)*: Accessible `alt` text for `image` (defaults to `title`).

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the teaser in `<div class="wp-block-group is-style-dark">` and applies `max-width: var(--wide-max-width)`.
{% endcapture %}
{% include elements/alert.html style="info" content=params_featured_event %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Minimal Event Teaser Without Image & Default Button Label (image omitted)" level="h3" %}

Demonstrates omitting `image` and `button_text` (falling back to `'More details'`) for a compact text-and-date event announcement.

{% include components/featured-event-teaser.html title="Inaugural Lecture: Trustworthy Autonomous Systems" description="Open faculty colloquium followed by a reception in the Felix-Klein-Gebäude." date="2026-05-14" url="/includes/" %}

{% capture code_minimal %}
```liquid
{% raw %}{% include components/featured-event-teaser.html
   title="Inaugural Lecture: Trustworthy Autonomous Systems"
   description="Open faculty colloquium followed by a reception."
   date="2026-05-14"
   url="/includes/"
%}{% endraw %}
```
{% endcapture %}
{% capture details_minimal %}{% include components/details.html summary="Show code" content=code_minimal %}{% endcapture %}
{% include elements/alert.html style="example" content=details_minimal %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Dark Mode Variant (dark=true)" level="h3" %}

Demonstrates `dark=true` for dark FAU-Blue landing page sections.

{% include components/featured-event-teaser.html title="FAU Night of Science 2026" description="Hands-on lab tours, public lectures, and interactive experiments across Erlangen and Nuremberg." date="2026-10-24" button_text="Register Now" url="/includes/" image="/assets/images/hero-fau.webp" dark=true %}

{% capture code_dark %}
```liquid
{% raw %}{% include components/featured-event-teaser.html
   title="FAU Night of Science 2026"
   description="Hands-on lab tours, public lectures, and interactive experiments."
   date="2026-10-24"
   button_text="Register Now"
   url="/includes/"
   image="/assets/images/hero-fau.webp"
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


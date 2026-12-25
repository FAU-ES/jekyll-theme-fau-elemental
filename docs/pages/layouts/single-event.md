---
layout: single-event
title: "Single Event Layout"
permalink: /layouts/single-event/
start: 2027-01-18 14:00:00 +0100
end: 2027-01-18 16:30:00 +0100
all_day: false
location: "Hörsaal H11, Cauerstraße 11, 91058 Erlangen"
vc_url: "https://zoom.us"
prices: "Free admission (registration required)"
registration_url: "https://fau.eu"
categories:
  - "Colloquium"
  - "Computer Science"
image: "/assets/images/hero-faculty-tf.webp"
image_alt: "Lecture Hall at Südgelände"
image_caption: "Südgelände Lecture Hall Complex"
schedule:
  - start: 2027-01-18 14:00:00 +0100
    end: 2027-01-18 16:30:00 +0100
  - start: 2027-02-01 14:00:00 +0100
    end: 2027-02-01 16:30:00 +0100
---


{% include components/meta-headline.html
   text="The page content starts here"
%}

This page itself is rendered with **`layout: single-event`** (`_layouts/single-event.html`), modelled after the WordPress **RRZE Calendar** single-event view (`single-calendar_event`). It displays formatted date, time, and location badges, a collapsible list of recurring occurrences (`schedule`), a floated thumbnail image, an interactive client-side **Add to calendar** (`.ics`) download button, and a structured `<aside class="rrze-event-details">` sidebar.

## Front-Matter Configuration

```yaml
---
layout: single-event
title: "Winter Colloquium: Trustworthy AI Systems"
start: 2027-01-18 14:00:00 +0100
end: 2027-01-18 16:30:00 +0100
all_day: false
location: "Hörsaal H11, Cauerstraße 11, 91058 Erlangen"
vc_url: "https://zoom.us"
prices: "Free admission"
registration_url: "https://fau.eu"
categories:
  - "Colloquium"
image: "/assets/images/hero-faculty-tf.webp"
image_alt: "Lecture Hall at Südgelände"
image_caption: "Südgelände Lecture Hall Complex"
schedule:
  - start: 2027-01-18 14:00:00 +0100
    end: 2027-01-18 16:30:00 +0100
  - start: 2027-02-01 14:00:00 +0100
    end: 2027-02-01 16:30:00 +0100
---
```

## Front-Matter YAML Keys

Keys supported in the front matter of event pages using `layout: single-event`:

{% capture params_single_event %}
* **`layout`** *(required)*: Must be `"single-event"` (adds `single-calendar_event` to `<body>`).
* **`title`** *(required)*: Event title inside `<h1 class="entry-title">` and the generated `.ics` calendar file.
* **`start`** *(required)*: Start date/time (ISO 8601). Enables the schedule header, Schema.org metadata, and the client-side `.ics` download button.
* **`end`** *(optional)*: End date/time (defaults to `start`). Multi-day spans render a date range automatically.
* **`all_day`** *(optional)*: Boolean (`true` / `false`, default `false`). Displays `"All Day"` / `"Ganztägig"` instead of clock times.
* **`location`** *(optional)*: Venue address or room name (defaults to `"Online"` when omitted and `vc_url` is set).
* **`vc_url`** *(optional)*: Video conference URL rendered in the event details sidebar.
* **`prices`** *(optional)*: Markdown admission/fee information rendered in the sidebar.
* **`registration_url`** *(optional)*: External registration link rendered in the sidebar.
* **`schedule`** *(optional)*: Array of `{ start, end }` occurrences for recurring events; renders a collapsible `<details>` list when more than 1 occurrence exists.
* **`downloads`** *(optional)*: Array of `{ title, url }` file attachments resolved via the `file_metadata` filter.
* **`categories`** *(optional)*: List of event categories displayed in the sidebar.
* **`image`**, **`image_alt`**, **`image_caption`** *(optional)*: Right-aligned event thumbnail image and caption.
{% endcapture %}
{% include elements/alert.html style="info" content=params_single_event %}



{% include components/meta-headline.html
   text="The page content ends here"
%}


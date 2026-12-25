---
layout: archive-event
title: "Event Archive Layout"
permalink: /layouts/archive-event/
---

{% include components/meta-headline.html
   text="The page content starts here"
%}

This page itself is rendered with **`layout: archive-event`** (`_layouts/archive-event.html`), which renders `<h1 id="maintop">`, optional introductory body content, and the calendar event overview (`_includes/events/events.html`) filtered by `category`, `tag`, and `lang`.

## Front-Matter Configuration

```yaml
---
layout: archive-event
title: "Upcoming Events & Colloquia"
permalink: /events/
category: "Colloquium"
tag: "Winter Semester"
lang: "en"
---
```

## Front-Matter YAML Keys

Keys supported in the front matter of pages using `layout: archive-event`:

{% capture params_archive_event %}
* **`layout`** *(required)*: Must be `"archive-event"` (adds `post-type-archive-calendar_event` to `<body>`).
* **`title`** *(optional)*: Page heading inside `<h1 id="maintop">` (defaults to `"Events"`).
* **`category`** *(optional)*: Filters displayed calendar events by category when passed to `events/events.html`.
* **`tag`** *(optional)*: Filters displayed calendar events by tag.
* **`lang`** *(optional)*: Language code (`"en"` or `"de"`) passed to `events/events.html` for date formatting.
{% endcapture %}
{% include elements/alert.html style="info" content=params_archive_event %}



{% include components/meta-headline.html
   text="The page content ends here"
%}

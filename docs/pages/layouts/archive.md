---
layout: archive
title: "Archive Layout"
permalink: /layouts/archive/
description: "This page itself is rendered with **`layout: archive`** (`_layouts/archive.html`), which displays a blog archive header, optional lead description, and a filterable post grid (`_includes/components/archive-grid.html`)."
---

{% include components/meta-headline.html
   text="The page content starts here"
%}

## Description

The **`archive`** layout (`_layouts/archive.html`) renders chronological post listings for news overview pages, category archives, tag archives, and author archives. It outputs `<header class="blog-header">` with `page.title`, renders `page.description` (or page body `content`) above the feed, and delegates filtering and card rendering to `_includes/components/archive-grid.html`.

## Front-Matter Configuration

```yaml
---
layout: archive
title: "Research News Archive"
permalink: /news/research/
description: "Latest announcements and publications from our research groups."
category: "Research"
# Optional alternative filters:
# tag: "FAU-Elemental"
# author: "RRZE Web Team"
---
```

## Front-Matter YAML Keys

Keys supported in the front matter of pages using `layout: archive`:

{% capture params_layout_archive %}
* **`layout`** *(required)*: Must be `"archive"` to use `_layouts/archive.html`.
* **`title`** *(optional)*: Archive heading inside `<h1 class="blog-title">` (defaults to `"News & Archive"`).
* **`description`** *(optional)*: Markdown intro text rendered inside `.category-description` above the post grid (falls back to page body `content` when omitted).
* **`category`** *(optional)*: Filters `site.posts` to posts matching the specified category name.
* **`tag`** *(optional)*: Filters `site.posts` to posts matching the specified tag name.
* **`author`** *(optional)*: Filters `site.posts` to posts matching the specified author name.
{% endcapture %}
{% include elements/alert.html style="info" content=params_layout_archive %}



{% include components/meta-headline.html
   text="The page content ends here"
%}

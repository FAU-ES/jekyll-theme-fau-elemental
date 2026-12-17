---
layout: portal
title: "News & Archive"
permalink: /news/
hero:
  title: "News Layouts & Post Archive"
  description: "Debug multi-column news grids, floated blogrolls, compact lists, tabular indices, category filters, and chronological archives."
  button_text: "Open Full Post Archive"
  button_url: "/archive/"
portal_items:
  - title: "News Grid Layouts"
    description: "2-column and 3-column news grids with top thumbnails, right-floated thumbnails, category filters, and dark mode."
    url: "/news/news-grid/"
  - title: "News List & Table Layouts"
    description: "Classic single-column blogroll, compact list mode (display='list'), and chronological table mode (display='table')."
    url: "/news/news-list/"
  - title: "Post Archive"
    description: "Full archive view (layout: archive) displaying all 7 sample posts including text-only and long-headline edge cases."
    url: "/archive/"
---

{% include components/meta-headline.html text="Live Site Posts Preview (Latest 3 Posts)" level="h2" %}
{% include elements/news.html
   title="Recent Documentation Updates"
   number=3
   columns=3
   img_first=true
   more_url="/archive/"
   more_label="View All Posts"
%}


---
layout: page
title: "News List & Table Layouts"
permalink: /news/news-list/
---

{% include components/meta-headline.html text="1. Classic Single-Column Blogroll (imgfloat='left')" level="h2" %}
{% include elements/news.html
   title="All Posts (Single-Column Blogroll)"
   number=5
   imgfloat="left"
%}

{% include components/meta-headline.html text="2. Compact List Mode (display='list')" level="h2" %}
{% include elements/news.html
   title="Recent Posts (Compact List)"
   display="list"
   number=7
%}

{% include components/meta-headline.html text="3. Chronological Table Mode (display='table')" level="h2" %}
{% include elements/news.html
   title="Chronological Index (Table)"
   display="table"
   number=7
%}


---
layout: page
title: "News Grid Layouts"
permalink: /news/news-grid/
---

{% include components/meta-headline.html text="1. Three-Column Grid with Top Thumbnails (columns=3, img_first=true)" level="h2" %}
{% include elements/news.html
   title="Latest Posts (3-Column Grid)"
   number=3
   columns=3
   img_first=true
   more_url="/archive/"
   more_label="All Posts"
%}

{% include components/meta-headline.html text="2. Four-Item Grid Including Missing Image & Long Title Edge Cases (columns=2, img_first=true)" level="h2" %}
{% include elements/news.html
   title="Edge-Case Stress Test (Posts 1–4)"
   number=4
   columns=2
   img_first=true
%}

{% include components/meta-headline.html text="3. Two-Column Grid with Right-Floated Thumbnails (columns=2, imgfloat='right')" level="h2" %}
{% include elements/news.html
   number=2
   columns=2
   imgfloat="right"
%}

{% include components/meta-headline.html text="4. Category Filtered & Hidden Metadata (category='Testing', hide_meta=true)" level="h2" %}
{% include elements/news.html
   category="Testing"
   columns=2
   img_first=true
   hide_meta=true
%}

{% include components/meta-headline.html text="5. Dark Mode News Grid (dark=true)" level="h2" %}
{% include elements/news.html
   title="Featured Updates in Dark Mode"
   number=3
   columns=3
   img_first=true
   more_url="/archive/"
   more_label="Full Archive"
   dark=true
%}


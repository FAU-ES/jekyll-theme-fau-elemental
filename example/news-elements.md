---
layout: page
title: "News Element Showcase"
permalink: /news-elements/
sample_news:
  - title: "New DFG Collaborative Research Center on Resilient Edge Systems Approved"
    date: 2026-11-28
    url: "/news/"
    image: "/assets/images/hero-faculty-tf.webp"
    categories: ["Research", "Grants"]
    tags: ["DFG", "Edge Computing"]
    excerpt: "The German Research Foundation (DFG) has approved funding for a new interdisciplinary research consortium led by FAU computer scientists to investigate deterministic, fault-tolerant edge infrastructure."
  - title: "Winter Semester 2026/27: Registration Open for Distributed Systems Lab"
    date: 2026-10-14
    url: "/news/"
    image: "/assets/images/hero-portal.webp"
    categories: ["Teaching"]
    tags: ["Courses", "Lab"]
    excerpt: "Master's students can now register via Campo for our hands-on laboratory covering consensus protocols, Time-Sensitive Networking (TSN), and reproducible cluster benchmarking."
  - title: "Best Paper Award at IEEE ICDCS 2026 for Carbon-Aware Cluster Scheduling"
    date: 2026-09-02
    url: "/news/"
    image: "/assets/images/Demo-Cover.webp"
    categories: ["Awards", "Research"]
    tags: ["Green IT", "Publications"]
    excerpt: "Our research group received the Best Paper Award for demonstrating a workload-aware scheduling algorithm that reduces data center carbon emissions by up to 34% without violating latency SLOs."
  - title: "Guest Lecture: Verifiable AI Hardware at the Südgelände Campus"
    date: 2026-08-19
    url: "/news/"
    categories: ["Events"]
    tags: ["Colloquium"]
    excerpt: "Join us next Thursday in Lecture Hall H11 for an invited talk on formal hardware verification and trustworthy edge accelerators."
---

<p class="is-style-intro-text">This page demonstrates the different display modes, column layouts, metadata toggles, and dark-mode variants of <code>_includes/elements/news.html</code> (ported from <code>rrze-elements-blocks</code>).</p>

{% include components/meta-headline.html text="1. Live Site Posts (site.posts Default Blogroll)" level="h2" %}

{% include elements/news.html
   title="Latest Posts from _posts/"
   number=3
   more_url="/news/"
   more_label="All News"
%}

{% include components/meta-headline.html text="2. Multi-Column Grid with Top Thumbnails (columns=3, img_first=true)" level="h2" %}

{% include elements/news.html
   posts=page.sample_news
   title="Research & Chair Highlights"
   number=3
   columns=3
   img_first=true
   more_url="/news/"
   more_label="View Archive"
%}

{% include components/meta-headline.html text="3. Two-Column Grid with Right-Floated Thumbnails (columns=2, imgfloat='right')" level="h2" %}

{% include elements/news.html
   posts=page.sample_news
   number=2
   columns=2
   imgfloat="right"
%}

{% include components/meta-headline.html text="4. Classic Single-Column Blogroll (Left-Floated Thumbnails)" level="h2" %}

{% include elements/news.html
   posts=page.sample_news
   number=3
   imgfloat="left"
%}

{% include components/meta-headline.html text="5. Compact List Mode (display='list')" level="h2" %}

{% include elements/news.html
   posts=page.sample_news
   title="Recent Announcements (List)"
   display="list"
   number=4
%}

{% include components/meta-headline.html text="6. Table Mode (display='table')" level="h2" %}

{% include elements/news.html
   posts=page.sample_news
   title="Chronological Index (Table)"
   display="table"
   number=4
%}

{% include components/meta-headline.html text="7. Filtered by Category & Minimal Metadata (category='Research', hide_meta=true)" level="h2" %}

{% include elements/news.html
   posts=page.sample_news
   category="Research"
   columns=2
   img_first=true
   hide_meta=true
%}

{% include components/meta-headline.html text="8. Dark Mode Section (dark=true)" level="h2" %}

{% include elements/news.html
   posts=page.sample_news
   title="Featured News in Dark Mode"
   number=3
   columns=3
   img_first=true
   more_url="/news/"
   more_label="More News"
   dark=true
%}


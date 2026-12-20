---
layout: page
title: "Navigation & Chrome"
permalink: /components/navigation-and-chrome/
buttons:
  - title: "Site Configuration"
    excerpt: "Configure _config.yml and navigation."
    url: "/configuration/site-configuration/"
  - title: "Legal Configuration"
    excerpt: "Configure Imprint, Privacy, and Accessibility."
    url: "/configuration/legal-configuration/"
accordion:
  - summary: "How do seamless dark sections work?"
    text: "Wrap multiple components inside <div class='wp-block-group is-style-dark'> without setting dark=true on each child include so they share a single continuous dark background."
    open: true
  - summary: "How are breadcrumbs configured?"
    text: "Breadcrumbs build automatically from URL segments and can be customized via page.breadcrumbs, page.breadcrumb_title, page.breadcrumb_variant_blue, or page.hide_breadcrumbs."
---

{% include components/meta-headline.html text="1. Global Search Widget — Light & Dark" level="h2" %}
{% include components/global-search.html heading="Search Documentation" width="content-size" id="nav-search-light" %}
{% include components/global-search.html heading="Search Documentation (dark=true)" width="content-size" id="nav-search-dark" dark=true %}

{% include components/meta-headline.html text="2a. Portal Menu — With Sub-Items (Light) vs. Without Sub-Items (Dark)" level="h2" %}
{% include components/portal-menu.html items=site.data.navigation.main_menu show_subs=true %}
{% include components/portal-menu.html items=site.data.navigation.main_menu show_subs=false dark=true %}

{% include components/meta-headline.html text="2b. Portal Menu — No thumbnails" level="h2" %}
{% include components/portal-menu.html items=site.data.navigation.main_menu show_subs=false no_thumbs=true %}
{% include components/portal-menu.html items=site.data.navigation.main_menu show_subs=false no_thumbs=true dark=true %}
{% include components/portal-menu.html items=site.data.navigation.main_menu show_subs=true no_thumbs=true %}

{% include components/meta-headline.html text="3. Seamless Multi-Component Dark Band (.wp-block-group.is-style-dark)" level="h2" %}
<div class="wp-block-group is-style-dark" markdown="1">
{% include components/meta-headline.html text="Combined Dark Section (Zero White Seams)" level="h3" %}

{% include components/teaser-grid.html items=site.posts variant="post" layout="3m" limit=3 heading_level="h4" %}

{% include components/big-button.html items=page.buttons size="small" variant="outline" %}

{% include components/details.html items=page.accordion %}
</div>


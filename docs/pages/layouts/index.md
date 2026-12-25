---
layout: page
title: "Layouts"
permalink: /layouts/
portal_items:
  - title: "Type: 'home'"
    url: "/layouts/home/"
    description: "Front page layout with organizational hero banners or a chronological blog post feed."
  - title: "Type: 'page'"
    url: "/layouts/page/"
    description: "Standard content page layout with title banner, optional image, and single-column flow."
  - title: "Type: 'post'"
    url: "/layouts/post/"
    description: "News and blog post layout with publication date, category badges, and post footer meta."
  - title: "Type: 'portal'"
    url: "/layouts/portal/"
    description: "Section landing layout combining a portal hero with a multi-column navigation grid."
  - title: "Type: 'archive'"
    url: "/layouts/archive/"
    description: "Filterable post archive layout grouped by category, tag, or author in a card grid."
  - title: "Type: 'single-event'"
    url: "/layouts/single-event/"
    description: "Calendar event page with schedule metadata, recurring dates, and .ics calendar export."
  - title: "Type: 'archive-event'"
    url: "/layouts/archive-event/"
    description: "Calendar event overview listing upcoming and categorized events via RRZE events."
  - title: "Type: 'search'"
    url: "/layouts/search/"
    description: "Interactive client-side search results page powered by search.json with live sorting."
  - title: "Type: 'error'"
    url: "/layouts/error/"
    description: "Localized HTTP error page (404, 403, 500, 503) with recovery search and fallback links."
  - title: "Type: 'imprint'"
    url: "/layouts/imprint/"
    description: "Bilingual German/English legal imprint (Impressum) generated from site.legal config."
  - title: "Type: 'privacy'"
    url: "/layouts/privacy/"
    description: "Bilingual GDPR privacy policy with two-click embed consent revocation controls."
  - title: "Type: 'accessibility'"
    url: "/layouts/accessibility/"
    description: "Bilingual EU accessibility statement with conformity status and feedback contact details."
---

Every layout in **jekyll-theme-fau-elemental** extends `_layouts/default.html` (which provides the HTML5 document shell, FAU organizational `<body>` classes, site header, and footer). Select any layout below to view a live example rendered in that layout along with its front-matter YAML keys.

{% include components/teaser-grid.html
   id="docs-grid-2s-left"
   items=page.portal_items
   variant="page"
   layout="2s-left"
   heading_level="h3"
%}

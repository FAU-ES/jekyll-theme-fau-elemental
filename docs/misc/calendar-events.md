---
layout: page
title: "Calendar & Events (rrze-calendar)"
permalink: /misc/calendar-events/
---

{% include components/meta-headline.html text="1. Events Teaser List (Default Date Badges)" level="h2" %}

{% include events/events.html
   display="teaser"
   number=5
   page_link="/events/"
   page_link_label="Show All Events"
%}

{% include components/meta-headline.html text="2. Compact Event List (display=\"list\")" level="h2" %}

{% include events/events.html
   display="list"
   number=5
%}

{% include components/meta-headline.html text="3. Featured Events Only (Dark Surface)" level="h2" %}

{% include events/events.html
   display="teaser"
   featured=true
   dark=true
%}

{% include components/meta-headline.html text="4. Single Event Detail Pages" level="h2" %}

Inspect the single event layout (`rrze-event-main`, `rrze-event-schedule`, `rrze-event-details`, and `.ics` calendar export) on the sample event pages:

* [FAU-Elemental Jekyll Theme Architecture & Migration Workshop]({{ '/events/fau-elemental-jekyll-release-symposium/' | relative_url }}) (Full `rrze-event-details` sidebar, featured image, prices, downloads, `.ics` button)
* [Bi-Weekly Upstream Asset Sync & Component QA Clinic]({{ '/events/weekly-upstream-sync-clinic/' | relative_url }}) (Multi-date recurring `schedule` accordion)
* [FAU Corporate Design & WCAG 2.1 AA Static Build Audit Day]({{ '/events/static-accessibility-audit-day/' | relative_url }}) (All-day event)


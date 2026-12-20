---
layout: page
title: "Alerts, Notices & CTA"
permalink: /elements-blocks/alerts-notices-and-cta/
---

{% include components/meta-headline.html text="1. Alerts (Default, Semantic, Example & Custom Colors)" level="h2" %}

{% include elements/alert.html style="default" content="**Default Alert:** Neutral highlight box for general announcements." %}
{% include elements/alert.html style="info" content="**Info Alert:** Registration for the winter semester colloquium is now open." %}
{% include elements/alert.html style="success" content="**Success Alert:** Your configuration changes have been verified." %}
{% include elements/alert.html style="warning" content="**Warning Alert:** Scheduled cluster maintenance this Saturday from 08:00 to 14:00." %}
{% include elements/alert.html style="danger" content="**Danger Alert:** Access to legacy VPN endpoints will be disabled next week." %}
{% include elements/alert.html title="Example" content="**Example Alert:** Setting `title=\"Example\"` switches the alert into the labeled `.alert-example` style." %}
{% include elements/alert.html color="#002F6C" border_color="#002F6C" light_text=true content="**Custom Color Alert:** Custom FAU blue background (`color=\"#002F6C\"`) with `light_text=true`." %}

{% include components/meta-headline.html text="2. Notices (All 13 Built-In Icon Callout Styles)" level="h2" %}

{% include elements/notice.html style="notice-hinweis" content="**Hinweis (`notice-hinweis`):** General notice with bell icon." %}
{% include elements/notice.html style="notice-attention" content="**Attention (`notice-attention`):** Important deadline or prerequisite warning." %}
{% include elements/notice.html style="notice-idea" content="**Idea / Tip (`notice-idea`):** Helpful hint for students or researchers." %}
{% include elements/notice.html style="notice-question" content="**Question / FAQ (`notice-question`):** Clarification on common questions." %}
{% include elements/notice.html style="notice-download" content="**Download (`notice-download`):** Course slides and exercise sheets are available." %}
{% include elements/notice.html style="notice-faubox" content="**FAUbox (`notice-faubox`):** Shared research dataset archive link." %}
{% include elements/notice.html style="notice-baustelle" content="**Under Construction (`notice-baustelle`):** This documentation page is currently being updated." %}
{% include elements/notice.html style="notice-plus" content="**Pro / Advantage (`notice-plus`):** Supported feature or recommended configuration." %}
{% include elements/notice.html style="notice-minus" content="**Con / Limitation (`notice-minus`):** Deprecated option or unsupported environment." %}
{% include elements/notice.html style="notice-audio" content="**Audio (`notice-audio`):** Recorded lecture podcast episode." %}
{% include elements/notice.html style="notice-video" content="**Video (`notice-video`):** Walkthrough video tutorial available." %}
{% include elements/notice.html style="notice-thumbs-up" content="**Recommended (`notice-thumbs-up`):** Best practice verified by maintainers." %}
{% include elements/notice.html style="notice-thumbs-down" content="**Not Recommended (`notice-thumbs-down`):** Known anti-pattern to avoid." %}

{% include components/meta-headline.html text="3. Call to Action (CTA) — Without Image vs. With Image & Dark Mode" level="h2" %}

{% include elements/cta.html
   title="Configure Your FAU Jekyll Site"
   subtitle="Follow the step-by-step configuration guide for _config.yml, navigation menus, and faculty themes."
   button_text="Open Configuration Guide"
   button_url="/configuration/site-configuration/"
%}

{% include elements/cta.html
   title="Explore the Upstream Symbol & Icon Library"
   subtitle="Browse Material Symbols, Font Awesome icons, FAU custom icons, and EU AI transparency labels."
   image="/assets/images/hero-faculty-tf.webp"
   alt="Südgelände Campus"
   button_text="Browse Icons"
   button_url="/elements-blocks/symbols-and-icons/"
   dark=true
%}

{% include components/meta-headline.html text="4. Insertion (Pull-Aside Box)" level="h2" %}

{% capture insertion_body %}
* **Location:** Martensstr. 1, Erlangen
* **Support:** webmaster@fau.de
{% endcapture %}

{% include elements/insertion.html
   alignment="right"
   title="Quick Reference"
   content=insertion_body
%}

This body paragraph flows alongside the right-aligned `<aside class="pull-right">` insertion block. Insertion boxes highlight tangential notes, definitions, or contact details without interrupting the main reading column.


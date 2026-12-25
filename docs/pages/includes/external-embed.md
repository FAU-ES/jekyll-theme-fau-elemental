---
layout: page
title: "External Embeds & Privacy Shield"
permalink: /includes/external-embed/
---

{% include misc/external-embed.html
   url="https://fau.tv"
   provider="FAU Video Portal (fau.tv)"
   title="FAU TV Embed Demo"
   privacy_url="https://fau.tv"
   lang="en"
%}

{% capture code_primary %}
~~~liquid
{% raw %}{% include misc/external-embed.html
   url="https://fau.tv"
   provider="FAU Video Portal (fau.tv)"
   title="FAU TV Embed Demo"
   privacy_url="https://fau.tv"
%}{% endraw %}
~~~
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **External Embed** component (`_includes/misc/external-embed.html`) implements a GDPR- and TDDDG-compliant **two-click privacy shield** for third-party video and media players so no external requests, IP transmissions, or cookies occur until a visitor explicitly clicks to consent. On click, it automatically normalizes standard browser URLs for **YouTube** (`youtube.com`, `youtu.be`, `shorts` → `youtube-nocookie.com`), **FAU.tv** (`fau.tv/clip/id/...` → native HTML5 `<video>` via oEmbed JSON with webplayer fallback), and **BR Mediathek** (`br.de/mediathek/video/...` → privacy-friendly embed), or loads any custom iframe URL inside a responsive `.elastic-video` wrapper. Visitors can optionally persist per-provider consent in `localStorage` and manage or revoke it at any time via the companion toggle switch **`_includes/misc/external-embed-revoke.html`** (used on `/privacy/` and `/datenschutz/`). It originates from **FAU oEmbed** (`fau-oembed`) and **RRZE Legal** (`rrze-legal`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/misc/external-embed.html`:

{% capture params_external_embed %}
* **`url`** *(required)*: Regular browser URL or embed URL of the external media resource (e.g., `https://fau.tv...`, `https://youtube.com...`, `https://br.de...`, or a direct iframe URL).
* **`provider`** *(optional)*: Human-readable provider name shown in the consent notice and slugified into the `localStorage` consent key (`fau_embed_consent_<slug>`; defaults to `"External Provider"`). Must match the `provider` string passed to `misc/external-embed-revoke.html`.
* **`title`** *(optional)*: Accessible `title` attribute applied to the unlocked `<iframe>` (defaults to `provider`).
* **`privacy_url`** *(optional)*: External URL to the third-party provider's privacy policy, rendered as a link inside the consent box when provided.
* **`site_privacy_url`** *(optional)*: Internal URL to the site's own privacy statement (defaults to `"/privacy/"` when `lang="en"` or `"/datenschutz/"` when `lang="de"`).
* **`lang`** *(optional)*: UI language code (`"en"` or `"de"`; defaults to `page.lang`, `site.lang`, `site.fau_theme.language`, or `"de"`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_external_embed %}

Parameters passed to `_includes/misc/external-embed-revoke.html`:

{% capture params_external_embed_revoke %}
* **`provider`** *(required)*: Exact provider name matching `include.provider` in `misc/external-embed.html` (e.g., `"YouTube"` or `"FAU Video Portal (fau.tv)"`). Nothing renders when empty.
* **`lang`** *(optional)*: UI language code (`"en"` or `"de"`; defaults to `page.lang`, `site.lang`, `site.fau_theme.language`, or `"de"`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_external_embed_revoke %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. YouTube Watch URL Auto-Normalized to youtube-nocookie.com" level="h3" %}

Demonstrates passing a regular `youtube.com...` URL—on consent click, the script rewrites it to `https://youtube-nocookie.com<id>?rel=0` automatically.

{% include misc/external-embed.html
   url="https://www.youtube.com/embed/M7lc1UVf-VE?si=nOE_1JwrcWHoEQS6"
   provider="YouTube"
   title="YouTube Developers Embed Demo"
   privacy_url="https://google.com"
   lang="en"
%}

{% capture code_youtube %}
~~~liquid
{% raw %}{% include misc/external-embed.html
   url="https://www.youtube.com/embed/M7lc1UVf-VE?si=nOE_1JwrcWHoEQS6"
   provider="YouTube"
   title="YouTube Developers Embed Demo"
   privacy_url="https://google.com"
%}{% endraw %}
~~~
{% endcapture %}
{% capture details_youtube %}{% include components/details.html summary="Show code" content=code_youtube %}{% endcapture %}
{% include elements/alert.html style="example" content=details_youtube %}




---
layout: page
title: "Social Media Links"
permalink: /includes/social-media-links/
social_links_standard:
  - name: "Bluesky"
    url: "https://bsky.app"
  - name: "LinkedIn"
    url: "https://linkedin.com"
  - name: "Instagram"
    url: "https://instagram.com"
  - name: "YouTube"
    url: "https://youtube.com"
  - name: "Mastodon"
    url: "https://wisskomm.social"
  - name: "RSS Feed"
    url: "/feed.xml"
  - name: "Email"
    url: "mailto:webmaster@fau.de"
social_links_academic:
  - name: "GitHub"
    url: "https://github.com"
  - name: "Google Scholar"
    platform: "googlescholar"
    url: "https://google.com"
  - name: "ORCID"
    url: "https://orcid.org"
  - name: "arXiv"
    url: "https://arxiv.org"
  - name: "ResearchGate"
    url: "https://researchgate.net"
  - name: "Calendar Feed (.ics)"
    url: "/events.ics"
social_links_custom:
  - name: "Custom Font Awesome Icon"
    icon: "solid/globe"
    url: "https://fau.eu"
  - name: "Custom Image Asset"
    icon: "brands/apple"
    url: "https://fau.eu"
---

{% include components/social-media-links.html links=page.social_links_standard %}

{% capture code_primary %}
```yaml
---
social_links_standard:
  - name: "Bluesky"
    url: "https://bsky.app"
  - name: "LinkedIn"
    url: "https://linkedin.com"
  - name: "Instagram"
    url: "https://instagram.com"
  - name: "YouTube"
    url: "https://youtube.com"
  - name: "Mastodon"
    url: "https://wisskomm.social"
  - name: "RSS Feed"
    url: "/feed.xml"
  - name: "Email"
    url: "mailto:webmaster@fau.de"
---
```

```liquid
{% raw %}{% include components/social-media-links.html
   links=page.social_links_standard
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Social Media Links** component (`_includes/components/social-media-links.html`) renders an accessible horizontal icon list (`<ul class="social-links">`) with screen-reader labels (`.sr-only`) and `aria-label` attributes [0.1.10]. It automatically detects over 40 social, academic, feed, calendar, and email platforms directly from `url` (or an explicit `platform` key), resolves icons via either native CSS mask variables or inline `{% raw %}{% icon %}{% endraw %}` SVGs, and falls back to `site.data.navigation.social_links` when `links` is omitted [0.1.10]. Inside `<main>`, icons tint automatically to FAU-Blue (`#04316a`) and invert to white inside `.is-style-dark` containers [0.1.10].

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/social-media-links.html`:

{% capture params_social %}
**`links`** *(optional)*: Array of link objects defined in page front matter or a `_data` file (defaults to `site.data.navigation.social_links`) [0.1.10]. Each item supports:

* **`url`** *(required)*: Destination URL [0.1.10]. Non-`mailto:` links automatically receive `target="_blank" rel="noopener noreferrer"` [0.1.10].
* **`name`** *(optional)*: Accessible label used for `aria-label`, `title`, and `<span class="sr-only">` (defaults to capitalized `platform`) [0.1.10].
* **`platform`** *(optional)*: Explicit platform identifier overriding URL auto-detection [0.1.10]. Supports native CSS mask platforms (`xing`, `tiktok`, `linkedin`, `bluesky`, `youtube`, `mastodon`, `facebook`, `instagram`, `threads`, `twitter`, `pinterest`, `reddit`, `community-fau`, `indeed`, `whatsapp`, `discord`, `twitch`, `arxiv`, `academia`, `email`, `rss`, `calendar`), common aliases (`x`, `wikipedia`, `stackoverflow`, `googlescholar`), and any bundled Font Awesome `brands/` or `solid/` icon (`github`, `gitlab`, `orcid`, `researchgate`, `vimeo`, `telegram`, etc.) [0.1.10].
* **`icon`** *(optional)*: Explicit icon reference passed to `{% raw %}{% icon name=item.icon %}{% endraw %}` (e.g., `"solid/globe"`, `"symbols school"`), overriding platform detection [0.1.10].
* **`custom_icon`** *(optional)*: Path or URL to a custom SVG/PNG image rendered as `background-image` (processed with `relative_url`), adding `.custom-icon` [0.1.10].
{% endcapture %}
{% include elements/alert.html style="info" content=params_social %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Academic, Developer & Calendar Links (Auto-Detection & Platform Aliases)" level="h3" %}

Demonstrates automatic URL detection for `github.com`, `orcid.org`, `arxiv.org`, `researchgate.net`, and `.ics` calendar feeds alongside the `platform: "googlescholar"` alias [0.1.10].

{% include components/social-media-links.html links=page.social_links_academic %}

{% capture code_academic %}
```yaml
---
social_links_academic:
  - name: "GitHub"
    url: "https://github.com"
  - name: "Google Scholar"
    platform: "googlescholar"
    url: "https://google.com"
  - name: "ORCID"
    url: "https://orcid.org"
  - name: "arXiv"
    url: "https://arxiv.org"
  - name: "ResearchGate"
    url: "https://researchgate.net"
  - name: "Calendar Feed (.ics)"
    url: "/events.ics"
---
```

```liquid
{% raw %}{% include components/social-media-links.html
   links=page.social_links_academic
%}{% endraw %}
```
{% endcapture %}
{% capture details_academic %}{% include components/details.html summary="Show code" content=code_academic %}{% endcapture %}
{% include elements/alert.html style="example" content=details_academic %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Custom Icon & Custom Image Asset Overrides (icon, custom_icon)" level="h3" %}

Demonstrates overriding the icon with `icon: "solid/globe"`, or with `icon: "brands/apple"`.

{% include components/social-media-links.html links=page.social_links_custom %}

{% capture code_custom %}
```yaml
---
social_links_custom:
  - name: "Custom Font Awesome Icon"
    icon: "solid/globe"
    url: "https://fau.eu"
  - name: "Custom Image Asset"
    icon: "brands/apple"
    url: "https://fau.eu"
---
```

```liquid
{% raw %}{% include components/social-media-links.html
   links=page.social_links_custom
%}{% endraw %}
```
{% endcapture %}
{% capture details_custom %}{% include components/details.html summary="Show code" content=code_custom %}{% endcapture %}
{% include elements/alert.html style="example" content=details_custom %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Dark Mode Section (.is-style-dark)" level="h3" %}

Demonstrates rendering `components/social-media-links.html` inside a `<div class="wp-block-group is-style-dark">` wrapper, which inverts both CSS-mask and SVG icons to white [0.1.10].

<div class="wp-block-group is-style-dark">
  {% include components/social-media-links.html links=page.social_links_standard %}
</div>

{% capture code_dark %}
```liquid
{% raw %}<div class="wp-block-group is-style-dark">
  {% include components/social-media-links.html
     links=page.social_links_standard
  %}
</div>{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}


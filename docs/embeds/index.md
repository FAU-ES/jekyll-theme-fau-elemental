---
layout: page
title: "Embedded Content (Two-Click Privacy Shield)"
permalink: /embeds/
---

To comply with GDPR and TDDDG without requiring an upfront cookie banner on initial page load, external media embeds use `_includes/misc/external-embed.html`. Third-party iframes are completely blocked until the visitor explicitly clicks to consent.

## 1. FAU Video Portal (`fau.tv`)

```liquid
{% raw %}{% include misc/external-embed.html
   url="https://fau.tv"
   provider="FAU Video Portal (fau.tv)"
   title="FAU TV Embed Demo"
   privacy_url="https://fau.tv"
%}{% endraw %}
```

{% include misc/external-embed.html
   url="https://fau.tv"
   provider="FAU Video Portal (fau.tv)"
   title="FAU TV Embed Demo"
   privacy_url="https://fau.tv"
%}

## 2. YouTube Privacy-Enhanced Mode (`youtube-nocookie.com`)

```liquid
{% raw %}{% include misc/external-embed.html
   url="https://youtube-nocookie.com"
   provider="YouTube"
   title="YouTube Developers Embed Demo"
   privacy_url="https://google.com"
%}{% endraw %}
```

{% include misc/external-embed.html
   url="https://youtube-nocookie.com"
   provider="YouTube"
   title="YouTube Developers Embed Demo"
   privacy_url="https://google.com"
%}

## 3. Consent Management & Revocation on `/privacy/`

Once a visitor unblocks a provider above, their preference is saved in browser storage so subsequent embeds from the same `provider` load automatically. Visitors can inspect or revoke their consent per provider on the [Privacy Policy](/privacy/) page (`_includes/misc/external-embed-revoke.html`), configured via `legal.service_providers_template` in `_config.yml`.


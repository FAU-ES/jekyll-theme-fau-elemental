---
layout: post
title: "Embedding FAU.tv and YouTube Videos with Two-Click Consent"
date: 2026-11-19 16:00:00 +0100
author: "Privacy Engineering"
categories: ["Privacy", "Components"]
tags: ["embeds", "fau-tv", "gdpr", "two-click"]
image: "/assets/images/logo.svg"
excerpt: "Protect visitor privacy by blocking third-party iframe requests until explicit user interaction, paired with instant revocation on the Privacy Policy page."
---

External video portals and interactive maps transmit visitor IP addresses as soon as an `<iframe>` loads. Using `_includes/misc/external-embed.html`, embeds remain dormant until clicked:

{% include misc/external-embed.html
   provider="FAU Video Portal (fau.tv)"
   title="FAU Image Film"
   url="https://fau.tv"
   aspect="16x9"
%}

Once unblocked, visitors can revoke their consent at any time on the [Privacy Policy](/privacy/) page.

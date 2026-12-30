---
layout: post
title: "Switching languages"
date: 2026-12-30 08:30:00 +0100
author: "Adam K."
categories: ["Documentation", "Testing"]
tags: ["language"]
excerpt: "How the languages switch works."
---

## Language

In the current version, language is a site-specific attribute. Given in `_config.yml`'s `site.lang` variable. Only two options are available: `"en"` and `"de"`. The language switcher's possible options are given in `site.fau_theme.lanaguage_switcher`, where a specific URL to access the site can be configured. This post was probably reached by clicking the language switcher. 

If `site.fau_theme.lanaguage_switcher` is `false`, the language switcher is not shown.

This behavior can be developed to match the WordPress instance's using page-specific languages (e.g. with duplication of content). 


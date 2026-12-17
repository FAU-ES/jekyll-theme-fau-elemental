---
layout: page
title: "Tables & Separators"
permalink: /core-blocks/tables-and-separators/
---

{% include components/meta-headline.html text="1. Standard Data Table" level="h2" %}

| Component Family | Include Directory | Upstream Source |
| :--- | :--- | :--- |
| Heroes & Theme Components | `_includes/components/` | `FAU-Elemental` |
| Elements Blocks | `_includes/elements/` | `rrze-elements-blocks` |
| Legal Templates | `_includes/{imprint,privacy,accessibility}/` | `rrze-legal` |
| Two-Click Embeds | `_includes/misc/` | `jekyll-theme-fau-elemental` |

{% include components/meta-headline.html text="2. Wide Multi-Column Table (Overflow & Alignment Check)" level="h2" %}

| Faculty Code | English Name | German Name | Accent Role | Hero Asset |
| :--- | :--- | :--- | :--- | :--- |
| `phil` | Humanities, Social Sciences & Theology | Philosophische Fakultät und Fachbereich Theologie | Faculty Accent | `hero-faculty-phil.webp` |
| `rw` | Business, Economics & Law | Rechts- und Wirtschaftswissenschaftliche Fakultät | Faculty Accent | `hero-faculty-rw.webp` |
| `med` | Medicine | Medizinische Fakultät | Faculty Accent | `hero-faculty.webp` |
| `nat` | Sciences | Naturwissenschaftliche Fakultät | Faculty Accent | `hero-faculty.webp` |
| `tf` | Engineering | Technische Fakultät | Faculty Accent | `hero-faculty-tf.webp` |

{% include components/meta-headline.html text="3. Separators (.wp-block-separator) & Spacers (.wp-block-spacer)" level="h2" %}

Paragraph above a standard `.wp-block-separator`.

<hr class="wp-block-separator"/>

Paragraph between the separator and a 48px `.wp-block-spacer`.

<div style="height:48px" aria-hidden="true" class="wp-block-spacer"></div>

Paragraph below the 48px spacer.


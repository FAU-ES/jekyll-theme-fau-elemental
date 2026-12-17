---
layout: home
title: "FAU Hero (hero-fau)"
permalink: /heroes/hero-fau/
website_type: "fau"
hero:
  type: fau
  title: "Knowledge in Motion"
  description: "Full-bleed university hero (hero-fau) rendered with website_type: 'fau', dark overlay contrast, and tertiary CTA button."
  button_text: "Explore FAU Faculties"
  button_url: "#five-faculties-one-university"
---

{% include components/meta-headline.html text="Configuration & Usage" level="h2" %}

`hero-fau` is designed for central university landing pages (`website_type: "fau"`). It renders a full-width `.wp-block-cover` with a dark gradient scrim (`hero-content is-style-dark`) so white headline text remains legible over photography.

```yaml
---
layout: home
website_type: "fau"
hero:
  type: fau
  title: "Knowledge in Motion"
  description: "With over 270 degree programs, FAU offers an inspiring learning environment."
  button_text: "Learn more"
  button_url: "/configuration/"
  image: "/assets/images/hero-fau.webp"
---
```

{% include components/meta-headline.html text="Companion Component: Faculty Buttons" level="h2" %}
<div id="faculties"></div>
{% include components/big-buttons-faculties.html
   heading="Five Faculties, One University"
   description="Explore research and degree programs across FAU's five faculties."
%}


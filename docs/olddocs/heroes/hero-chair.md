---
layout: home
title: "Chair Hero (hero-chair)"
permalink: /heroes/hero-chair/
website_type: "chair"
faculty: "tf"
hero:
  type: chair
  title: "Chair of Distributed Systems"
  description: "Split chair/institute hero (hero-chair-cooperation) featuring a secondary button style and faculty-accented background column."
  button_text: "View Configuration"
  button_url: "/configuration/site-configuration/"
---

{% include components/meta-headline.html text="Configuration & Usage" level="h2" %}

`hero-chair` is the default hero when `layout: home` defines `hero:` without specifying `hero.type`. It uses `.is-style-secondary` for its call-to-action button and inherits the active faculty accent color.

```yaml
---
layout: home
website_type: "chair"
faculty: "tf"
hero:
  type: chair
  title: "Chair of Distributed Systems"
  description: "Department of Computer Science · Faculty of Sciences"
  button_text: "Explore Research"
  button_url: "/components/"
---
```

{% include components/meta-headline.html text="Variant Without Action Button" level="h2" %}
{% include components/hero-chair.html
   title="Institute Without CTA Button"
   description="When button_text and button_url are omitted, the button container is not rendered."
%}


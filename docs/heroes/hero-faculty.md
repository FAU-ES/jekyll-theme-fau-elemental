---
layout: home
title: "Faculty Hero (hero-faculty)"
permalink: /heroes/hero-faculty/
website_type: "faculty"
faculty: "tf"
hero:
  type: faculty
  title: "Faculty of Engineering"
  description: "Split faculty hero (hero-faculty-other) combining faculty brand colors with a right-aligned cover image and tertiary button."
  button_text: "Inspect Faculty Colors"
  button_url: "#faculty-variants"
---

{% include components/meta-headline.html text="Configuration & Usage" level="h2" %}

`hero-faculty` automatically selects the matching faculty background image (`hero-faculty-phil.webp`, `hero-faculty-rw.webp`, `hero-faculty-tf.webp`, or `hero-faculty.webp`) based on `page.faculty` or `site.fau_theme.faculty` unless overridden via `hero.image`.

```yaml
---
layout: home
website_type: "faculty"
faculty: "tf"
hero:
  type: faculty
  title: "Faculty of Engineering"
  description: "Cutting-edge research and teaching across Engineering and Computer Science."
  button_text: "Explore Departments"
  button_url: "/components/"
---
```

{% include components/meta-headline.html text="Inline Hero Preview (Faculty: Sciences / nat)" level="h2" %}
<div id="faculty-variants"></div>
{% include components/hero-faculty.html
   title="Faculty of Sciences"
   description="Rendered via direct include with custom title, description, and image override."
   button_text="View Programs"
   button_url="/heroes/"
   image="/assets/images/hero-faculty.webp"
%}


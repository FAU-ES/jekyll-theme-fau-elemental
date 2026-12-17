---
layout: page
title: "Page Hero (hero-page)"
permalink: /heroes/hero-page/
image: "/assets/images/logo.svg"
image_alt: "Featured Page Hero Graphic"
image_credits:
  - text: "FAU / Giulia Iannicelli"
    url: "https://fau.eu"
  - text: "Something else..."
    url: "https://nat.fau.eu"
---

`layout: page` automatically renders `components/hero-page.html` at the top of the page.

## Supported Variants

1. **With Featured Image (shown at the top of this page)**: Set `image:` and `image_alt:` in front matter to render `.faue-featured-image` above `#pagetitle`.
2. **Title Only (default)**: Omit `image:` to render only the `<h1 id="pagetitle" class="wp-block-post-title">` header.
3. **Suppressed (`hide_hero: true`)**: Set `hide_hero: true` in front matter when placing a custom hero or heading directly inside the Markdown body.

```yaml
---
layout: page
title: "Standard Content Page"
image: "/assets/images/hero-portal.webp"
image_alt: "Campus architecture"
# hide_hero: true
---
```


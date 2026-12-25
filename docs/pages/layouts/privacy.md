---
layout: privacy
title: "Privacy Layout"
permalink: /layouts/privacy/
lang: "en"
---


{% include components/meta-headline.html
   text="The page content starts here"
%}

## Description & Configuration

The section above is rendered live by **`layout: privacy`** (`_layouts/privacy.html`), auto-generated from **RRZE Legal** (`rrze-legal`). It dynamically assembles controller and Data Protection Officer details, server/cookie/JavaScript notices, optional service sections, and interactive two-click consent revocation buttons (`misc/external-embed-revoke.html`) from `site.legal` in `_config.yml`.

```yaml
---
layout: privacy
title: "Privacy Policy"
permalink: /privacy/
lang: "en" # Optional: "en" or "de" (defaults to site.lang)
---
```



{% include components/meta-headline.html
   text="The page content ends here"
%}

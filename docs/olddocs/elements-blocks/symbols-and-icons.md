---
layout: page
title: "Symbols & Icons"
permalink: /elements-blocks/symbols-and-icons/
material_samples:
  - "school"
  - "science"
  - "menu_book"
  - "support_agent"
  - "info"
  - "article"
  - "memory"
  - "shield"
  - "eco"
  - "public"
  - "groups"
  - "help"
  - "download"
  - "event"
  - "location_on"
  - "mail"
  - "search"
  - "warning"
  - "check_circle"
  - "language"
fa_solid_samples:
  - "server"
  - "database"
  - "code"
  - "laptop-code"
  - "building-columns"
  - "graduation-cap"
  - "book"
  - "file-pdf"
  - "envelope"
  - "phone"
  - "globe"
  - "lock"
fa_brands_samples:
  - "github"
  - "gitlab"
  - "linkedin"
  - "youtube"
  - "orcid"
fau_icon_samples:
  - "fau_developing"
  - "fau_engineering"
  - "fau_exploring"
  - "fau_targeting"
  - "fau_understanding"
eu_ai_samples:
  - "eu-ai"
  - "eu-ai-generated"
  - "eu-ai-modified"
---

<style>
  .icon-showcase-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));
    gap: 1rem;
    margin: 1.5rem 0 2.5rem;
  }
  .icon-showcase-card {
    border: 1px solid var(--wp--preset--color--fau-grau-20, #d8dee4);
    border-radius: 4px;
    padding: 1rem;
    display: flex;
    flex-direction: column;
    align-items: center;
    text-align: center;
    gap: 0.6rem;
  }
  .icon-showcase-card svg {
    width: 2.25rem;
    height: 2.25rem;
  }
  .icon-showcase-card--wide svg {
    width: auto;
    max-width: 100%;
    height: 2.5rem;
  }
  .icon-showcase-card code {
    font-size: 0.8rem;
    word-break: break-word;
  }
</style>

All upstream SVG sprites from `upstream/rrze-elements-blocks/src/_shared/icons/` are compiled into `assets/build/elements/assets/svg/` and rendered inline via the `{% raw %}{% icon %}{% endraw %}` Liquid tag or via `symbol:` attributes on components (`iconbox`, `facts-grid`, `accordion`, `tabs`, `collapse`).

## Usage Syntax

* **In Component YAML (`symbol:`):**
  * Material Symbols & EU AI labels (no space/slash): `symbol: "school"` or `symbol: "eu-ai-generated"`
  * Font Awesome (`solid`, `regular`, `brands`): `symbol: "solid server"` or `symbol: "brands github"`
  * FAU Custom Sprites: `symbol: "fau-icons fau_engineering"`
* **Direct Liquid Tag:**
  ```liquid
  {% raw %}{% icon name="mail" %}{% endraw %}
  {% raw %}{% icon name="symbols/school" %}{% endraw %}
  {% raw %}{% icon name="solid/server" %}{% endraw %}
  {% raw %}{% icon name="fau-icons/fau_engineering" %}{% endraw %}
  {% raw %}{% icon name="symbols/eu-ai-generated" %}{% endraw %}
  ```


* **Icons can be styled freely with inline css:**

```
{% raw %}{% icon name="bluesky" style="color:#008800;font-size:3rem"%}{% endraw %}
```
<div style="text-align:center">
{% icon name="bluesky" style="color:#008800;font-size:3rem"%}
</div>

* **Defaults:**

By default the icons will render with the css style: `'fill:currentColor', 'width:1em', 'height:1em', 'vertical-align:-0.125em'`. These can be overridden with `style`. The examples in the grids below use the `width:100%;height:100%`. 

---

## 1. Social media icons

Some icons are bundled in the theme's css. These can be accessed directly with the `name` parameter. 

This is a random set of hyperlinked icons: [{% icon name="bluesky" %}](https://telex.hu), [{% icon name="email" %}](https://telex.hu), flowing in proper text.

---

## 2. Material Symbols (`symbols/<name>.svg`)

Over 2,000 Google Material Symbols are bundled in `assets/build/elements/assets/svg/symbols/`. Below is a curated subset of common academic and UI icons:

<div class="icon-showcase-grid">
  {% for sym in page.material_samples %}
    {% assign ref = 'symbols ' | append: sym %}
    <div class="icon-showcase-card">
      {% icon name=ref  style="width:100%;height:100%" %}
      <code>{{ sym }}</code>
    </div>
  {% endfor %}
</div>

---

## 3. FAU Custom Icons (`fau-icons/<name>.svg`)

All five institutional FAU mission icons bundled in `upstream/rrze-elements-blocks/src/_shared/icons/sprites/fau-icons/`:

<div class="icon-showcase-grid">
  {% for sym in page.fau_icon_samples %}
    {% assign ref = 'fau-icons/' | append: sym %}
    <div class="icon-showcase-card">
      {% icon name=ref  style="width:100%;height:100%" %}
      <code>fau-icons {{ sym }}</code>
    </div>
  {% endfor %}
</div>

---

## 4. EU AI Act Labelling Icons (`symbols/eu-ai*.svg`)

Official European Commission transparency labels for AI-generated and AI-modified content bundled in `symbols/`:

<div class="icon-showcase-grid">
  {% for sym in page.eu_ai_samples %}
    {% assign ref = 'symbols/' | append: sym %}
    <div class="icon-showcase-card icon-showcase-card--wide">
      {% icon name=ref style="width:100%;height:100%" %}
      <code>{{ sym }}</code>
    </div>
  {% endfor %}
</div>

---

## 5. Font Awesome Icons (`solid/`, `regular/`, `brands/`)

Bundled Font Awesome Free sprites are referenced using `<style> <icon-name>` (e.g., `solid server`, `regular file-lines`, `brands github`):

### Solid (`solid/<name>.svg`)
<div class="icon-showcase-grid">
  {% for sym in page.fa_solid_samples %}
    {% assign ref = 'solid/' | append: sym %}
    <div class="icon-showcase-card">
      {% icon name=ref  style="width:100%;height:100%" %}
      <code>solid {{ sym }}</code>
    </div>
  {% endfor %}
</div>

### Brands (`brands/<name>.svg`)
<div class="icon-showcase-grid">
  {% for sym in page.fa_brands_samples %}
    {% assign ref = 'brands/' | append: sym %}
    <div class="icon-showcase-card">
      {% icon name=ref  style="width:100%;height:100%" %}
      <code>brands {{ sym }}</code>
    </div>
  {% endfor %}
</div>

---

# Composing

Use `capture` tags to pass more complex content:

{% capture github_alert %}
**Success Alert:** This is the icon of GitHub, vertically aligned, as a hyperlink: [{% icon name="brands/github" style="vertical-align: middle;width:3rem;height:3rem;padding-left:2rem" %}](https://github.com)
{% endcapture %}

{% include elements/alert.html style="success" content=github_alert %}
 


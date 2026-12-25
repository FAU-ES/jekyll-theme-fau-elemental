---
layout: page
title: "Typography"
permalink: /style/typography/
---

{% include components/meta-headline.html text="1. Paragraph Styles (Intro, Standard & Small)" level="h2" %}

<p class="is-style-intro-text">This is an intro paragraph (<code>.is-style-intro-text</code>), designed for lead summaries at the top of articles and documentation pages.</p>

This is a standard Markdown paragraph demonstrating default body font size (`--P-Body-Text`), line height, inline `code` formatting, **bold emphasis**, *italic emphasis*, and [standard inline hyperlinks](/configuration/).

<p class="is-style-small-text">This is a small-text paragraph (<code>.is-style-small-text</code>), suited for footnotes, figure notes, or secondary metadata.</p>

{% capture code_paragraphs %}
```html
<p class="is-style-intro-text">
  This is an intro paragraph (<code>.is-style-intro-text</code>),
  designed for lead summaries at the top of articles.
</p>

This is a standard Markdown paragraph with inline `code`,
**bold emphasis**, *italic emphasis*, and
[standard inline hyperlinks](/configuration/).

<p class="is-style-small-text">
  This is a small-text paragraph (<code>.is-style-small-text</code>),
  suited for footnotes or secondary metadata.
</p>
```
{% endcapture %}
{% capture details_paragraphs %}{% include components/details.html summary="Show code" content=code_paragraphs %}{% endcapture %}
{% include elements/alert.html style="example" content=details_paragraphs %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="2. Headings Hierarchy (H2–H6)" level="h2" %}

## Heading Level 2 (`##`)
### Heading Level 3 (`###`)
#### Heading Level 4 (`####`)
##### Heading Level 5 (`#####`)
###### Heading Level 6 (`######`)

{% capture code_headings %}
```markdown
## Heading Level 2 (`##`)
### Heading Level 3 (`###`)
#### Heading Level 4 (`####`)
##### Heading Level 5 (`#####`)
###### Heading Level 6 (`######`)
```
{% endcapture %}
{% capture details_headings %}{% include components/details.html summary="Show code" content=code_headings %}{% endcapture %}
{% include elements/alert.html style="example" content=details_headings %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="3. Core Buttons (Primary, Secondary & Tertiary)" level="h2" %}

<div class="wp-block-buttons is-layout-flex wp-block-buttons-is-layout-flex">
  <div class="wp-block-button">
    <a class="wp-block-button__link wp-element-button" href="/configuration/">Primary Button</a>
  </div>
  <div class="wp-block-button is-style-secondary">
    <a class="wp-block-button__link wp-element-button" href="/configuration/">Secondary Button</a>
  </div>
  <div class="wp-block-button is-style-tertiary">
    <a class="wp-block-button__link wp-element-button" href="/configuration/">Tertiary Button</a>
  </div>
</div>

{% capture code_buttons %}
```html
<div class="wp-block-buttons is-layout-flex wp-block-buttons-is-layout-flex">
  <div class="wp-block-button">
    <a class="wp-block-button__link wp-element-button"
       href="/configuration/">Primary Button</a>
  </div>
  <div class="wp-block-button is-style-secondary">
    <a class="wp-block-button__link wp-element-button"
       href="/configuration/">Secondary Button</a>
  </div>
  <div class="wp-block-button is-style-tertiary">
    <a class="wp-block-button__link wp-element-button"
       href="/configuration/">Tertiary Button</a>
  </div>
</div>
```
{% endcapture %}
{% capture details_buttons %}{% include components/details.html summary="Show code" content=code_buttons %}{% endcapture %}
{% include elements/alert.html style="example" content=details_buttons %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="4. Blockquote, Code Block & Verse" level="h2" %}

> Design systems succeed when semantic HTML works out of the box without requiring brittle wrapper markup for everyday prose.

```yaml
fau_theme:
  website_type: "chair"
  faculty: "tf"
```

<pre class="wp-block-verse">Verse block (&lt;pre class="wp-block-verse"&gt;):
  Preserves explicit indentation
  and line breaks for inscriptions or mottos.</pre>

{% capture code_quotes_verse %}
```markdown
> Design systems succeed when semantic HTML works out of the box
> without requiring brittle wrapper markup for everyday prose.

```yaml
fau_theme:
  website_type: "chair"
  faculty: "tf"
```

<pre class="wp-block-verse">Verse block (&lt;pre class="wp-block-verse"&gt;):
  Preserves explicit indentation
  and line breaks for inscriptions or mottos.</pre>
```
{% endcapture %}
{% capture details_quotes_verse %}{% include components/details.html summary="Show code" content=code_quotes_verse %}{% endcapture %}
{% include elements/alert.html style="example" content=details_quotes_verse %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="5. Tag Cloud (.wp-block-tag-cloud)" level="h2" %}

<p class="wp-block-tag-cloud">
  <a href="/archive/" class="tag-cloud-link">FAU-Elemental</a>
  <a href="/archive/" class="tag-cloud-link">Jekyll 4</a>
  <a href="/archive/" class="tag-cloud-link">RRZE Elements</a>
  <a href="/archive/" class="tag-cloud-link">Accessibility</a>
  <a href="/archive/" class="tag-cloud-link">Corporate Design</a>
</p>

{% capture code_tags %}
```html
<p class="wp-block-tag-cloud">
  <a href="/archive/" class="tag-cloud-link">FAU-Elemental</a>
  <a href="/archive/" class="tag-cloud-link">Jekyll 4</a>
  <a href="/archive/" class="tag-cloud-link">RRZE Elements</a>
  <a href="/archive/" class="tag-cloud-link">Accessibility</a>
  <a href="/archive/" class="tag-cloud-link">Corporate Design</a>
</p>
```
{% endcapture %}
{% capture details_tags %}{% include components/details.html summary="Show code" content=code_tags %}{% endcapture %}
{% include elements/alert.html style="example" content=details_tags %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="6. Dark Background Inversion (.wp-block-group.is-style-dark)" level="h2" %}

<div class="wp-block-group is-style-dark" markdown="1">
{% include components/meta-headline.html text="Headings, Prose, Buttons & Tags on Dark FAU-Blue" level="h3" %}

### Inverted Heading Level 3 (`###`)
#### Inverted Heading Level 4 (`####`)

<p class="is-style-intro-text">Wrapping standard Markdown or core HTML blocks inside <code>&lt;div class="wp-block-group is-style-dark" markdown="1"&gt;</code> automatically inverts headings, paragraphs, inline links, buttons, code blocks, and tag clouds.</p>

<p>Standard paragraph inside a dark group with <strong>bold</strong>, <em>italic</em>, and an <a href="/configuration/">inverted inline link</a>.</p>

<div class="wp-block-buttons is-layout-flex wp-block-buttons-is-layout-flex">
  <div class="wp-block-button">
    <a class="wp-block-button__link wp-element-button" href="/configuration/">Dark Primary</a>
  </div>
  <div class="wp-block-button is-style-secondary">
    <a class="wp-block-button__link wp-element-button" href="/configuration/">Dark Secondary</a>
  </div>
  <div class="wp-block-button is-style-tertiary">
    <a class="wp-block-button__link wp-element-button" href="/configuration/">Dark Tertiary</a>
  </div>
</div>

<p class="wp-block-tag-cloud">
  <a href="/archive/" class="tag-cloud-link">Dark Tag One</a>
  <a href="/archive/" class="tag-cloud-link">Dark Tag Two</a>
  <a href="/archive/" class="tag-cloud-link">Dark Tag Three</a>
</p>
</div>

{% capture code_dark_typo %}
```html
<div class="wp-block-group is-style-dark" markdown="1">
{% raw %}{% include components/meta-headline.html
   text="Headings, Prose, Buttons & Tags on Dark FAU-Blue"
   level="h3"
%}{% endraw %}

### Inverted Heading Level 3 (`###`)
#### Inverted Heading Level 4 (`####`)

<p class="is-style-intro-text">
  Wrapping standard Markdown or core HTML blocks inside
  <code>&lt;div class="wp-block-group is-style-dark" markdown="1"&gt;</code>
  inverts headings, paragraphs, links, buttons, and tag clouds.
</p>

<div class="wp-block-buttons is-layout-flex wp-block-buttons-is-layout-flex">
  <div class="wp-block-button">
    <a class="wp-block-button__link wp-element-button"
       href="/configuration/">Dark Primary</a>
  </div>
  <div class="wp-block-button is-style-secondary">
    <a class="wp-block-button__link wp-element-button"
       href="/configuration/">Dark Secondary</a>
  </div>
  <div class="wp-block-button is-style-tertiary">
    <a class="wp-block-button__link wp-element-button"
       href="/configuration/">Dark Tertiary</a>
  </div>
</div>

<p class="wp-block-tag-cloud">
  <a href="/archive/" class="tag-cloud-link">Dark Tag One</a>
  <a href="/archive/" class="tag-cloud-link">Dark Tag Two</a>
  <a href="/archive/" class="tag-cloud-link">Dark Tag Three</a>
</p>
</div>
```
{% endcapture %}
{% capture details_dark_typo %}{% include components/details.html summary="Show code" content=code_dark_typo %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark_typo %}


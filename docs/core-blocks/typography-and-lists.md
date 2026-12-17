---
layout: page
title: "Typography & Lists"
permalink: /core-blocks/typography-and-lists/
---

{% include components/meta-headline.html text="1. Paragraph Styles (Intro, Standard & Small)" level="h2" %}

<p class="is-style-intro-text">This is an intro paragraph (<code>.is-style-intro-text</code>), designed for lead summaries at the top of articles and documentation pages.</p>

This is a standard Markdown paragraph demonstrating default body font size, line height, inline `code` formatting, **bold emphasis**, *italic emphasis*, and [standard inline hyperlinks](/configuration/).

<p class="is-style-small-text">This is a small-text paragraph (<code>.is-style-small-text</code>), suited for footnotes, figure notes, or secondary metadata.</p>

{% include components/meta-headline.html text="2. Headings Hierarchy (H2–H6)" level="h2" %}

## Heading Level 2 (`##`)
### Heading Level 3 (`###`)
#### Heading Level 4 (`####`)
##### Heading Level 5 (`#####`)
###### Heading Level 6 (`######`)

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

{% include components/meta-headline.html text="4. Lists (Unordered, Ordered & Nested)" level="h2" %}

* Top-level unordered item one
* Top-level unordered item two with nested sub-items:
  * Second-level bullet item A
  * Second-level bullet item B
* Top-level unordered item three

1. First ordered step in a sequence
2. Second ordered step in a sequence
3. Third ordered step in a sequence

{% include components/meta-headline.html text="5. Blockquote, Code & Verse" level="h2" %}

> Design systems succeed when semantic HTML works out of the box without requiring brittle wrapper markup for everyday prose.

```yaml
fau_theme:
  website_type: "chair"
  faculty: "tf"
```

<pre class="wp-block-verse">Verse block (&lt;pre class="wp-block-verse"&gt;):
  Preserves explicit indentation
  and line breaks for inscriptions or mottos.</pre>

{% include components/meta-headline.html text="6. Tag Cloud (.wp-block-tag-cloud)" level="h2" %}

<p class="wp-block-tag-cloud">
  <a href="/archive/" class="tag-cloud-link">FAU-Elemental</a>
  <a href="/archive/" class="tag-cloud-link">Jekyll 4</a>
  <a href="/archive/" class="tag-cloud-link">RRZE Elements</a>
  <a href="/archive/" class="tag-cloud-link">Accessibility</a>
  <a href="/archive/" class="tag-cloud-link">Corporate Design</a>
</p>

{% include components/meta-headline.html text="7. Dark Group Inversion (.wp-block-group.is-style-dark)" level="h2" %}

<div class="wp-block-group is-style-dark" markdown="1">
{% include components/meta-headline.html text="Typography & Buttons Inside a Dark Group" level="h3" %}

<p class="is-style-intro-text">Wrapping standard Markdown or core blocks inside <code>&lt;div class="wp-block-group is-style-dark"&gt;</code> automatically inverts text, links, buttons, and tag clouds.</p>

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


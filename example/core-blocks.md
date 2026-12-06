---
layout: page
title: "Core Blocks Showcase"
permalink: /core-blocks/
---

{% include components/meta-headline.html text="1. Paragraph Styles (Intro, Standard & Small Text)" level="h2" %}

<p class="is-style-intro-text">This is an intro paragraph (<code>.is-style-intro-text</code>), designed for lead summaries at the top of articles and research pages.</p>

This is a standard Markdown paragraph. Any normal Markdown text written inside a page or post automatically inherits FAU-Elemental's typography, line height, and link styles.

<p class="is-style-small-text">This is a small-text paragraph (<code>.is-style-small-text</code>), suited for footnotes, legal notices, or secondary metadata.</p>

{% include components/meta-headline.html text="2. Headings (H2–H6)" level="h2" %}

## Heading Level 2 (`##`)
### Heading Level 3 (`###`)
#### Heading Level 4 (`####`)
##### Heading Level 5 (`#####`)
###### Heading Level 6 (`######`)

{% include components/meta-headline.html text="3. Buttons (Primary, Secondary & Tertiary)" level="h2" %}

<div class="wp-block-buttons is-layout-flex wp-block-buttons-is-layout-flex">
<div class="wp-block-button">
<a class="wp-block-button__link wp-element-button" href="/research/">Primary Button (Default)</a>
</div>
<div class="wp-block-button is-style-secondary">
<a class="wp-block-button__link wp-element-button" href="/research/">Secondary Button (.is-style-secondary)</a>
</div>
<div class="wp-block-button is-style-tertiary">
<a class="wp-block-button__link wp-element-button" href="/research/">Tertiary Link (.is-style-tertiary)</a>
</div>
</div>

{% include components/meta-headline.html text="4. Lists (Unordered, Ordered & Nested)" level="h2" %}

* Fault-tolerant consensus protocols for edge clusters
* Energy-proportional scheduling in heterogeneous data centers
  * Hardware-level power telemetry
  * Workload-aware DVFS policies
* Deterministic real-time communication

1. Submit your thesis topic proposal to your advisor.
2. Register the topic officially with the Examinations Office.
3. Present interim findings at the chair colloquium.

{% include components/meta-headline.html text="5. Tables" level="h2" %}

| Course Code | Title | Semester | ECTS |
| :--- | :--- | :--- | :--- |
| CS-4101 | Distributed Systems Architecture | Winter | 5.0 |
| CS-4205 | Cloud-Native Infrastructure & Edge Computing | Summer | 5.0 |
| CS-4310 | Seminar on Resilient Computing | Winter / Summer | 2.5 |

{% include components/meta-headline.html text="6. Code & Verse Blocks" level="h2" %}

```yaml
# Customize faculty & organization colors in _config.yml
fau_theme:
  website_type: "chair"   # fau | faculty | chair | other | cooperation
  faculty: "tf"           # phil | rw | med | nat | tf
```

<pre class="wp-block-verse">This is a Verse block (<code>&lt;pre class="wp-block-verse"&gt;</code>), preserving line breaks and whitespace for poetry, mottos, or formatted inscriptions.</pre>

{% include components/meta-headline.html text="7. Separator & Spacer" level="h2" %}

Content above the separator (`<hr class="wp-block-separator">`).

<hr class="wp-block-separator"/>

Content below the separator, followed by a 40px `.wp-block-spacer`.

<div style="height:40px" aria-hidden="true" class="wp-block-spacer"></div>

{% include components/meta-headline.html text="8. Media & Text (Left & Right)" level="h2" %}

<div class="wp-block-media-text is-stacked-on-mobile">
<figure class="wp-block-media-text__media">
<img src="{{ '/assets/images/hero-faculty-tf.webp' | relative_url }}" alt="Südgelände Campus" loading="lazy"/>
</figure>
<div class="wp-block-media-text__content">
<h3>Media on the Left (Default)</h3>
<p>Use <code>.wp-block-media-text</code> to pair an image with structured text side-by-side, stacking automatically on mobile viewports.</p>
<div class="wp-block-buttons">
<div class="wp-block-button is-style-tertiary">
<a class="wp-block-button__link wp-element-button" href="/research/">Learn more</a>
</div>
</div>
</div>
</div>

<div class="wp-block-media-text has-media-on-the-right is-stacked-on-mobile">
<figure class="wp-block-media-text__media">
<img src="{{ '/assets/images/hero-portal.webp' | relative_url }}" alt="Students at FAU" loading="lazy"/>
</figure>
<div class="wp-block-media-text__content">
<h3>Media on the Right (<code>.has-media-on-the-right</code>)</h3>
<p>Add <code>.has-media-on-the-right</code> to flip the image to the right column while keeping the same responsive mobile stacking.</p>
</div>
</div>

{% include components/meta-headline.html text="9. Multi-Column Layout (.wp-block-columns)" level="h2" %}

<div class="wp-block-columns">
<div class="wp-block-column">
<h3>Column One</h3>
<p>Core columns use <code>.wp-block-columns</code> and <code>.wp-block-column</code> from WordPress block-library.</p>
</div>
<div class="wp-block-column">
<h3>Column Two</h3>
<p>Equal-width columns automatically adapt to tablet and mobile screens.</p>
</div>
<div class="wp-block-column">
<h3>Column Three</h3>
<p>Any Markdown or HTML content can be placed inside each column.</p>
</div>
</div>

{% include components/meta-headline.html text="10. Tag Cloud (.wp-block-tag-cloud)" level="h2" %}

<p class="wp-block-tag-cloud">
<a href="/news/" class="tag-cloud-link">Distributed Systems</a>
<a href="/news/" class="tag-cloud-link">Edge Computing</a>
<a href="/news/" class="tag-cloud-link">Fault Tolerance</a>
<a href="/news/" class="tag-cloud-link">DFG Grants</a>
<a href="/news/" class="tag-cloud-link">Green IT</a>
</p>

{% include components/meta-headline.html text="11. Dark Group Customization (.wp-block-group.is-style-dark)" level="h2" %}

<div class="wp-block-group is-style-dark" markdown="1">
{% include components/meta-headline.html text="Core Blocks Inside a Dark Section" level="h3" %}

<p class="is-style-intro-text">Wrapping any core blocks inside <code>&lt;div class="wp-block-group is-style-dark"&gt;</code> automatically inverts headings, paragraphs, lists, tables, code blocks, separators, buttons, and tag clouds.</p>

<div class="wp-block-buttons is-layout-flex wp-block-buttons-is-layout-flex">
<div class="wp-block-button">
<a class="wp-block-button__link wp-element-button" href="/research/">Dark Primary</a>
</div>
<div class="wp-block-button is-style-secondary">
<a class="wp-block-button__link wp-element-button" href="/research/">Dark Secondary</a>
</div>
<div class="wp-block-button is-style-tertiary">
<a class="wp-block-button__link wp-element-button" href="/research/">Dark Tertiary</a>
</div>
</div>

<hr class="wp-block-separator"/>

<p class="wp-block-tag-cloud">
<a href="/news/" class="tag-cloud-link">Cloud Infrastructure</a>
<a href="/news/" class="tag-cloud-link">Consensus</a>
<a href="/news/" class="tag-cloud-link">Erlangen</a>
</p>
</div>


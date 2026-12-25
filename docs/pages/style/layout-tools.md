---
layout: page
title: "Layout Tools"
permalink: /style/layout-tools/
---

{% include components/meta-headline.html text="1. Two-Column Layout (.wp-block-columns)" level="h2" %}

<div class="wp-block-columns">
  <div class="wp-block-column">
    <h3>Left Column (50%)</h3>
    <p>Two equal-width columns automatically stack on narrow mobile screens while maintaining consistent gutter spacing on tablet and desktop viewports.</p>
  </div>
  <div class="wp-block-column">
    <h3>Right Column (50%)</h3>
    <p>Ideal for side-by-side comparisons, split contact details, or pairing prose with structured lists.</p>
  </div>
</div>

{% capture code_cols_two %}
```html
<div class="wp-block-columns">
  <div class="wp-block-column">
    <h3>Left Column (50%)</h3>
    <p>Two equal-width columns automatically stack on narrow mobile
       screens while maintaining consistent gutter spacing.</p>
  </div>
  <div class="wp-block-column">
    <h3>Right Column (50%)</h3>
    <p>Ideal for side-by-side comparisons, split contact details,
       or pairing prose with structured lists.</p>
  </div>
</div>
```
{% endcapture %}
{% capture details_cols_two %}{% include components/details.html summary="Show code" content=code_cols_two %}{% endcapture %}
{% include elements/alert.html style="example" content=details_cols_two %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="2. Three-Column Layout (.wp-block-columns)" level="h2" %}

<div class="wp-block-columns">
  <div class="wp-block-column">
    <h3>Column One</h3>
    <p>First column in a 3-column split.</p>
  </div>
  <div class="wp-block-column">
    <h3>Column Two</h3>
    <p>Second column in a 3-column split.</p>
  </div>
  <div class="wp-block-column">
    <h3>Column Three</h3>
    <p>Third column in a 3-column split.</p>
  </div>
</div>

{% capture code_cols_three %}
```html
<div class="wp-block-columns">
  <div class="wp-block-column">
    <h3>Column One</h3>
    <p>First column in a 3-column split.</p>
  </div>
  <div class="wp-block-column">
    <h3>Column Two</h3>
    <p>Second column in a 3-column split.</p>
  </div>
  <div class="wp-block-column">
    <h3>Column Three</h3>
    <p>Third column in a 3-column split.</p>
  </div>
</div>
```
{% endcapture %}
{% capture details_cols_three %}{% include components/details.html summary="Show code" content=code_cols_three %}{% endcapture %}
{% include elements/alert.html style="example" content=details_cols_three %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="3. Media & Text — Media on the Left (.wp-block-media-text)" level="h2" %}

<div class="wp-block-media-text is-stacked-on-mobile">
  <figure class="wp-block-media-text__media">
    <img src="{{ '/assets/images/hero-faculty-tf.webp' | relative_url }}" alt="Südgelände Campus" loading="lazy"/>
  </figure>
  <div class="wp-block-media-text__content">
    <h3>Media on the Left (Default)</h3>
    <p>Pairs a feature image on the left with structured prose and call-to-action buttons on the right. This component is also available as an include component: </p>
    <div class="wp-block-buttons">
      <div class="wp-block-button is-style-tertiary">
        <a class="wp-block-button__link wp-element-button" href="/includes/media-text/">Inspect Includes</a>
      </div>
    </div>
  </div>
</div>

{% capture code_media_left %}
```html
<div class="wp-block-media-text is-stacked-on-mobile">
  <figure class="wp-block-media-text__media">
    <img src="{% raw %}{{ '/assets/images/hero-faculty-tf.webp' | relative_url }}{% endraw %}"
         alt="Südgelände Campus" loading="lazy"/>
  </figure>
  <div class="wp-block-media-text__content">
    <h3>Media on the Left (Default)</h3>
    <p>Pairs a feature image on the left with structured prose
       and call-to-action buttons on the right.</p>
    <div class="wp-block-buttons">
      <div class="wp-block-button is-style-tertiary">
        <a class="wp-block-button__link wp-element-button"
           href="/includes/">Inspect Includes</a>
      </div>
    </div>
  </div>
</div>
```
{% endcapture %}
{% capture details_media_left %}{% include components/details.html summary="Show code" content=code_media_left %}{% endcapture %}
{% include elements/alert.html style="example" content=details_media_left %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="4. Media & Text — Media on the Right (.has-media-on-the-right)" level="h2" %}

<div class="wp-block-media-text has-media-on-the-right is-stacked-on-mobile">
  <figure class="wp-block-media-text__media">
    <img src="{{ '/assets/images/hero-portal.webp' | relative_url }}" alt="Students at FAU" loading="lazy"/>
  </figure>
  <div class="wp-block-media-text__content">
    <h3>Media on the Right (<code>.has-media-on-the-right</code>)</h3>
    <p>Flips the image to the right side on desktop while still stacking image-first on mobile screens.</p>
  </div>
</div>

{% capture code_media_right %}
```html
<div class="wp-block-media-text has-media-on-the-right is-stacked-on-mobile">
  <figure class="wp-block-media-text__media">
    <img src="{% raw %}{{ '/assets/images/hero-portal.webp' | relative_url }}{% endraw %}"
         alt="Students at FAU" loading="lazy"/>
  </figure>
  <div class="wp-block-media-text__content">
    <h3>Media on the Right (<code>.has-media-on-the-right</code>)</h3>
    <p>Flips the image to the right side on desktop while still
       stacking image-first on mobile screens.</p>
  </div>
</div>
```
{% endcapture %}
{% capture details_media_right %}{% include components/details.html summary="Show code" content=code_media_right %}{% endcapture %}
{% include elements/alert.html style="example" content=details_media_right %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="5. Separators (.wp-block-separator) & Spacers (.wp-block-spacer)" level="h2" %}

Paragraph above a standard `.wp-block-separator`.

<hr class="wp-block-separator"/>

Paragraph between the separator and a 48px `.wp-block-spacer`.

<div style="height:48px" aria-hidden="true" class="wp-block-spacer"></div>

Paragraph below the 48px spacer.

{% capture code_sep_spacer %}
```html
Paragraph above a standard `.wp-block-separator`.

<hr class="wp-block-separator"/>

Paragraph between the separator and a 48px `.wp-block-spacer`.

<div style="height:48px" aria-hidden="true" class="wp-block-spacer"></div>

Paragraph below the 48px spacer.
```
{% endcapture %}
{% capture details_sep_spacer %}{% include components/details.html summary="Show code" content=code_sep_spacer %}{% endcapture %}
{% include elements/alert.html style="example" content=details_sep_spacer %}

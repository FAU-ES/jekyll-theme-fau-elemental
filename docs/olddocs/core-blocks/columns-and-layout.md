---
layout: page
title: "Columns & Layout"
permalink: /core-blocks/columns-and-layout/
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

{% include components/meta-headline.html text="3. Media & Text — Left vs. Right (.wp-block-media-text)" level="h2" %}

<div class="wp-block-media-text is-stacked-on-mobile">
  <figure class="wp-block-media-text__media">
    <img src="{{ '/assets/images/hero-faculty-tf.webp' | relative_url }}" alt="Südgelände Campus" loading="lazy"/>
  </figure>
  <div class="wp-block-media-text__content">
    <h3>Media on the Left (Default)</h3>
    <p>Pairs a feature image on the left with structured prose and call-to-action buttons on the right.</p>
    <div class="wp-block-buttons">
      <div class="wp-block-button is-style-tertiary">
        <a class="wp-block-button__link wp-element-button" href="/components/">Inspect Components</a>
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
    <p>Flips the image to the right side on desktop while still stacking image-first on mobile screens.</p>
  </div>
</div>


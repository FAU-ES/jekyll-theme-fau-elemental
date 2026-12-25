---
layout: page
title: "Tables"
permalink: /style/tables/
---

{% include components/meta-headline.html text="1. Standard Markdown Data Table" level="h2" %}

| Component Family | Include Directory | Upstream Source |
| :--- | :--- | :--- |
| Heroes & Theme Components | `_includes/components/` | `FAU-Elemental` |
| Elements Blocks | `_includes/elements/` | `rrze-elements-blocks` |
| Legal Templates | `_includes/{imprint,privacy,accessibility}/` | `rrze-legal` |
| Two-Click Embeds | `_includes/misc/` | `jekyll-theme-fau-elemental` |

{% capture code_table_standard %}
```markdown
| Component Family | Include Directory | Upstream Source |
| :--- | :--- | :--- |
| Heroes & Theme Components | `_includes/components/` | `FAU-Elemental` |
| Elements Blocks | `_includes/elements/` | `rrze-elements-blocks` |
| Legal Templates | `_includes/{imprint,privacy,accessibility}/` | `rrze-legal` |
| Two-Click Embeds | `_includes/misc/` | `jekyll-theme-fau-elemental` |
```
{% endcapture %}
{% capture details_table_standard %}{% include components/details.html summary="Show code" content=code_table_standard %}{% endcapture %}
{% include elements/alert.html style="example" content=details_table_standard %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="2. Wide Multi-Column Table (Horizontal Scroll & Alignment Check)" level="h2" %}

| Faculty Code | English Name | German Name | Accent Role | Hero Asset |
| :--- | :--- | :--- | :--- | :--- |
| `phil` | Humanities, Social Sciences & Theology | Philosophische Fakultät und Fachbereich Theologie | Faculty Accent | `hero-faculty-phil.webp` |
| `rw` | Business, Economics & Law | Rechts- und Wirtschaftswissenschaftliche Fakultät | Faculty Accent | `hero-faculty-rw.webp` |
| `med` | Medicine | Medizinische Fakultät | Faculty Accent | `hero-faculty.webp` |
| `nat` | Sciences | Naturwissenschaftliche Fakultät | Faculty Accent | `hero-faculty.webp` |
| `tf` | Engineering | Technische Fakultät | Faculty Accent | `hero-faculty-tf.webp` |

{% capture code_table_wide %}
```markdown
| Faculty Code | English Name | German Name | Accent Role | Hero Asset |
| :--- | :--- | :--- | :--- | :--- |
| `phil` | Humanities, Social Sciences & Theology | Philosophische Fakultät und Fachbereich Theologie | Faculty Accent | `hero-faculty-phil.webp` |
| `rw` | Business, Economics & Law | Rechts- und Wirtschaftswissenschaftliche Fakultät | Faculty Accent | `hero-faculty-rw.webp` |
| `med` | Medicine | Medizinische Fakultät | Faculty Accent | `hero-faculty.webp` |
| `nat` | Sciences | Naturwissenschaftliche Fakultät | Faculty Accent | `hero-faculty.webp` |
| `tf` | Engineering | Technische Fakultät | Faculty Accent | `hero-faculty-tf.webp` |
```
{% endcapture %}
{% capture details_table_wide %}{% include components/details.html summary="Show code" content=code_table_wide %}{% endcapture %}
{% include elements/alert.html style="example" content=details_table_wide %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="3. Structured HTML Table With Caption & Footer (figure.wp-block-table)" level="h2" %}

<div class="wp-block-table-wrapper">
  <figure class="wp-block-table footer-active">
    <table>
      <thead>
        <tr>
          <th>Semester</th>
          <th>Lecture Period</th>
          <th>Application Deadline</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td>Winter 2026/27</td>
          <td>12 Oct 2026 – 05 Feb 2027</td>
          <td>15 Jul 2026</td>
        </tr>
        <tr>
          <td>Summer 2027</td>
          <td>12 Apr 2027 – 16 Jul 2027</td>
          <td>15 Jan 2027</td>
        </tr>
      </tbody>
      <tfoot>
        <tr>
          <td colspan="3">Source: FAU Academic Calendar — dates subject to program-specific rules.</td>
        </tr>
      </tfoot>
    </table>
    <figcaption class="wp-element-caption">Table 1: FAU-Elemental structured table with <code>&lt;thead&gt;</code>, zebra-striped <code>&lt;tbody&gt;</code>, <code>&lt;tfoot&gt;</code>, and <code>&lt;figcaption&gt;</code>.</figcaption>
  </figure>
</div>

{% capture code_table_html %}
```html
<div class="wp-block-table-wrapper">
  <figure class="wp-block-table footer-active">
    <table>
      <thead>
        <tr>
          <th>Semester</th>
          <th>Lecture Period</th>
          <th>Application Deadline</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td>Winter 2026/27</td>
          <td>12 Oct 2026 – 05 Feb 2027</td>
          <td>15 Jul 2026</td>
        </tr>
        <tr>
          <td>Summer 2027</td>
          <td>12 Apr 2027 – 16 Jul 2027</td>
          <td>15 Jan 2027</td>
        </tr>
      </tbody>
      <tfoot>
        <tr>
          <td colspan="3">Source: FAU Academic Calendar.</td>
        </tr>
      </tfoot>
    </table>
    <figcaption class="wp-element-caption">
      Table 1: Structured table with footer and caption.
    </figcaption>
  </figure>
</div>
```
{% endcapture %}
{% capture details_table_html %}{% include components/details.html summary="Show code" content=code_table_html %}{% endcapture %}
{% include elements/alert.html style="example" content=details_table_html %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="4. Dark Mode Table (.wp-block-group.is-style-dark)" level="h2" %}

<div class="wp-block-group is-style-dark">
  <div class="wp-block-table-wrapper">
    <figure class="wp-block-table footer-active">
      <table>
        <thead>
          <tr>
            <th>Token</th>
            <th>Hex Value</th>
            <th>Role</th>
          </tr>
        </thead>
        <tbody>
          <tr>
            <td><code>--FAU-Col-FAU-Blau-100</code></td>
            <td><code>#04316a</code></td>
            <td>Primary dark section surface</td>
          </tr>
          <tr>
            <td><code>--FAU-Col-FAU-Dunkelblau-100</code></td>
            <td><code>#041e42</code></td>
            <td>Alternating dark table row</td>
          </tr>
        </tbody>
        <tfoot>
          <tr>
            <td colspan="3">Inverted header, alternating dark rows, and white border tokens.</td>
          </tr>
        </tfoot>
      </table>
    </figure>
  </div>
</div>

{% capture code_table_dark %}
```html
<div class="wp-block-group is-style-dark">
  <div class="wp-block-table-wrapper">
    <figure class="wp-block-table footer-active">
      <table>
        <thead>
          <tr>
            <th>Token</th>
            <th>Hex Value</th>
            <th>Role</th>
          </tr>
        </thead>
        <tbody>
          <tr>
            <td><code>--FAU-Col-FAU-Blau-100</code></td>
            <td><code>#04316a</code></td>
            <td>Primary dark section surface</td>
          </tr>
          <tr>
            <td><code>--FAU-Col-FAU-Dunkelblau-100</code></td>
            <td><code>#041e42</code></td>
            <td>Alternating dark table row</td>
          </tr>
        </tbody>
        <tfoot>
          <tr>
            <td colspan="3">Inverted header and dark rows.</td>
          </tr>
        </tfoot>
      </table>
    </figure>
  </div>
</div>
```
{% endcapture %}
{% capture details_table_dark %}{% include components/details.html summary="Show code" content=code_table_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_table_dark %}


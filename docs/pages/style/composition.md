---
layout: page
title: "Composition"
permalink: /style/composition/
comp_facts:
  - number: "40,000"
    label: "Students across 5 faculties"
    symbol: "groups"
  - number: "270+"
    label: "Degree programs offered"
    symbol: "school"
  - number: "1743"
    label: "Year founded in Erlangen"
    symbol: "building-columns"
comp_counter:
  - number: "5"
    title: "Faculties"
  - number: "260"
    title: "Chairs & Institutes"
  - number: "650+"
    title: "Partner Universities"
comp_logos:
  - image: "/assets/images/logo.svg"
    alt: "FAU Erlangen-Nürnberg"
    url: "https://fau.eu"
    width: 150
    height: 58
  - image: "/assets/images/logo-1.webp"
    alt: "Partner Institution 1"
    url: "https://fau.eu"
  - image: "/assets/images/logo-2.webp"
    alt: "Partner Institution 2"
    url: "https://fau.eu"
comp_logos_dark:
  - image: "/assets/images/Logo-white.svg"
    alt: "FAU Erlangen-Nürnberg"
    url: "https://fau.eu"
    width: 150
    height: 58
  - image: "/assets/images/logo-1.webp"
    alt: "Partner Institution 1"
    url: "https://fau.eu"
  - image: "/assets/images/logo-2.webp"
    alt: "Partner Institution 2"
    url: "https://fau.eu"
comp_social:
  - name: "GitHub"
    platform: "github"
    url: "https://github.com"
  - name: "Bluesky"
    platform: "bluesky"
    url: "https://bsky.app"
  - name: "LinkedIn"
    platform: "linkedin"
    url: "https://linkedin.com"
---

{% include components/meta-headline.html text="1. Meta Headline + Intro Paragraph + Action Buttons" level="h2" %}

{% include components/meta-headline.html text="Department of Computer Science" level="h3" %}

<p class="is-style-intro-text">Advancing foundational algorithms, dependable distributed systems, and human-centered artificial intelligence across Erlangen and Nürnberg.</p>

<div class="wp-block-buttons is-layout-flex wp-block-buttons-is-layout-flex">
  <div class="wp-block-button">
    <a class="wp-block-button__link wp-element-button" href="/includes/">Explore Research Groups</a>
  </div>
  <div class="wp-block-button is-style-secondary">
    <a class="wp-block-button__link wp-element-button" href="/configuration/">Degree Programs</a>
  </div>
</div>

{% capture code_c01 %}
```liquid
{% raw %}{% include components/meta-headline.html
   text="Department of Computer Science" level="h3" %}

<p class="is-style-intro-text">
  Advancing foundational algorithms, dependable distributed
  systems, and human-centered AI across Erlangen and Nürnberg.
</p>

<div class="wp-block-buttons is-layout-flex wp-block-buttons-is-layout-flex">
  <div class="wp-block-button">
    <a class="wp-block-button__link wp-element-button"
       href="/includes/">Explore Research Groups</a>
  </div>
  <div class="wp-block-button is-style-secondary">
    <a class="wp-block-button__link wp-element-button"
       href="/configuration/">Degree Programs</a>
  </div>
</div>{% endraw %}
```
{% endcapture %}
{% capture details_c01 %}{% include components/details.html summary="Show code" content=code_c01 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c01 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="2. Meta Headline + Facts Grid + Call to Action" level="h2" %}

{% include components/meta-headline.html text="Key Figures at a Glance" level="h3" %}
{% include elements/facts-grid.html items=page.comp_facts %}
{% include elements/cta.html
   title="Join Our Doctoral School"
   text="Applications for structured PhD fellowships are open year-round."
   button_text="Apply Online"
   button_url="/includes/cta/"
%}

{% capture code_c02 %}
```liquid
{% raw %}{% include components/meta-headline.html
   text="Key Figures at a Glance" level="h3" %}
{% include elements/facts-grid.html items=page.comp_facts %}
{% include elements/cta.html
   title="Join Our Doctoral School"
   text="Applications for structured PhD fellowships are open."
   button_text="Apply Online"
   button_url="/includes/cta/"
%}{% endraw %}
```
{% endcapture %}
{% capture details_c02 %}{% include components/details.html summary="Show code" content=code_c02 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c02 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="3. Nested Include: Icon Tag Inside Captured Alert Content" level="h2" %}

{% capture c03_alert %}
{% icon name="symbols/verified" size="1.25rem" %} **Verified Open-Source Release:** Download the latest release archive from [GitHub](https://github.com) {% icon name="brands/github" %} or inspect the repository changelog.
{% endcapture %}
{% include elements/alert.html style="success" content=c03_alert %}

{% capture code_c03 %}
```liquid
{% raw %}{% capture c03_alert %}
{% icon name="symbols/verified" size="1.25rem" %} **Verified Release:**
Download the latest archive from [GitHub](https://github.com)
{% icon name="brands/github" %} or inspect the changelog.
{% endcapture %}

{% include elements/alert.html style="success" content=c03_alert %}{% endraw %}
```
{% endcapture %}
{% capture details_c03 %}{% include components/details.html summary="Show code" content=code_c03 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c03 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="4. Nested Include: Table + Notice Inside Accordion Item" level="h2" %}

{% capture c04_panel %}
Review the semester schedule below before registering for examinations:

| Phase | Date Window |
| :--- | :--- |
| Course Registration | 01 Oct – 20 Oct |
| Exam Registration | 15 Nov – 05 Dec |

{% include elements/notice.html style="info" content="Late registrations require approval from the Examination Board." %}
{% endcapture %}

{% include elements/accordion.html summary="Semester Registration Schedule & Rules" content=c04_panel open=true %}

{% capture code_c04 %}
```liquid
{% raw %}{% capture c04_panel %}
Review the semester schedule below before registering:

| Phase | Date Window |
| :--- | :--- |
| Course Registration | 01 Oct – 20 Oct |
| Exam Registration | 15 Nov – 05 Dec |

{% include elements/notice.html
   style="info"
   content="Late registrations require Examination Board approval."
%}
{% endcapture %}

{% include elements/accordion.html
   summary="Semester Registration Schedule & Rules"
   content=c04_panel
   open=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_c04 %}{% include components/details.html summary="Show code" content=code_c04 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c04 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="5. Nested Include: Mini List File Inside Details Disclosure" level="h2" %}

{% capture c05_downloads %}
All official PDF templates and style guides are bundled below:

{% include components/mini-list-file.html
   title="FAU Corporate Design Guidelines (PDF)"
   url="/assets/images/logo-print.svg"
   description="Vector wordmarks and print layout specifications"
%}
{% endcapture %}

{% include components/details.html summary="Download Official Media & Design Assets" content=c05_downloads %}

{% capture code_c05 %}
```liquid
{% raw %}{% capture c05_downloads %}
All official templates and style guides are bundled below:

{% include components/mini-list-file.html
   title="FAU Corporate Design Guidelines (PDF)"
   url="/assets/images/logo-print.svg"
   description="Vector wordmarks and print layout specifications"
%}
{% endcapture %}

{% include components/details.html
   summary="Download Official Media & Design Assets"
   content=c05_downloads
%}{% endraw %}
```
{% endcapture %}
{% capture details_c05 %}{% include components/details.html summary="Show code" content=code_c05 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c05 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="6. Nested Include: Iconbox + Buttons Inside Tabs" level="h2" %}

{% capture c06_tab1 %}
{% include elements/iconbox.html
   title="B.Sc. Computational Engineering"
   symbol="solid laptop-code"
   text="Six-semester interdisciplinary bachelor program combining simulation, mathematics, and engineering."
%}
{% endcapture %}

{% capture c06_tab2 %}
{% include elements/iconbox.html
   title="M.Sc. Data Science"
   symbol="symbols science"
   text="Four-semester research-oriented master program in statistical learning and scalable analytics."
%}
{% endcapture %}

{% include elements/tabs.html
   tab1_title="Bachelor Programs"
   tab1_content=c06_tab1
   tab2_title="Master Programs"
   tab2_content=c06_tab2
%}

{% capture code_c06 %}
```liquid
{% raw %}{% capture c06_tab1 %}
{% include elements/iconbox.html
   title="B.Sc. Computational Engineering"
   symbol="solid laptop-code"
   text="Six-semester interdisciplinary bachelor program."
%}
{% endcapture %}

{% capture c06_tab2 %}
{% include elements/iconbox.html
   title="M.Sc. Data Science"
   symbol="symbols science"
   text="Four-semester research-oriented master program."
%}
{% endcapture %}

{% include elements/tabs.html
   tab1_title="Bachelor Programs" tab1_content=c06_tab1
   tab2_title="Master Programs" tab2_content=c06_tab2
%}{% endraw %}
```
{% endcapture %}
{% capture details_c06 %}{% include components/details.html summary="Show code" content=code_c06 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c06 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="7. Two-Column Layout Combining Info Card & Arrow List" level="h2" %}

<div class="wp-block-columns">
  <div class="wp-block-column">
    {% include elements/info-card.html
       title="Student Service Center"
       text="Central advisory office for prospective and enrolled students at Schlossplatz 4."
       button_text="Contact Advisors"
       button_url="/includes/info-card/"
    %}
  </div>
  <div class="wp-block-column">
    <h3>Quick Links & Services</h3>
    <ul class="wp-block-list list-icons">
      <li><a href="/includes/">Application & Admission Portal</a></li>
      <li><a href="/includes/">Semester Dates & Deadlines</a></li>
      <li><a href="/includes/">International Exchange Office</a></li>
      <li><a href="/includes/">Examination & Study Regulations</a></li>
    </ul>
  </div>
</div>

{% capture code_c07 %}
```html
<div class="wp-block-columns">
  <div class="wp-block-column">
{% raw %}    {% include elements/info-card.html
       title="Student Service Center"
       text="Central advisory office at Schlossplatz 4."
       button_text="Contact Advisors"
       button_url="/includes/info-card/"
    %}{% endraw %}
  </div>
  <div class="wp-block-column">
    <h3>Quick Links & Services</h3>
    <ul class="wp-block-list list-icons">
      <li><a href="/includes/">Application Portal</a></li>
      <li><a href="/includes/">Semester Dates</a></li>
      <li><a href="/includes/">International Office</a></li>
    </ul>
  </div>
</div>
```
{% endcapture %}
{% capture details_c07 %}{% include components/details.html summary="Show code" content=code_c07 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c07 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="8. Three-Column Iconbox Grid (.wp-block-columns + iconbox.html)" level="h2" %}

<div class="wp-block-columns">
  <div class="wp-block-column">
    {% include elements/iconbox.html title="Innovation" symbol="fau-icons/fau_developing" text="Translating basic discoveries into real-world impact." %}
  </div>
  <div class="wp-block-column">
    {% include elements/iconbox.html title="Education" symbol="fau-icons/fau_understanding" text="Research-led teaching across 270+ degree programs." %}
  </div>
  <div class="wp-block-column">
    {% include elements/iconbox.html title="Progress" symbol="fau-icons/fau_engineering" text="Interdisciplinary collaboration across five faculties." %}
  </div>
</div>

{% capture code_c08 %}
```html
<div class="wp-block-columns">
  <div class="wp-block-column">
{% raw %}    {% include elements/iconbox.html
       title="Innovation" symbol="fau-icons/fau_developing"
       text="Translating basic discoveries into impact." %}{% endraw %}
  </div>
  <div class="wp-block-column">
{% raw %}    {% include elements/iconbox.html
       title="Education" symbol="fau-icons/fau_understanding"
       text="Research-led teaching across 270+ programs." %}{% endraw %}
  </div>
  <div class="wp-block-column">
{% raw %}    {% include elements/iconbox.html
       title="Progress" symbol="fau-icons/fau_engineering"
       text="Interdisciplinary collaboration across faculties." %}{% endraw %}
  </div>
</div>
```
{% endcapture %}
{% capture details_c08 %}{% include components/details.html summary="Show code" content=code_c08 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c08 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="9. Media & Text Paired With Arrow List & Tertiary Button" level="h2" %}

<div class="wp-block-media-text is-stacked-on-mobile">
  <figure class="wp-block-media-text__media">
    <img src="{{ '/assets/images/hero-faculty-tf.webp' | relative_url }}" alt="Südgelände Campus Erlangen" loading="lazy"/>
  </figure>
  <div class="wp-block-media-text__content">
    <h3>Südgelände Campus Erlangen</h3>
    <p>Home to the Faculty of Engineering and major natural science institutes in southern Erlangen.</p>
    <ul class="wp-block-list list-icons">
      <li>Modern cleanroom and robotics laboratories</li>
      <li>Direct S-Bahn and bus connections to Erlangen center</li>
    </ul>
    <div class="wp-block-buttons">
      <div class="wp-block-button is-style-tertiary">
        <a class="wp-block-button__link wp-element-button" href="/includes/image/">View Campus Media</a>
      </div>
    </div>
  </div>
</div>

{% capture code_c09 %}
```html
<div class="wp-block-media-text is-stacked-on-mobile">
  <figure class="wp-block-media-text__media">
    <img src="{% raw %}{{ '/assets/images/hero-faculty-tf.webp' | relative_url }}{% endraw %}"
         alt="Südgelände Campus Erlangen" loading="lazy"/>
  </figure>
  <div class="wp-block-media-text__content">
    <h3>Südgelände Campus Erlangen</h3>
    <p>Home to the Faculty of Engineering and science institutes.</p>
    <ul class="wp-block-list list-icons">
      <li>Modern cleanroom and robotics laboratories</li>
      <li>Direct S-Bahn and bus connections</li>
    </ul>
    <div class="wp-block-buttons">
      <div class="wp-block-button is-style-tertiary">
        <a class="wp-block-button__link wp-element-button"
           href="/includes/image/">View Campus Media</a>
      </div>
    </div>
  </div>
</div>
```
{% endcapture %}
{% capture details_c09 %}{% include components/details.html summary="Show code" content=code_c09 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c09 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="10. Scientific Image + Data Table + Separator" level="h2" %}

{% include components/image.html
   src="/assets/images/Default_FAU_Schloss_blau.webp"
   alt="Schloss Erlangen Elevation"
   caption="Figure 1: Schloss Erlangen central administration building."
   style="scientific"
%}

<hr class="wp-block-separator"/>

| Campus Location | Primary Faculties | City |
| :--- | :--- | :--- |
| Schlossplatz & City Center | Humanities, Sciences, Medicine | Erlangen |
| Südgelände | Engineering & Sciences | Erlangen |
| Findelgasse & Lange Gasse | Business, Economics & Law | Nürnberg |

{% capture code_c10 %}
```liquid
{% raw %}{% include components/image.html
   src="/assets/images/Default_FAU_Schloss_blau.webp"
   alt="Schloss Erlangen Elevation"
   caption="Figure 1: Schloss Erlangen central building."
   style="scientific"
%}

<hr class="wp-block-separator"/>

| Campus Location | Primary Faculties | City |
| :--- | :--- | :--- |
| Schlossplatz & City Center | Humanities, Sciences, Medicine | Erlangen |
| Südgelände | Engineering & Sciences | Erlangen |
| Findelgasse & Lange Gasse | Business, Economics & Law | Nürnberg |{% endraw %}
```
{% endcapture %}
{% capture details_c10 %}{% include components/details.html summary="Show code" content=code_c10 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c10 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="11. Global Search + Tag Cloud Discovery Band" level="h2" %}

{% include components/global-search.html
   heading="Search Documentation & Components"
   placeholder="Type a component name, token, or topic…"
   id="comp-search-band"
%}

<p class="wp-block-tag-cloud">
  <a href="/includes/accordion/" class="tag-cloud-link">Accordion</a>
  <a href="/includes/carousel/" class="tag-cloud-link">Carousel</a>
  <a href="/includes/facts-grid/" class="tag-cloud-link">Facts Grid</a>
  <a href="/includes/teaser-grid/" class="tag-cloud-link">Teaser Grid</a>
  <a href="/includes/timeline/" class="tag-cloud-link">Timeline</a>
</p>

{% capture code_c11 %}
```liquid
{% raw %}{% include components/global-search.html
   heading="Search Documentation & Components"
   placeholder="Type a component name, token, or topic…"
   id="comp-search-band"
%}

<p class="wp-block-tag-cloud">
  <a href="/includes/accordion/" class="tag-cloud-link">Accordion</a>
  <a href="/includes/carousel/" class="tag-cloud-link">Carousel</a>
  <a href="/includes/facts-grid/" class="tag-cloud-link">Facts Grid</a>
  <a href="/includes/teaser-grid/" class="tag-cloud-link">Teaser Grid</a>
  <a href="/includes/timeline/" class="tag-cloud-link">Timeline</a>
</p>{% endraw %}
```
{% endcapture %}
{% capture details_c11 %}{% include components/details.html summary="Show code" content=code_c11 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c11 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="12. Insertion Quote + Partner Logo Grid" level="h2" %}

{% include elements/insertion.html
   text="Knowledge in Motion — interdisciplinary research connecting fundamental science with engineering and medicine."
   author="Friedrich-Alexander-Universität Erlangen-Nürnberg"
%}

{% include components/logo-grid.html logos=page.comp_logos %}

{% capture code_c12 %}
```liquid
{% raw %}{% include elements/insertion.html
   text="Knowledge in Motion — interdisciplinary research connecting
         fundamental science with engineering and medicine."
   author="Friedrich-Alexander-Universität Erlangen-Nürnberg"
%}

{% include components/logo-grid.html logos=page.comp_logos %}{% endraw %}
```
{% endcapture %}
{% capture details_c12 %}{% include components/details.html summary="Show code" content=code_c12 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c12 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="13. Seamless Dark Section: Meta Headline + Intro + Counter + CTA" level="h2" %}

Wrapping multiple light components inside a single `<div class="wp-block-group is-style-dark" markdown="1">` creates one continuous full-bleed FAU-Blue section without vertical gaps between blocks.

<div class="wp-block-group is-style-dark" markdown="1">
{% include components/meta-headline.html text="Research Impact" level="h3" %}

<p class="is-style-intro-text">Combining multiple elements inside a single <code>.wp-block-group.is-style-dark</code> wrapper keeps background spacing unified across headings, counters, and calls to action.</p>

{% include elements/counter.html items=page.comp_counter %}

{% include elements/cta.html
   title="Explore Collaborative Research Centers"
   text="Discover DFG-funded transregional consortia coordinated at FAU."
   button_text="View Research Projects"
   button_url="/includes/counter/"
%}
</div>

{% capture code_c13 %}
```html
<div class="wp-block-group is-style-dark" markdown="1">
{% raw %}{% include components/meta-headline.html
   text="Research Impact" level="h3" %}

<p class="is-style-intro-text">
  Combining multiple elements inside a single
  <code>.wp-block-group.is-style-dark</code> wrapper keeps
  background spacing unified.
</p>

{% include elements/counter.html items=page.comp_counter %}

{% include elements/cta.html
   title="Explore Collaborative Research Centers"
   text="Discover DFG-funded consortia coordinated at FAU."
   button_text="View Research Projects"
   button_url="/includes/counter/"
%}{% endraw %}
</div>
```
{% endcapture %}
{% capture details_c13 %}{% include components/details.html summary="Show code" content=code_c13 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c13 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="14. Seamless Dark Section: Two-Column Lists + Details Disclosure" level="h2" %}

<div class="wp-block-group is-style-dark" markdown="1">
{% include components/meta-headline.html text="International Partnerships & FAQ" level="h3" %}

<div class="wp-block-columns">
  <div class="wp-block-column">
    <h4>Exchange Networks</h4>
    <ul class="wp-block-list list-icons">
      <li>Erasmus+ European University Alliances</li>
      <li>Bavarian Academic Center for Latin America</li>
      <li>Global Research Mobility Fellowships</li>
    </ul>
  </div>
  <div class="wp-block-column">
    <h4>Application Steps</h4>
    <ol class="wp-block-list">
      <li>Select partner institution and study plan</li>
      <li>Submit language certificate and transcript</li>
      <li>Confirm learning agreement prior to departure</li>
    </ol>
  </div>
</div>

{% include components/details.html
   summary="Who is eligible for Erasmus+ mobility grants?"
   content="All degree-seeking students enrolled at FAU who have completed at least two semesters of study are eligible to apply."
%}
</div>

{% capture code_c14 %}
```html
<div class="wp-block-group is-style-dark" markdown="1">
{% raw %}{% include components/meta-headline.html
   text="International Partnerships & FAQ" level="h3" %}{% endraw %}

<div class="wp-block-columns">
  <div class="wp-block-column">
    <h4>Exchange Networks</h4>
    <ul class="wp-block-list list-icons">
      <li>Erasmus+ European University Alliances</li>
      <li>Global Research Mobility Fellowships</li>
    </ul>
  </div>
  <div class="wp-block-column">
    <h4>Application Steps</h4>
    <ol class="wp-block-list">
      <li>Select partner institution</li>
      <li>Submit language certificate</li>
    </ol>
  </div>
</div>

{% raw %}{% include components/details.html
   summary="Who is eligible for Erasmus+ mobility grants?"
   content="All degree-seeking students enrolled at FAU."
%}{% endraw %}
</div>
```
{% endcapture %}
{% capture details_c14 %}{% include components/details.html summary="Show code" content=code_c14 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c14 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="15. Seamless Dark Section: White Logo Grid + Social Media Bar" level="h2" %}

<div class="wp-block-group is-style-dark" markdown="1">
{% include components/meta-headline.html text="Consortium Partners & Channels" level="h3" %}

<p>Use monochrome white SVG logos inside a unified dark section followed directly by social media channels and action links.</p>

{% include components/logo-grid.html logos=page.comp_logos_dark %}

{% include components/social-media-links.html links=page.comp_social %}
</div>

{% capture code_c15 %}
```html
<div class="wp-block-group is-style-dark" markdown="1">
{% raw %}{% include components/meta-headline.html
   text="Consortium Partners & Channels" level="h3" %}

<p>Use monochrome white SVG logos inside a unified dark section
   followed directly by social media channels.</p>

{% include components/logo-grid.html logos=page.comp_logos_dark %}

{% include components/social-media-links.html
   links=page.comp_social %}{% endraw %}
</div>
```
{% endcapture %}
{% capture details_c15 %}{% include components/details.html summary="Show code" content=code_c15 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c15 %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="16. Seamless Dark Section: Global Search + Dark Table + Buttons" level="h2" %}

<div class="wp-block-group is-style-dark" markdown="1">
{% include components/meta-headline.html text="Repository Lookup & Version Matrix" level="h3" %}

{% include components/global-search.html
   placeholder="Search documented components…"
   id="comp-dark-joint-search"
%}

<div class="wp-block-table-wrapper">
  <figure class="wp-block-table">
    <table>
      <thead>
        <tr>
          <th>Layer</th>
          <th>Include Prefix</th>
          <th>Theme Inversion</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td>FAU-Elemental</td>
          <td><code>components/</code></td>
          <td>Automatic inside <code>.is-style-dark</code></td>
        </tr>
        <tr>
          <td>RRZE Elements</td>
          <td><code>elements/</code></td>
          <td>Automatic inside <code>.is-style-dark</code></td>
        </tr>
      </tbody>
    </table>
  </figure>
</div>

<div class="wp-block-buttons is-layout-flex wp-block-buttons-is-layout-flex">
  <div class="wp-block-button">
    <a class="wp-block-button__link wp-element-button" href="/includes/">Browse All Includes</a>
  </div>
  <div class="wp-block-button is-style-tertiary">
    <a class="wp-block-button__link wp-element-button" href="/configuration/">Configuration Guide</a>
  </div>
</div>
</div>

{% capture code_c16 %}
```html
<div class="wp-block-group is-style-dark" markdown="1">
{% raw %}{% include components/meta-headline.html
   text="Repository Lookup & Version Matrix" level="h3" %}

{% include components/global-search.html
   placeholder="Search documented components…"
   id="comp-dark-joint-search"
%}{% endraw %}

<div class="wp-block-table-wrapper">
  <figure class="wp-block-table">
    <table>
      <thead>
        <tr>
          <th>Layer</th>
          <th>Include Prefix</th>
          <th>Theme Inversion</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td>FAU-Elemental</td>
          <td><code>components/</code></td>
          <td>Automatic inside <code>.is-style-dark</code></td>
        </tr>
        <tr>
          <td>RRZE Elements</td>
          <td><code>elements/</code></td>
          <td>Automatic inside <code>.is-style-dark</code></td>
        </tr>
      </tbody>
    </table>
  </figure>
</div>

<div class="wp-block-buttons is-layout-flex wp-block-buttons-is-layout-flex">
  <div class="wp-block-button">
    <a class="wp-block-button__link wp-element-button"
       href="/includes/">Browse All Includes</a>
  </div>
  <div class="wp-block-button is-style-tertiary">
    <a class="wp-block-button__link wp-element-button"
       href="/configuration/">Configuration Guide</a>
  </div>
</div>
</div>
```
{% endcapture %}
{% capture details_c16 %}{% include components/details.html summary="Show code" content=code_c16 %}{% endcapture %}
{% include elements/alert.html style="example" content=details_c16 %}


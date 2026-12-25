---
layout: page
title: "Lists"
permalink: /style/lists/
---

{% include components/meta-headline.html text="1. Standard Unordered List (FAU Horizontal Bar Markers)" level="h2" %}

* Top-level unordered item one with **bold lead-in**
* Top-level unordered item two with an [inline hyperlink](/configuration/)
* Top-level unordered item three demonstrating line wrapping across multiple lines in the content column

{% capture code_ul_basic %}
```markdown
* Top-level unordered item one with **bold lead-in**
* Top-level unordered item two with an [inline hyperlink](/configuration/)
* Top-level unordered item three demonstrating line wrapping across
  multiple lines in the content column
```
{% endcapture %}
{% capture details_ul_basic %}{% include components/details.html summary="Show code" content=code_ul_basic %}{% endcapture %}
{% include elements/alert.html style="example" content=details_ul_basic %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="2. Nested Unordered & Mixed Lists" level="h2" %}

* Top-level unordered item one
* Top-level unordered item two with nested sub-items:
  * Second-level bullet item A
  * Second-level bullet item B with deeper sub-items:
    * Third-level bullet item I
    * Third-level bullet item II
* Top-level unordered item three

{% capture code_ul_nested %}
```markdown
* Top-level unordered item one
* Top-level unordered item two with nested sub-items:
  * Second-level bullet item A
  * Second-level bullet item B with deeper sub-items:
    * Third-level bullet item I
    * Third-level bullet item II
* Top-level unordered item three
```
{% endcapture %}
{% capture details_ul_nested %}{% include components/details.html summary="Show code" content=code_ul_nested %}{% endcapture %}
{% include elements/alert.html style="example" content=details_ul_nested %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="3. Arrow-Icon Unordered List (ul.wp-block-list.list-icons)" level="h2" %}

<ul class="wp-block-list list-icons">
  <li>Arrow-prefixed list item one for navigation highlights</li>
  <li>Arrow-prefixed list item two with <a href="/includes/">linked documentation</a></li>
  <li>Arrow-prefixed list item three for quick-access key points</li>
</ul>

{% capture code_ul_icons %}
```html
<ul class="wp-block-list list-icons">
  <li>Arrow-prefixed list item one for navigation highlights</li>
  <li>Arrow-prefixed list item two with
      <a href="/includes/">linked documentation</a></li>
  <li>Arrow-prefixed list item three for quick-access key points</li>
</ul>
```
{% endcapture %}
{% capture details_ul_icons %}{% include components/details.html summary="Show code" content=code_ul_icons %}{% endcapture %}
{% include elements/alert.html style="example" content=details_ul_icons %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="4. Ordered Lists (Standard & Nested Numbering)" level="h2" %}

1. First ordered step in a sequence with **bold emphasis**
2. Second ordered step with nested sub-steps:
   1. Nested sub-step 2.1
   2. Nested sub-step 2.2
3. Third ordered step completing the procedure

{% capture code_ol %}
```markdown
1. First ordered step in a sequence with **bold emphasis**
2. Second ordered step with nested sub-steps:
   1. Nested sub-step 2.1
   2. Nested sub-step 2.2
3. Third ordered step completing the procedure
```
{% endcapture %}
{% capture details_ol %}{% include components/details.html summary="Show code" content=code_ol %}{% endcapture %}
{% include elements/alert.html style="example" content=details_ol %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

{% include components/meta-headline.html text="5. Unordered, Arrow-Icon & Ordered Lists on Dark Background (is-style-dark)" level="h2" %}

<div class="wp-block-group is-style-dark" markdown="1">
{% include components/meta-headline.html text="Inverted List Markers & Typography" level="h3" %}

* Standard unordered list item with inverted white bar marker
* Second unordered item with an <a href="/configuration/">inverted inline link</a>
{: .wp-block-list}

<ul class="wp-block-list list-icons">
  <li>Arrow-icon list item with inverted white arrow marker</li>
  <li>Second arrow-icon item inside a dark FAU-Blue section</li>
</ul>

1. First ordered list item with inverted white number marker
2. Second ordered list item inside <code>.is-style-dark</code>
</div>

{% capture code_lists_dark %}
```html
<div class="wp-block-group is-style-dark" markdown="1">
{% raw %}{% include components/meta-headline.html
   text="Inverted List Markers & Typography"
   level="h3"
%}{% endraw %}

* Standard unordered list item with inverted white bar marker
* Second unordered item with an
  <a href="/configuration/">inverted inline link</a>
{: .wp-block-list}

<ul class="wp-block-list list-icons">
  <li>Arrow-icon list item with inverted white arrow marker</li>
  <li>Second arrow-icon item inside a dark FAU-Blue section</li>
</ul>

1. First ordered list item with inverted white number marker
2. Second ordered list item inside <code>.is-style-dark</code>
</div>
```
{% endcapture %}
{% capture details_lists_dark %}{% include components/details.html summary="Show code" content=code_lists_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_lists_dark %}




---
layout: page
title: "Notice"
permalink: /includes/notice/
---

{% include elements/notice.html style="notice-hinweis" content="**Hinweis (`notice-hinweis`):** General notice with bell icon (`notifications`)." %}

{% capture code_primary %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-hinweis"
   content="**Hinweis (`notice-hinweis`):** General notice with bell icon (`notifications`)."
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Notice** component (`_includes/elements/notice.html`) renders an icon-prefixed callout box (`wp-block-rrze-elements-notice` / `.notice`) pairing a left-aligned Material Symbol inside `.icon-box` with Markdown body content. All **13 built-in `style` presets** map automatically to a semantic Material Symbol, which can also be overridden via `symbol`. It originates from the WordPress plugin **rrze-elements-blocks** (`rrze-elements/notice`).

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/elements/notice.html`:

{% capture params_notice %}
**`content`** *(required)*: Markdown or HTML body text rendered via Jekyll's `markdownify` filter (alias: `text`).

**`style`** *(optional)*: Notice variation (defaults to `'notice-hinweis'`; the `notice-` prefix is added automatically if omitted). All 13 built-in presets and their mapped Material Symbols:
* `notice-hinweis` *(default)*: `notifications`
* `notice-attention`: `warning`
* `notice-idea`: `lightbulb`
* `notice-question`: `question_mark`
* `notice-download`: `download`
* `notice-faubox`: `cloud_download`
* `notice-baustelle`: `construction`
* `notice-plus`: `add`
* `notice-minus`: `block`
* `notice-audio`: `headphones`
* `notice-video`: `video_library`
* `notice-thumbs-up`: `thumb_up`
* `notice-thumbs-down`: `thumb_down`

**`symbol`** *(optional)*: Overrides the preset's default icon. Plain names (e.g., `"school"`) resolve to the `symbols` SVG set; space- or slash-delimited values (e.g., `"solid/circle-info"`) pass directly to `{% raw %}{% icon %}{% endraw %}` (alias: `materialSymbol`).

**`class`** *(optional)*: Additional CSS class(es) appended to `.wp-block-rrze-elements-notice` (e.g., `"is-style-attention"`).
{% endcapture %}
{% include elements/alert.html style="info" content=params_notice %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Attention (style=&quot;notice-attention&quot;)" level="h3" %}

Maps to the `warning` Material Symbol for important deadlines or prerequisite warnings.

{% include elements/notice.html style="notice-attention" content="**Attention (`notice-attention`):** Important deadline or prerequisite warning." %}

{% capture code_attention %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-attention"
   content="**Attention (`notice-attention`):** Important deadline or prerequisite warning."
%}{% endraw %}
```
{% endcapture %}
{% capture details_attention %}{% include components/details.html summary="Show code" content=code_attention %}{% endcapture %}
{% include elements/alert.html style="example" content=details_attention %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Idea / Tip (style=&quot;notice-idea&quot;)" level="h3" %}

Maps to the `lightbulb` Material Symbol for helpful hints and tips.

{% include elements/notice.html style="notice-idea" content="**Idea / Tip (`notice-idea`):** Helpful hint for students or researchers." %}

{% capture code_idea %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-idea"
   content="**Idea / Tip (`notice-idea`):** Helpful hint for students or researchers."
%}{% endraw %}
```
{% endcapture %}
{% capture details_idea %}{% include components/details.html summary="Show code" content=code_idea %}{% endcapture %}
{% include elements/alert.html style="example" content=details_idea %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. Question / FAQ (style=&quot;notice-question&quot;)" level="h3" %}

Maps to the `question_mark` Material Symbol for clarifications on common questions.

{% include elements/notice.html style="notice-question" content="**Question / FAQ (`notice-question`):** Clarification on common questions." %}

{% capture code_question %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-question"
   content="**Question / FAQ (`notice-question`):** Clarification on common questions."
%}{% endraw %}
```
{% endcapture %}
{% capture details_question %}{% include components/details.html summary="Show code" content=code_question %}{% endcapture %}
{% include elements/alert.html style="example" content=details_question %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="4. Download (style=&quot;notice-download&quot;)" level="h3" %}

Maps to the `download` Material Symbol for downloadable files, slides, or handouts.

{% include elements/notice.html style="notice-download" content="**Download (`notice-download`):** Course slides and exercise sheets are available." %}

{% capture code_download %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-download"
   content="**Download (`notice-download`):** Course slides and exercise sheets are available."
%}{% endraw %}
```
{% endcapture %}
{% capture details_download %}{% include components/details.html summary="Show code" content=code_download %}{% endcapture %}
{% include elements/alert.html style="example" content=details_download %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="5. FAUbox (style=&quot;notice-faubox&quot;)" level="h3" %}

Maps to the `cloud_download` Material Symbol for shared FAUbox cloud folders and archives.

{% include elements/notice.html style="notice-faubox" content="**FAUbox (`notice-faubox`):** Shared research dataset archive link." %}

{% capture code_faubox %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-faubox"
   content="**FAUbox (`notice-faubox`):** Shared research dataset archive link."
%}{% endraw %}
```
{% endcapture %}
{% capture details_faubox %}{% include components/details.html summary="Show code" content=code_faubox %}{% endcapture %}
{% include elements/alert.html style="example" content=details_faubox %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="6. Under Construction (style=&quot;notice-baustelle&quot;)" level="h3" %}

Maps to the `construction` Material Symbol for pages or services currently being updated.

{% include elements/notice.html style="notice-baustelle" content="**Under Construction (`notice-baustelle`):** This documentation page is currently being updated." %}

{% capture code_baustelle %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-baustelle"
   content="**Under Construction (`notice-baustelle`):** This documentation page is currently being updated."
%}{% endraw %}
```
{% endcapture %}
{% capture details_baustelle %}{% include components/details.html summary="Show code" content=code_baustelle %}{% endcapture %}
{% include elements/alert.html style="example" content=details_baustelle %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="7. Pro / Advantage (style=&quot;notice-plus&quot;)" level="h3" %}

Maps to the `add` Material Symbol for advantages and supported features.

{% include elements/notice.html style="notice-plus" content="**Pro / Advantage (`notice-plus`):** Supported feature or recommended configuration." %}

{% capture code_plus %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-plus"
   content="**Pro / Advantage (`notice-plus`):** Supported feature or recommended configuration."
%}{% endraw %}
```
{% endcapture %}
{% capture details_plus %}{% include components/details.html summary="Show code" content=code_plus %}{% endcapture %}
{% include elements/alert.html style="example" content=details_plus %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="8. Con / Limitation (style=&quot;notice-minus&quot;)" level="h3" %}

Maps to the `block` Material Symbol for limitations or deprecated options.

{% include elements/notice.html style="notice-minus" content="**Con / Limitation (`notice-minus`):** Deprecated option or unsupported environment." %}

{% capture code_minus %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-minus"
   content="**Con / Limitation (`notice-minus`):** Deprecated option or unsupported environment."
%}{% endraw %}
```
{% endcapture %}
{% capture details_minus %}{% include components/details.html summary="Show code" content=code_minus %}{% endcapture %}
{% include elements/alert.html style="example" content=details_minus %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="9. Audio (style=&quot;notice-audio&quot;)" level="h3" %}

Maps to the `headphones` Material Symbol for podcasts and audio recordings.

{% include elements/notice.html style="notice-audio" content="**Audio (`notice-audio`):** Recorded lecture podcast episode." %}

{% capture code_audio %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-audio"
   content="**Audio (`notice-audio`):** Recorded lecture podcast episode."
%}{% endraw %}
```
{% endcapture %}
{% capture details_audio %}{% include components/details.html summary="Show code" content=code_audio %}{% endcapture %}
{% include elements/alert.html style="example" content=details_audio %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="10. Video (style=&quot;notice-video&quot;)" level="h3" %}

Maps to the `video_library` Material Symbol for video tutorials and recordings.

{% include elements/notice.html style="notice-video" content="**Video (`notice-video`):** Walkthrough video tutorial available." %}

{% capture code_video %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-video"
   content="**Video (`notice-video`):** Walkthrough video tutorial available."
%}{% endraw %}
```
{% endcapture %}
{% capture details_video %}{% include components/details.html summary="Show code" content=code_video %}{% endcapture %}
{% include elements/alert.html style="example" content=details_video %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="11. Recommended (style=&quot;notice-thumbs-up&quot;)" level="h3" %}

Maps to the `thumb_up` Material Symbol for recommended practices.

{% include elements/notice.html style="notice-thumbs-up" content="**Recommended (`notice-thumbs-up`):** Best practice verified by maintainers." %}

{% capture code_thumbs_up %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-thumbs-up"
   content="**Recommended (`notice-thumbs-up`):** Best practice verified by maintainers."
%}{% endraw %}
```
{% endcapture %}
{% capture details_thumbs_up %}{% include components/details.html summary="Show code" content=code_thumbs_up %}{% endcapture %}
{% include elements/alert.html style="example" content=details_thumbs_up %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="12. Not Recommended (style=&quot;notice-thumbs-down&quot;)" level="h3" %}

Maps to the `thumb_down` Material Symbol for anti-patterns to avoid.

{% include elements/notice.html style="notice-thumbs-down" content="**Not Recommended (`notice-thumbs-down`):** Known anti-pattern to avoid." %}

{% capture code_thumbs_down %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-thumbs-down"
   content="**Not Recommended (`notice-thumbs-down`):** Known anti-pattern to avoid."
%}{% endraw %}
```
{% endcapture %}
{% capture details_thumbs_down %}{% include components/details.html summary="Show code" content=code_thumbs_down %}{% endcapture %}
{% include elements/alert.html style="example" content=details_thumbs_down %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="13. Custom Symbol Override (symbol)" level="h3" %}

Demonstrates overriding a preset's default icon with `symbol="school"` (or a Font Awesome reference such as `symbol="solid/graduation-cap"`).

{% include elements/notice.html style="notice-hinweis" symbol="school" content="**Custom Symbol (`symbol=\"school\"`):** Overrides the default `notifications` icon with the `school` Material Symbol." %}

{% capture code_symbol %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-hinweis"
   symbol="school"
   content="**Custom Symbol (`symbol=\"school\"`):** Overrides the default `notifications` icon."
%}{% endraw %}
```
{% endcapture %}
{% capture details_symbol %}{% include components/details.html summary="Show code" content=code_symbol %}{% endcapture %}
{% include elements/alert.html style="example" content=details_symbol %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="14. Floating Badge Style (class=&quot;is-style-attention&quot;)" level="h3" %}

Demonstrates `class="is-style-attention"`, which elevates the `.icon-box` into a floating top-left square badge above the notice banner.

{% include elements/notice.html style="notice-attention" class="is-style-attention" content="**Floating Badge Style (`class=\"is-style-attention\"`):** Positions the icon box as an overlapping top-left badge." %}

{% capture code_class_attention %}
```liquid
{% raw %}{% include elements/notice.html
   style="notice-attention"
   class="is-style-attention"
   content="**Floating Badge Style (`class=\"is-style-attention\"`):** Overlapping top-left badge."
%}{% endraw %}
```
{% endcapture %}
{% capture details_class_attention %}{% include components/details.html summary="Show code" content=code_class_attention %}{% endcapture %}
{% include elements/alert.html style="example" content=details_class_attention %}

---
layout: page
title: "Mini List (File)"
permalink: /includes/mini-list-file/
downloads_single:
  - title: "FAU Elemental Theme Architecture Overview"
    url: "/assets/images/Default_FAU_Schloss_blau.webp"
    cover: "/assets/images/Default_FAU_Schloss_blau.webp"
    cover_alt: "Schloss Erlangen front facade"
downloads_compact:
  - url: "/assets/images/Demo-Cover.webp"
  - title: "Campus Map Erlangen-Nürnberg (High-Res)"
    url: "/assets/images/Default_FAU_Schloss_blau.webp"
downloads_aliases:
  - name: "Course Syllabus & Reading List"
    href: "/assets/images/Demo-Cover.webp"
    image: "/assets/images/Demo-Cover.webp"
    cover_alt: "Course syllabus cover preview"
  - name: "Lab Safety & Access Protocol"
    href: "/assets/images/Default_FAU_Schloss_blau.webp"
    filesize: "850 KB"
    type: "PDF"
downloads_web:
  - title: "External StudOn Icon Asset"
    url: "https://fau.de"
    cover: "https://fau.de"
downloads_four:
  - title: "Module Handbook B.Sc. Computer Science (WS 2026/27)"
    filename: "module-handbook-cs-2026.pdf"
    filesize: "1.4 MB"
    type: "PDF"
    url: "/assets/images/Demo-Cover.webp"
    cover: "/assets/images/Demo-Cover.webp"
  - title: "Thesis Formatting Guidelines & LaTeX Template"
    filename: "thesis-guidelines.zip"
    filesize: "420 KB"
    type: "ZIP"
    url: "/assets/images/Demo-Cover.webp"
  - title: "Accessibility Audit Checklist (WCAG 2.1 AA)"
    filename: "wcag-checklist.docx"
    filesize: "310 KB"
    type: "DOCX"
    url: "/assets/images/Demo-Cover.webp"
  - title: "Benchmark Dataset & Evaluation Scripts"
    filename: "benchmarks-2026.tar.gz"
    filesize: "18.2 TB"
    type: "TAR.GZ"
    url: "/assets/images/Demo-Cover.webp"
---

{% include components/mini-list-file.html files=page.downloads_single headline="Single Featured Document (Automatic Metadata & Cover)" %}

{% capture code_primary %}
```yaml
---
downloads_single:
  - title: "FAU Elemental Theme Architecture Overview"
    url: "/assets/images/Default_FAU_Schloss_blau.webp"
    cover: "/assets/images/Default_FAU_Schloss_blau.webp"
    cover_alt: "Schloss Erlangen front facade"
---
```

```liquid
{% raw %}{% include components/mini-list-file.html
   files=page.downloads_single
   headline="Single Featured Document (Automatic Metadata & Cover)"
%}{% endraw %}
```
{% endcapture %}
{% capture details_primary %}{% include components/details.html summary="Show code" content=code_primary %}{% endcapture %}
{% include elements/alert.html style="example" content=details_primary %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Description

The **Mini List (File)** component (`_includes/components/mini-list-file.html`) renders a structured list of downloadable files (`.mini-list-file` containing `.wp-block-file` entries) introduced by an optional meta-headline (`_includes/components/meta-headline.html`) and an optional tertiary archive button (`wp-block-button is-style-tertiary`). Each entry displays a clickable document title, an accessible `download` action icon button (`.wp-block-file__button`), an optional thumbnail cover (`figure.file-cover-image`), and a structured metadata definition list (`dl.file-info-list` showing **File Name**, **File Size**, and **File Type**). For local repository files, `file_metadata` extracts `filename`, `filesize`, and `type` automatically from the file at `url` when omitted. It originates from the WordPress theme **FAU-Elemental** (`fau-elemental/mini-list-file`).

**Image Sizing & Cropping Behavior:**

* **Rendered dimensions**: Optional cover thumbnails render inside `<figure class="file-cover-image">` at `80px × 112px` (or `96px × 136px` on desktop) in portrait document proportions.
* **Aspect ratio & cropping**: Cover thumbnails use `object-fit: cover`; supply portrait (`3:4` or `A4` ratio, at least `240px × 320px`) cover previews via `cover`.

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Include Parameters

Parameters passed to `_includes/components/mini-list-file.html`:

{% capture params_mini_list_file %}
**`files`** *(required)*: Array of file objects defined in page front matter or a `_data` file (alias: `items`). Items with an empty `url` are skipped. Each file supports:
* **`url`** *(required)*: Local path or external URL to the downloadable file, processed with `relative_url` (alias: `href`).
* **`title`** *(optional)*: Display label for the primary file link (alias: `name`; defaults to the resolved `filename` or `'Document'`).
* **`filename`** *(optional)*: File name shown under **File Name** in `dl.file-info-list` (alias: `name`; auto-detected via `file_metadata` for local files when omitted).
* **`filesize`** *(optional)*: Human-readable size shown under **File Size** (e.g., `"1.4 MB"`; auto-calculated via `file_metadata` for local files when omitted).
* **`type`** *(optional)*: File format badge shown under **File Type**, rendered in uppercase (e.g., `"PDF"`, `"ZIP"`; auto-detected from extension via `file_metadata` for local files when omitted).
* **`cover`** *(optional)*: Thumbnail image path or URL rendered inside `<figure class="file-cover-image">`, processed with `relative_url` (alias: `image`).
* **`cover_alt`** *(optional)*: Accessible `alt` text for `cover` (defaults to `""` decorative).

**`headline`** *(optional)*: Section meta-headline rendered above the list via `components/meta-headline.html` (`level="h2"`). Defaults to `'Files'` (`'Dateien'` when `site.lang == 'de'`); pass `headline=""` to suppress the heading.

**`more_text`** *(optional)*: Label for the optional `.wp-block-button.is-style-tertiary` link at the bottom of the list. Both `more_text` and `more_url` must be non-empty for the button to appear.

**`more_url`** *(optional)*: Target URL for the archive/overview link, processed with `relative_url`.

**`dark`** *(optional)*: Boolean (`true` / `false`, default `false`). Wraps the list in `<div class="wp-block-group is-style-dark">` for dark FAU-Blue sections.
{% endcapture %}
{% include elements/alert.html style="info" content=params_mini_list_file %}

<div style="margin-block-start: var(--Spacing-12x);"></div>

## Usage

{% include components/meta-headline.html text="1. Minimal Local Files Without Cover Images & Suppressed Headline (headline=&quot;&quot;, title omitted)" level="h3" %}

Demonstrates `headline=""` (suppressing the section meta-headline), omitting `cover` for text-only download rows, and omitting `title` on the first item so it falls back automatically to the detected `filename`.

{% include components/mini-list-file.html files=page.downloads_compact headline="" %}

{% capture code_compact %}
```yaml
---
downloads_compact:
  - url: "/assets/images/Demo-Cover.webp"
  - title: "Campus Map Erlangen-Nürnberg (High-Res)"
    url: "/assets/images/Default_FAU_Schloss_blau.webp"
---
```

```liquid
{% raw %}{% include components/mini-list-file.html
   files=page.downloads_compact
   headline=""
%}{% endraw %}
```
{% endcapture %}
{% capture details_compact %}{% include components/details.html summary="Show code" content=code_compact %}{% endcapture %}
{% include elements/alert.html style="example" content=details_compact %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="2. Default Localized Headline & Parameter Aliases (items, href, name, image)" level="h3" %}

Demonstrates omitting `headline` (falling back to the default `'Files'` / `'Dateien'` heading) and using the `items`, `href`, `name`, and `image` parameter aliases with partial metadata overrides.

{% include components/mini-list-file.html items=page.downloads_aliases %}

{% capture code_aliases %}
```yaml
---
downloads_aliases:
  - name: "Course Syllabus & Reading List"
    href: "/assets/images/Demo-Cover.webp"
    image: "/assets/images/Demo-Cover.webp"
    cover_alt: "Course syllabus cover preview"
  - name: "Lab Safety & Access Protocol"
    href: "/assets/images/Default_FAU_Schloss_blau.webp"
    filesize: "850 KB"
    type: "PDF"
---
```

```liquid
{% raw %}{% include components/mini-list-file.html
   items=page.downloads_aliases
%}{% endraw %}
```
{% endcapture %}
{% capture details_aliases %}{% include components/details.html summary="Show code" content=code_aliases %}{% endcapture %}
{% include elements/alert.html style="example" content=details_aliases %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="3. External Web Resource (Automatic Metadata Omitted for Remote URLs)" level="h3" %}

When `url` points to an external HTTP(S) resource and `filename`, `filesize`, and `type` are not manually specified, `file_metadata` omits the local file size/type lookup and renders only the title link, download button, and optional `cover`.

{% include components/mini-list-file.html files=page.downloads_web headline="External Web Document (With Cover)" %}

{% capture code_web %}
```yaml
---
downloads_web:
  - title: "External StudOn Icon Asset"
    url: "https://fau.de"
    cover: "https://fau.de"
---
```

```liquid
{% raw %}{% include components/mini-list-file.html
   files=page.downloads_web
   headline="External Web Document (With Cover)"
%}{% endraw %}
```
{% endcapture %}
{% capture details_web %}{% include components/details.html summary="Show code" content=code_web %}{% endcapture %}
{% include elements/alert.html style="example" content=details_web %}

<div style="margin-block-start: var(--Spacing-10x);"></div>

{% include components/meta-headline.html text="4. Multiple Downloads With Manual Metadata Overrides, Archive Link & Dark Mode (dark=true, more_text, more_url)" level="h3" %}

Demonstrates overriding `filename`, `filesize`, and `type` manually, mixing items with and without `cover`, adding a tertiary archive link (`more_text` + `more_url`), and rendering in `dark=true`.

{% include components/mini-list-file.html files=page.downloads_four headline="Multiple Downloads & Archives (4 Items, Dark)" more_text="View archive" more_url="/archive/" dark=true %}

{% capture code_dark %}
```yaml
---
downloads_four:
  - title: "Module Handbook B.Sc. Computer Science (WS 2026/27)"
    filename: "module-handbook-cs-2026.pdf"
    filesize: "1.4 MB"
    type: "PDF"
    url: "/assets/images/Demo-Cover.webp"
    cover: "/assets/images/Demo-Cover.webp"
  - title: "Thesis Formatting Guidelines & LaTeX Template"
    filename: "thesis-guidelines.zip"
    filesize: "420 KB"
    type: "ZIP"
    url: "/assets/images/Demo-Cover.webp"
  - title: "Accessibility Audit Checklist (WCAG 2.1 AA)"
    filename: "wcag-checklist.docx"
    filesize: "310 KB"
    type: "DOCX"
    url: "/assets/images/Demo-Cover.webp"
  - title: "Benchmark Dataset & Evaluation Scripts"
    filename: "benchmarks-2026.tar.gz"
    filesize: "18.2 TB"
    type: "TAR.GZ"
    url: "/assets/images/Demo-Cover.webp"
---
```

```liquid
{% raw %}{% include components/mini-list-file.html
   files=page.downloads_four
   headline="Multiple Downloads & Archives (4 Items, Dark)"
   more_text="View archive"
   more_url="/archive/"
   dark=true
%}{% endraw %}
```
{% endcapture %}
{% capture details_dark %}{% include components/details.html summary="Show code" content=code_dark %}{% endcapture %}
{% include elements/alert.html style="example" content=details_dark %}

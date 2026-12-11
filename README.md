# FAU-Elemental Jekyll Theme

A Jekyll port of the WordPress [FAU-Elemental](https://github.com) theme, including support for [RRZE Elements Blocks](https://github.com) and the [FAU Orga Breadcrumb](https://github.com) organizational menu.

Compiled stylesheets, scripts, fonts, and icons are built directly from the upstream WordPress repositories so visual updates can be synced automatically.

---

## Repository Structure

```text
.
├── _data/                  # Generated organizational structure & navigation YAML files
├── _includes/
│   ├── components/         # FAU-Elemental theme blocks & template parts
│   └── elements/           # RRZE Elements Blocks (accordions, tabs, alerts, etc.)
├── _layouts/               # Jekyll page, post, portal, and default layouts
├── assets/
│   ├── build/              # Compiled CSS/JS/SVGs synced from upstream (do not edit manually)
│   ├── fonts/              # Synced web fonts
│   ├── images/             # Synced theme images & favicons
│   ├── js/                 # Theme-specific JavaScript
│   └── vendor/             # Third-party frontend assets
├── example/                # Example Jekyll site showcasing all layouts and components
├── lib/                    # Custom Jekyll plugins/tags (e.g., {% rrze_icon %})
├── scripts/
│   ├── generate-structure.py  # Converts upstream PHP orga data to Jekyll _data YAML
│   └── sync-upstream.sh       # Pulls, builds, and syncs all upstream submodules
└── upstream/               # Git submodules for upstream WordPress repositories
    ├── FAU-Elemental/
    ├── rrze-elements-blocks/
    └── fau-orga-breadcrumb/
```

---

## Prerequisites

* **Ruby** & **Bundler** (for Jekyll)
* **Node.js** & **npm** (to build upstream theme and block assets)
* **Python 3** (to run `scripts/generate-structure.py`)
* **rsync** (for syncing compiled block assets)

---

## Getting Started

### 1. Clone with Submodules

```bash
git clone --recurse-submodules <your-repo-url>
cd <repo-directory>
```

If you already cloned the repository without submodules:

```bash
git submodule update --init --recursive
```

### 2. Sync Upstream Assets & Data

Run the sync script to build the upstream WordPress theme, blocks, and breadcrumb plugin, copy their compiled assets into `assets/`, and generate the organizational structure data:

```bash
./scripts/sync-upstream.sh
```

> **Note:** Never edit files inside `assets/build/` directly—they are overwritten whenever `./scripts/sync-upstream.sh` runs.

### 3. Run the Example Site Locally

```bash
cd example
bundle install
bundle exec jekyll serve
```

Visit `http://localhost:4000` to preview all page layouts, hero variants, core blocks, and RRZE elements.

---

## Configuration

### Site Settings (`_config.yml`)

Customize global theme behavior in `_config.yml`:

```yaml
title: "Chair / Institution Name"
description: "Friedrich-Alexander-Universität Erlangen-Nürnberg"
url: "https://fau.de"
baseurl: ""
lang: "de"

# FAU Theme Options
instance_type: "chair" # Options: fau, faculty, portal, chair
enable_orga_breadcrumb: true
enable_rrze_elements: true
```

*(Adjust keys above to match your exact `_config.yml` variables.)*

### Navigation (`_data/navigation.yml`)

Edit `_data/navigation.yml` to configure the site's main menu, meta links, and footer navigation.

The top-level FAU organizational bar is generated automatically from `upstream/fau-orga-breadcrumb/data/*.php` via `scripts/generate-structure.py` and should not be edited manually.

---

## Usage

### Layouts

Specify the layout in your page's YAML front matter:

* `default` — Base HTML wrapper with FAU organizational header, main navigation, and footer
* `page` — Standard content page with hero banner and breadcrumbs
* `portal` — Portal/faculty landing page for full-width blocks and teasers
* `post` — News/blog post layout with metadata

### Components & Elements

Include theme components and RRZE elements in your pages or layouts:

```liquid
{% include components/fau-big-teaser.html title="Example" url="/example/" %}
```

```liquid
{% include elements/alert.html type="info" content="Important notice." %}
```

---

## Updating from Upstream

Whenever upstream changes are published to `FAU-Elemental`, `rrze-elements-blocks`, or `fau-orga-breadcrumb`:

```bash
./scripts/sync-upstream.sh
```

Review the changes in `assets/` and `_data/`, verify rendering in the `example/` site, and commit the updated submodule pointers and built assets.

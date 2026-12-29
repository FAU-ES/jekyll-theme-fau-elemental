# jekyll-theme-fau-elemental

A Jekyll 4 theme implementing the **FAU-Elemental** Corporate Design (2025+) for Friedrich-Alexander-Universität Erlangen-Nürnberg (FAU), including RRZE Elements components, RRZE Calendar events, client-side search, two-click GDPR media embeds, and bilingual RRZE Legal pages (`imprint`, `privacy`, `accessibility`).

- **Live Component & Layout Documentation (HSTY):** `https://github.io`
- **License:** GPL-3.0-only

---

## Features

- **Organizational Branding (`website_type` & `faculty`):** Supports `fau`, `faculty`, `chair`, `cooperation`, `cooperation-external`, and `other` across all five faculties (`phil`, `rw`, `med`, `nat`, `tf`).
- **Complete Layout Suite:** `home` (with `fau`, `faculty`, `chair`, and `portal` hero variants or blog feed), `page`, `post`, `portal`, `archive`, `single-event`, `archive-event`, `search`, `error`, `imprint`, `privacy`, and `accessibility`.
- **35+ Reusable Liquid Components (`_includes/components/`):** Accordions, alerts, big buttons, carousels, content sliders, counters, CTAs, details, facts grids, galleries, iconboxes, info cards, insertions, logo grids, media-text, meta-headlines, mini-lists, notices, portal menus, process steps, social media links, tabs, tag clouds, teaser grids, testimonials, timelines, and verse blocks.
- **Built-in Ruby Plugins (`lib/jekyll-theme-fau-elemental.rb`):**
  - `{% icon name="solid/arrow-right" %}` inline SVG/CSS-mask icon tag
  - `file_metadata` filter (`filename`, `filesize`, `type` for local downloads)
  - `build_legal_context` filter for automated German/English legal pages
  - Automatic paginated category archive generation (`/category-slug/` and `/category-slug/page/2/`)
  - Automatic `events` collection registration (`/events/:slug/`)

---

## Installation

### 1. Add the Theme Gem to Your Site's `Gemfile`

Pin to a specific release tag (recommended) or branch from GitHub:

```ruby
source "https://rubygems.org"

gem "jekyll", "~> 4.3"
gem "jekyll-theme-fau-elemental",
    git: "https://github.com",
    tag: "v0.1.0"

group :jekyll_plugins do
  gem "jekyll-seo-tag", "~> 2.8"
end
```

Install dependencies:

```bash
bundle install
```

### 2. Enable the Theme & Plugins in `_config.yml`

```yaml
theme: jekyll-theme-fau-elemental

plugins:
  - jekyll-theme-fau-elemental
  - jekyll-seo-tag
```

*(Including `jekyll-theme-fau-elemental` under `plugins:` ensures Jekyll loads `lib/jekyll-theme-fau-elemental.rb` in both `jekyll serve` and `jekyll build`.)*

---

## Configuration Reference (`_config.yml`)

```yaml
title: "Chair of Whatever"
subtitle: "Faculty of Science"
url: "https://fau.de"
baseurl: ""
lang: "en" # "de" or "en"

fau_theme:
  website_type: "chair"   # "fau" | "faculty" | "chair" | "cooperation" | "cooperation-external" | "other"
  faculty: "nat"           # "phil" | "rw" | "med" | "nat" | "tf"
  website_shorttitle: ""  # Optional short acronym (e.g., "CS1")
  language: "en"          # "de" | "en"
  instance_title: "Chair of Computer Science"
  instance_description: "Department of Computer Science, Faculty of Engineering"
  instance_university_name: "Friedrich-Alexander-Universität Erlangen-Nürnberg"
  contact_address_name: "Chair of Computer Science"
  instance_street: "Martensstr. 3"
  instance_city: "91058 Erlangen"
  instance_country: "Germany"
  instance_phone: "+49 9131 85-0"
  instance_email: "info@example.fau.de"
  instance_directions_link: "/contact/directions/"
  show_search: true
  show_language_switcher: false

legal:
  preset: "fau"
  imprint_responsible_person_organization: "Chair of Computer Science"
  imprint_responsible_person_name: "Prof. Dr. Jane Doe"
  imprint_responsible_person_street: "Martensstr. 3"
  imprint_responsible_person_postal_code: "91058"
  imprint_responsible_person_city: "Erlangen"
  imprint_responsible_person_email: "info@example.fau.de"
```

---

## Versioning & Release Workflow

This repository follows [Semantic Versioning](https://semver.org):

1. Update `spec.version` in `jekyll-theme-fau-elemental.gemspec` (e.g., `0.2.0`).
2. Commit and tag the release:
   ```bash
   git add jekyll-theme-fau-elemental.gemspec
   git commit -m "Release v0.2.0"
   git tag -a v0.2.0 -m "Release v0.2.0"
   git push origin main --tags
   ```
3. In any downstream site, update `tag: "v0.2.0"` in `Gemfile` and run `bundle update jekyll-theme-fau-elemental`.

---

## Documentation Development (`docs/`)

To preview the HSTY component and layout documentation locally:

```bash
bundle install
bundle exec jekyll serve --source docs --config docs/_config.yml
```

Pushing changes to `main` automatically builds `docs/` into `docs/_site` and deploys it to the `gh-pages` branch via `.github/workflows/docs-gh-pages.yml`.

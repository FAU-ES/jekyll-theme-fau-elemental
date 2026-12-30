# jekyll-theme-fau-elemental

A Jekyll 4 theme implementing the **FAU-Elemental** Corporate Design (2025+) for Friedrich-Alexander-Universität Erlangen-Nürnberg (FAU). The goal of the project is to provide an alternative route to compose HTML that uses the **original SCSS stylesheets and JavaScript** of the official [FAU-Elemental WordPress theme](https://www.wp.rrze.fau.de/themes/fau-elemental/). This Jekyll theme intends to faithfully translate the structuring of the WordPress-generated pages, and represents downstream content from the [FAU-Elemental WordPress theme](https://github.com/RRZE-Webteam/FAU-Elemental), [RRZE Elements blocks](https://github.com/RRZE-Webteam/rrze-elements-blocks), [RRZE Calendar events](https://github.com/RRZE-Webteam/rrze-calendar), [organizational breadcrumbs](https://github.com/RRZE-Webteam/fau-orga-breadcrumb) and bilingual [RRZE Legal](https://github.com/RRZE-Webteam/rrze-legal) pages (`imprint`, `privacy`, `accessibility`), and provide two-click GDPR [media embeds](https://github.com/RRZE-Webteam/fau-oembed).

> [!IMPORTANT]
> This project is not supported (at least, not yet) by the FAU RRZE, but I hope that this will be changed in the future. Everything is in Pre-Alpha state, without warranty or responsiblity for how it is used. The project was initiated out of desperation, resulting from the constant militaristic pressure to use corporate design for web presences, without providing a conveniently programmable content management solution that would make this **supporting task!** efficent, so we can spend time on what we were supposed to be doing (i.e. science). WordPress is without question the SINGLE WORST framework for content management, and is as effective as WordPad is for typesetting - but hey, it's simple, everyone can use it. I wonder, why do I see so many satellite sites out of date... Don't get me wrong, I think that the new design is beautiful: big kudos to the RRZE folk for the CSS and the JS!  

The contents of this repository are based on material published under GPL-3.0. The information corpus tries to represent the original logic, extended with LLM-aided translation (Google Gemini: Gemma-4, without agentic use) supervised and hopefully corrected by Dr. Ádám T. Kocsis (FAU-GZN). My heart bleeds because of the environmental impact, but the FAU has no usable internal LLM, yet. ...and nobody has capacity to make work more efficient. Ironic, isn't it?! Anyway, here are some useful things:

- **Live Component & Layout Documentation:** <https://fau-es.github.io/jekyll-theme-fau-elemental/>
- **Starter website:** <https://fau-es.github.io/jekyll-starter-fau-elemental/>
- **License:** GPL-3.0-only

Expect a lot of bugs. Priority has been given to those functionalities that need to work at the earliest convenience. The configs need to be cleaned up. Not every bit/docs page is tidy - if you are willing to help, use issues/PRs to suggest fixes.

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

## Use

### Use the starter

Check out the [starter repo](https://github.com/FAU-ES/jekyll-starter-fau-elemental), clone+clean/fork it and develop it into whatever you fancy. 

### Start from scratch

If you want to start from scratch, here are the most important bits you would need.

#### 1. Add the Theme Gem to Your Site's `Gemfile`

Pin to a specific release tag (recommended) or branch from GitHub:

```ruby
source "https://rubygems.org"

gem "jekyll", "~> 4.3"
gem "jekyll-theme-fau-elemental",
    git: "https://github.com/FAU-ES/jekyll-theme-fau-elemental.git",
    tag: "v0.1.0"

group :jekyll_plugins do
  gem "jekyll-seo-tag", "~> 2.8"
end
```

Install dependencies:

```bash
bundle install
```

#### 2. Enable the Theme & Plugins in `_config.yml`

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
url: "https://fau-es.github.io"
baseurl: ""
lang: "en" # "de" or "en"

fau_theme:
  website_type: "chair"   # "fau" | "faculty" | "chair" | "cooperation" | "cooperation-external" | "other"
  faculty: "nat"           # "phil" | "rw" | "med" | "nat" | "tf"
  website_shorttitle: ""  # Optional short acronym (e.g., "CS1")
  language: "en"          # "de" | "en"
  instance_title: "Chair of Example Science"
  instance_description: "Department of Example Science, Faculty of Example"
  instance_university_name: "Friedrich-Alexander-Universität Erlangen-Nürnberg"
  contact_address_name: "Chair of Computer Science"
  instance_street: "Martensstr. 3"
  instance_city: "91058 Erlangen"
  instance_country: "Germany"
  instance_phone: "+49 9131 85-0"
  instance_email: "info@example.fau.de"
  instance_directions_link: "/contact/directions/"
  show_search: true
  language_switcher: false

legal:
  preset: "fau"
  imprint_responsible_person_organization: "Chair of Example Science"
  imprint_responsible_person_name: "Prof. Dr. Jane Doe"
  imprint_responsible_person_street: "Martensstr. 3"
  imprint_responsible_person_postal_code: "91058"
  imprint_responsible_person_city: "Erlangen"
  imprint_responsible_person_email: "info@example.fau.de"
```

Also check out `docs/_config.yml` and [this page](https://fau-es.github.io/jekyll-theme-fau-elemental/configuration/site-configuration/).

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

---
layout: page
title: "Site Configuration"
permalink: /configuration/site-configuration/
---

All theme-wide settings live under the `fau_theme:` key in `_config.yml`, paired with standard Jekyll settings (`title`, `description`, `lang`, `url`, `baseurl`, `paginate`) and menu definitions in `_data/navigation.yml`.

## Institutional Identity & Branding (`fau_theme`)

| Key | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `website_type` | String | `"chair"` | Controls header navigation mode and brand hierarchy. Supported values: `"fau"`, `"faculty"`, `"chair"`, `"other"`, `"cooperation"`. |
| `faculty` | String | `"tf"` | Sets the active faculty color palette across borders, buttons, heroes, and badges: `"phil"` (Humanities), `"rw"` (Business/Economics/Law), `"med"` (Medicine), `"nat"` (Sciences), `"tf"` (Engineering). |
| `orga_id` | String | `nil` | Organizational unit ID for FAU organizational breadcrumb integration. |
| `website_shorttitle` | String | `nil` | Compact short title shown in mobile and sticky navigation headers. |
| `fallback_image` | String | `"/assets/images/logo.svg"` | Default placeholder image used when posts or cards omit an explicit `image`. |
| `print_logo` | String | `"/assets/images/logo-print.svg"` | High-contrast logo displayed in print stylesheets (`@media print`). |

---

## Search & Language Switcher

| Key | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `search_enabled` | Boolean | `true` | Enables the header search button and modal (`components/global-search.html`). |
| `search_action` | String | `"/search/"` | Target URL of the search results page (`layout: search`) backed by `/search.json`. |
| `language_switcher` | List | `[]` | List of `{ code, label, url }` items rendered in the header language switcher. |

---

## Instance Footer & Expandable FAU Bar

| Key | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `instance_title` | String | `site.title` | Organization heading in the instance footer (`components/footer-instance.html`). |
| `instance_description` | String | `nil` | Short subtitle or department description below `instance_title`. |
| `display_footer_address` | Boolean | `true` | Shows or hides the postal address and contact block in the instance footer. |
| `instance_university_name` | String | `"Friedrich-Alexander-Universität Erlangen-Nürnberg"` | University name line in the address block. |
| `instance_faculty_name` | String | `nil` | Optional faculty line in the address block. |
| `contact_address_name` | String | `nil` | Primary address recipient line. |
| `contact_address_name2` | String | `nil` | Secondary address line (e.g., department or building). |
| `instance_street` | String | `nil` | Street and house number. |
| `instance_city` | String | `nil` | Postal code and city. |
| `instance_country` | String | `nil` | Country name. |
| `instance_phone` | String | `nil` | Contact telephone number. |
| `instance_email` | String | `nil` | Contact email address. |
| `instance_directions_link` | String | `nil` | URL for the *"Directions / How to find us"* link. |
| `important_links_heading` | String | `"Important Links"` | Heading above `site.data.navigation.footer_important_links`. |
| `hide_fau_info_section` | Boolean | `false` | Hides the expandable dark-blue FAU university bar (`components/footer-main.html`). |
| `footer_logo` | String | `"/assets/images/Logo-white.svg"` | Logo displayed inside the expandable FAU footer bar. |
| `footer_logo_tagline` | String | `nil` | Multi-line university tagline next to `footer_logo`. |
| `fau_info_toggle_text` | String | `"About FAU"` | Button label when the FAU info bar is collapsed. |
| `fau_info_toggle_text_expanded` | String | `"Close"` | Button label when the FAU info bar is expanded. |
| `fau_claim_title` | String | `"FAU - Knowledge in Motion"` | Claim heading inside the expandable FAU section. |
| `fau_claim_description` | String | `nil` | Introductory university profile text inside the expandable FAU section. |
| `hide_copyright_on_single` | Boolean | `false` | Globally suppresses `components/copyright-info.html` on single pages/posts. |

---

## Navigation Menus (`_data/navigation.yml`)

| Data Key | Where Rendered | Structure |
| :--- | :--- | :--- |
| `header_direct_links` | Top bar quick links next to the menu button | List of `{ title, url }` |
| `main_menu` | Primary flyout / modal navigation (`components/menu-modals.html`) and default `portal` menu | Nested list of `{ title, url, description, image, children }` |
| `services_menu` | Services column inside the navigation modal | List of `{ title, url }` |
| `search_options_menu` | External search links inside the search modal (`components/global-search.html`) | List of `{ title, url }` |
| `error_page_menu` | Suggested links on `layout: error` (`404.html`) | List of `{ title, url }` |
| `footer_important_links` | Right column of `components/footer-instance.html` | List of `{ title, url }` |
| `footer_menu` | Bottom legal links bar (`Imprint`, `Privacy`, `Accessibility`) | List of `{ title, url }` |
| `footer_target_groups` | Target-group cards inside `components/footer-target-groups.html` | List of `{ title, description, link }` |
| `social_links` | Social icons (`components/social-media-links.html`) | List of `{ name, platform, url }` |

---

## Page & Post Front Matter Options

| Front Matter Key | Applies To | Description |
| :--- | :--- | :--- |
| `layout` | All pages/posts | `home`, `page`, `portal`, `post`, `archive`, `search`, `error`, `imprint`, `privacy`, `accessibility`. |
| `lang` | All pages/posts | `"en"` or `"de"` — switches UI labels and legal template language on that page. |
| `website_type` | Any page | Overrides `site.fau_theme.website_type` on a single page (useful for testing `fau` or `faculty` headers). |
| `faculty` | Any page | Overrides `site.fau_theme.faculty` (`phil`, `rw`, `med`, `nat`, `tf`) on a single page. |
| `hero` | `home`, `portal` | Map `{ type, title, description, button_text, button_url, image, image_alt }`. `type` accepts `chair`, `faculty`, `fau`, `portal`. |
| `hide_hero` | `page` | Set `true` to suppress `components/hero-page.html` when embedding a custom hero or heading in page content. |
| `hide_breadcrumbs` | All pages/posts | Set `true` to hide `components/breadcrumbs.html` on that page. |
| `breadcrumb_title` | All pages/posts | Custom shorter label shown in the breadcrumb trail instead of `page.title`. |
| `breadcrumb_variant_blue` | All pages/posts | Set `true` or `false` to override `site.fau_theme.breadcrumb_variant_blue`. |
| `image` / `image_alt` | `page`, `post` | Featured image displayed in `hero-page` or `hero-post` and used in teaser cards and `search.json`. |
| `image_credits` | `page`, `post` | List of `{ text, url }` rendered by `components/copyright-info.html`. |
| `show_posts` | `home` | Set `true` to render a blog-style homepage (`archive-grid`) instead of a landing page. |
| `portal_items` / `portal_menu` | `portal` | Custom list of portal cards or key name inside `site.data.navigation`. |
| `show_subs` / `no_thumbs` / `is_dark` | `portal` | Controls sub-links, thumbnail visibility, and dark-surface styling in `components/portal-menu.html`. |


---
layout: page
title: Legal Pages Configuration
permalink: /legal-configuration/
---

This theme integrates the standardized legal templates from **rrze-legal** to generate **Imprint** (*Impressum*), **Privacy Policy** (*Datenschutzerklärung*), and **Accessibility Statement** (*Erklärung zur Barrierefreiheit*) pages in German (`de`) and English (`en`).

## Quick Start

1. Create Markdown pages with `layout: legal` and set `legal_type` to `imprint`, `privacy`, or `accessibility`:

```yaml
---
layout: legal
title: Privacy Policy
legal_type: privacy
lang: en
permalink: /privacy/
---
```

2. Configure your site-specific legal details under the `legal:` key in `_config.yml`. Institutional details (university representation, DPO, supervisory authorities, and tax/bank IDs) are inherited automatically from `_data/legal_defaults.yml` based on `legal.preset`.

---

## General Settings

| Variable | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `preset` | String | `"fau"` | Institutional preset loaded from `_data/legal_defaults.yml`. Supported values: `"fau"`, `"utn"`, `"uk"`. |
| `websites` | String | `site.url` | Primary domain URL referenced in the accessibility statement. |

---

## Imprint Variables (`legal_type: imprint`)

Imprint variables are intentionally decoupled from `fau_theme` so the legally responsible entity can differ from the site's general contact information.

| Variable | Type | Description |
| :--- | :--- | :--- |
| `imprint_scope_websites` | String | Primary URL covered by the imprint (defaults to `site.url`). |
| `imprint_websites_extra` | Boolean | Enable to list multiple domains under `imprint_websites`. |
| `imprint_websites` | List | Additional URLs covered by the imprint when `imprint_websites_extra: true`. |
| `imprint_responsible_person_name` | String | Name and title of the person responsible for content (§ 18 Abs. 2 MStV). |
| `imprint_responsible_person_organization` | String | Chair, institute, or organizational unit name. |
| `imprint_responsible_person_co` | String | Optional `c/o` address line. |
| `imprint_responsible_person_street` | String | Street and house number. |
| `imprint_responsible_person_postal_code` | String | Postal code. |
| `imprint_responsible_person_city` | String | City name. |
| `imprint_responsible_person_phone` | String | Telephone number. |
| `imprint_responsible_person_fax` | String | Optional fax number. |
| `imprint_responsible_person_email` | String | Contact email address. |
| `imprint_responsible_person_extra` | Boolean | Enable a second responsible person block (e.g., for joint projects). |
| `imprint_responsible_person_extra_*` | String | Supports the same suffixes (`_name`, `_organization`, `_co`, `_street`, `_postal_code`, `_city`, `_phone`, `_fax`, `_email`). |
| `imprint_webmaster_name` | String | Technical contact person or team name. |
| `imprint_webmaster_organization` | String | Technical contact organization (optional). |
| `imprint_webmaster_phone` | String | Technical contact phone (optional). |
| `imprint_webmaster_email` | String | Technical contact email address. |
| `imprint_optional_new_section` | Boolean | Appends a custom HTML/Markdown section at the end of the imprint. |
| `imprint_optional_new_section_content_de` | String | Custom German content when `imprint_optional_new_section: true`. |
| `imprint_optional_new_section_content_en` | String | Custom English content when `imprint_optional_new_section: true`. |

### Example: Multi-Domain Imprint with Second Responsible Person

```yaml
legal:
  preset: "fau"
  imprint_scope_websites: "https://fau.de"
  imprint_websites_extra: true
  imprint_websites:
    - "https://fau.de"
    - "https://fau.de"
  imprint_responsible_person_name: "Prof. Dr. Jane Doe"
  imprint_responsible_person_organization: "Chair of Distributed Systems"
  imprint_responsible_person_street: "Martensstr. 3"
  imprint_responsible_person_postal_code: "91058"
  imprint_responsible_person_city: "Erlangen"
  imprint_responsible_person_email: "jane.doe@example.fau.de"
  imprint_responsible_person_extra: true
  imprint_responsible_person_extra_name: "Dr. John Smith"
  imprint_responsible_person_extra_organization: "Partner Institute"
  imprint_responsible_person_extra_email: "john.smith@example.fau.de"
```

---

## Privacy Policy Variables (`legal_type: privacy`)

Static Jekyll sites do not set cookies or run server-side form handlers by default, so all optional tracking and service flags default to `false`.

| Variable | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `privacy_technical_cookies` | Boolean | `false` | Displays the Cookies section. Keep `false` unless a client-side consent manager is integrated. |
| `privacy_technical_cookies_only_necessary` | Boolean | `true` | Indicates that only technically necessary session cookies are used. |
| `privacy_technical_javascript` | Boolean | `true` | Explains client-side JavaScript execution. |
| `privacy_technical_email` | Boolean | `true` | Explains data processing when visitors initiate contact via email. |
| `privacy_technical_services` | Boolean | `false` | Master toggle for the **Services** section (newsletters, contact forms, registration forms). |
| `privacy_technical_newsletter` | Boolean | `false` | Adds the newsletter data processing notice (requires `privacy_technical_services: true`). |
| `privacy_technical_newsletter_purpose_de` | String | `""` | German description of the newsletter's purpose. |
| `privacy_technical_newsletter_purpose_en` | String | `""` | English description of the newsletter's purpose. |
| `privacy_technical_contactforms` | Boolean | `false` | Adds the web contact form notice (requires `privacy_technical_services: true`). |
| `privacy_technical_registrationforms` | Boolean | `false` | Adds the event/course registration form notice (requires `privacy_technical_services: true`). |
| `privacy_external_service_providers` | Boolean | `false` | Enables the **Used external services and tools** section (e.g., for embedded videos or maps). |
| `service_providers_template` | List | `[]` | List of HTML/Markdown blocks describing each external service provider. |
| `privacy_optional_section_praeambel` | Boolean | `false` | Adds an introductory preamble above Section 1. |
| `privacy_optional_section_praeambel_content_de` / `_en` | String | `""` | Preamble text in German / English. |
| `privacy_optional_new_section_top` | Boolean | `false` | Adds a custom section right after the Data Protection Officer contact. |
| `privacy_optional_new_section_content_top_de` / `_en` | String | `""` | Custom top section text in German / English. |
| `privacy_optional_new_section` | Boolean | `false` | Adds a custom section before the closing statement. |
| `privacy_optional_new_section_content_de` / `_en` | String | `""` | Custom bottom section text in German / English. |

### Example: Enabling External Service Providers (e.g., Video Embeds)

```yaml
legal:
  preset: "fau"
  privacy_technical_cookies: false
  privacy_external_service_providers: true
  service_providers_template:
    - |
      <h4>FAU Video Portal (fau.tv)</h4>
      <p>Videos on this website are embedded via the FAU Video Portal operated by RRZE.</p>
```

---

## Accessibility Statement Variables (`legal_type: accessibility`)

| Variable | Type | Description |
| :--- | :--- | :--- |
| `accessibility_conformity_label` | String | Statement summarizing compliance status with BayDiV / BITV 2.0. |
| `accessibility_conformity_filled` | Boolean | Set to `true` when non-accessible content sections below should be rendered. |
| `accessibility_non_accessible_content_reasons` | Boolean | Displays reasons why specific content is not yet accessible. |
| `accessibility_non_accessible_content_list_de` / `_en` | String | List of non-accessible content items in German / English. |
| `accessibility_disproportionate_burden_de` / `_en` | String | Justification for disproportionate burden exemptions (Art. 5 Directive (EU) 2016/2102). |
| `accessibility_outside_scope_de` / `_en` | String | Content falling outside the scope of applicable legislation. |
| `accessibility_compliance_method_label` | String | Assessment method (e.g., `"Self-assessment"` or `"Selbstbewertung"`). |
| `accessibility_compliance_status_creation_date` | String | Date the statement was created (`DD.MM.YYYY`). |
| `accessibility_compliance_status_last_review_date` | String | Date of the most recent accessibility review (`DD.MM.YYYY`). |
| `accessibility_feedback_contact_person` | String | Contact person or unit for reporting accessibility barriers. |
| `accessibility_feedback_contact_organization` | String | Organization name for feedback contact (optional). |
| `accessibility_feedback_contact_street` | String | Street address for feedback contact (optional). |
| `accessibility_feedback_contact_postal_code` | String | Postal code for feedback contact (optional). |
| `accessibility_feedback_contact_city` | String | City for feedback contact (optional). |
| `accessibility_feedback_contact_phone` | String | Phone number for reporting barriers (optional). |
| `accessibility_feedback_contact_email` | String | Email address for reporting barriers. |
| `accessibility_feedback_contact_url` | String | Optional URL to an online barrier-reporting form. |

### Example: Partial Accessibility Compliance

```yaml
legal:
  preset: "fau"
  websites: "https://fau.de"
  accessibility_conformity_label: "This website is partially compliant with BayDiV."
  accessibility_conformity_filled: true
  accessibility_non_accessible_content_reasons: true
  accessibility_non_accessible_content_list_en: |
    <ul>
      <li>Older PDF lecture slides published before September 2018 are not fully tagged for screen readers.</li>
    </ul>
  accessibility_compliance_method_label: "Self-assessment"
  accessibility_compliance_status_creation_date: "11.12.2026"
  accessibility_feedback_contact_person: "Web Accessibility Team"
  accessibility_feedback_contact_email: "accessibility@example.fau.de"
```


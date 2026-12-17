---
layout: page
title: "Legal Pages Configuration"
permalink: /configuration/legal-configuration/
---

<style>
  .wp-block-post-content table td:first-child code {
    display: inline-block;
    padding-left: 1.25em;
    text-indent: -1.25em;
  }
</style>

This theme integrates the standardized legal templates from **rrze-legal** to generate **Imprint** (*Impressum*), **Privacy Policy** (*Datenschutzerklärung*), and **Accessibility Statement** (*Erklärung zur Barrierefreiheit*) pages in German (`de`) and English (`en`).

## Quick Start

1. Create Markdown pages using the dedicated legal layouts (`imprint`, `privacy`, or `accessibility`) and set `lang` to `"de"` or `"en"`:

```yaml
---
layout: privacy
title: Privacy Policy
lang: en
permalink: /privacy/
---
```

2. Configure your site-specific legal details under the `legal:` key in `_config.yml`. Institutional details (legal representative, Data Protection Officer, supervisory authorities, IT security contact, whistleblower portal, and tax/bank IDs) are inherited automatically from `_data/legal_defaults.yml` based on `legal.preset`.

---

## General Settings

| Variable | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `preset` | String | `"fau"` | Institutional preset loaded from `_data/legal_defaults.yml`. Supported values: `"fau"`, `"utn"`, `"uk"`, `"cooperation"`, `"external"`. |
| `websites` | String | `nil` | Optional website list shown in the Accessibility Statement (*"The accessibility statement belongs to the following website(s)"*). Hidden unless explicitly set. |

---

## Imprint Variables (`layout: imprint`)

Imprint variables are intentionally decoupled from `fau_theme` so the legally responsible entity can differ from the site's general contact information. Sections such as **Responsible controlling authority**, **ID numbers**, **Report misuse of computers and network resources** (IT security), and **Whistleblower protection** render automatically whenever their underlying institutional or custom fields are present.

### Scope & Editorial Responsibility

| Variable | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| <code>imprint_scope_<wbr>websites</code> | String | `site.url` | Primary URL covered by the imprint. |
| <code>imprint_websites_<wbr>extra</code> | Boolean | `false` | Enables listing additional websites under `imprint_websites`. |
| `imprint_websites` | String / List | `nil` | Additional URLs covered by the imprint when `imprint_websites_extra: true`. |
| <code>imprint_responsible_<wbr>person_name</code> | String | `nil` | Name and title of the person responsible for content (§ 18 Abs. 2 MStV). |
| <code>imprint_responsible_<wbr>person_organization</code> | String | `nil` | Chair, institute, or organizational unit name. |
| <code>imprint_responsible_<wbr>person_co</code> | String | `nil` | Optional `c/o` address line. |
| <code>imprint_responsible_<wbr>person_street</code> | String | `nil` | Street and house number. |
| <code>imprint_responsible_<wbr>person_postal_code</code> | String | `nil` | Postal code. |
| <code>imprint_responsible_<wbr>person_city</code> | String | `nil` | City name. |
| <code>imprint_responsible_<wbr>person_phone</code> | String | `nil` | Telephone number. |
| <code>imprint_responsible_<wbr>person_fax</code> | String | `nil` | Optional fax number. |
| <code>imprint_responsible_<wbr>person_email</code> | String | `nil` | Contact email address. |
| <code>imprint_webmaster_<wbr>name</code> | String | `nil` | Technical contact person or webmaster team name. |
| <code>imprint_webmaster_<wbr>phone</code> | String | `nil` | Technical contact phone number (optional). |
| <code>imprint_webmaster_<wbr>fax</code> | String | `nil` | Technical contact fax number (optional). |
| <code>imprint_webmaster_<wbr>email</code> | String | `nil` | Technical contact email address. |

### Optional Imprint Sections & Institutional Overrides

| Variable | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| <code>imprint_optional_<wbr>image_rights</code> | Boolean | `false` | Adds a custom section for image credits / copyright notices. |
| <code>imprint_optional_<wbr>image_rights_<wbr>content</code> | String | `nil` | German image rights text (`_en` suffix for English). |
| <code>imprint_optional_<wbr>new_section</code> | Boolean | `false` | Adds a custom section before the closing terms of use. |
| <code>imprint_optional_<wbr>new_section_<wbr>content</code> | String | `nil` | German custom section content (`_en` suffix for English). |
| <code>imprint_supervisory_<wbr>authority_*</code> | String | Preset | Inherited from `preset` (`_name`, `_postal_street`, `_postal_code`, `_postal_city`, `_url`, `_phone`, `_fax`, `_email`). |
| <code>imprint_id_<wbr>numbers_*</code> | String | Preset | Inherited from `preset` (`_ustg`, `_tax`, `_duns`, `_eori`, `_kontoinhaber`, `_iban`, `_bankname`, `_bic`). |
| <code>imprint_it_<wbr>security_*</code> | String | Preset | Inherited from `preset` (`_name`, `_email`, `_url`, `_phone`, `_postal_co`, `_postal_street`, `_postal_code`, `_postal_city`). |
| <code>imprint_whistleblower_<wbr>system_*</code> | String | Preset | Inherited from `preset` (`_url`, `_linktitle`). |

### Example: Imprint Configuration

```yaml
legal:
  preset: "fau"
  imprint_scope_websites: "https://fau.de"
  imprint_responsible_person_name: "Prof. Dr. Jane Doe"
  imprint_responsible_person_organization: "Chair of Distributed Systems"
  imprint_responsible_person_street: "Martensstr. 3"
  imprint_responsible_person_postal_code: "91058"
  imprint_responsible_person_city: "Erlangen"
  imprint_responsible_person_phone: "+49 9131 85-00000"
  imprint_responsible_person_email: "jane.doe@example.fau.de"
  imprint_webmaster_name: "Webmaster Team"
  imprint_webmaster_email: "webmaster@example.fau.de"
```

---

## Privacy Policy Variables (`layout: privacy`)

Static Jekyll sites do not set tracking cookies or run server-side form handlers by default, so optional service and third-party provider sections default to `false`.

| Variable | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| <code>privacy_technical_<wbr>services</code> | Boolean | `false` | Master toggle for the **Services** section (newsletters, contact forms, registration forms). |
| <code>privacy_technical_<wbr>newsletter</code> | Boolean | `false` | Adds the newsletter processing notice (requires `privacy_technical_services: true`). |
| <code>privacy_technical_<wbr>contactforms</code> | Boolean | `false` | Adds the contact form processing notice (requires `privacy_technical_services: true`). |
| <code>privacy_technical_<wbr>registrationforms</code> | Boolean | `false` | Adds the event/course registration form notice (requires `privacy_technical_services: true`). |
| <code>privacy_external_<wbr>service_providers</code> | Boolean | `false` | Enables the **Used external services and tools** section (e.g., for embedded videos or maps). |
| <code>service_providers_<wbr>template</code> | List | `[]` | List of external service entries rendered when `privacy_external_service_providers: true`. Each item can be either a plain HTML string or a mapping with `html` (HTML description block) and an optional `embed_provider` string (which renders the interactive two-click embed consent / revocation switch via `misc/external-embed-revoke.html`). |
| <code>privacy_optional_<wbr>section_praeambel</code> | Boolean | `false` | Adds an introductory preamble above Section 1. |
| <code>privacy_optional_<wbr>section_praeambel_<wbr>content</code> | String | `nil` | German preamble text (`_en` suffix for English). |
| <code>privacy_optional_<wbr>new_section_top</code> | Boolean | `false` | Adds a custom section right after the Data Protection Officer contact. |
| <code>privacy_optional_<wbr>new_section_<wbr>content_top</code> | String | `nil` | German top section text (`_en` suffix for English). |
| <code>privacy_optional_<wbr>new_section</code> | Boolean | `false` | Adds a custom section before the closing statement. |
| <code>privacy_optional_<wbr>new_section_<wbr>content</code> | String | `nil` | German bottom section text (`_en` suffix for English). |
| `privacy_dpo_*` | String | Preset | Data Protection Officer details inherited from `preset` (`_name`, `_person_name`, `_postal_co`, `_postal_street`, `_postal_code`, `_postal_city`, `_phone`, `_fax`, `_email`). |
| <code>privacy_supervisory_<wbr>authority_*</code> | String | Preset | Data protection supervisory authority inherited from `preset`. |

### Example: External Service Providers with Two-Click Consent Revocation

```yaml
legal:
  preset: "fau"
  privacy_external_service_providers: true
  service_providers_template:
    - html: |
        <h3>FAU Video Portal (fau.tv)</h3>
        <p>Videos on this website are embedded via a two-click solution using the FAU Video Portal operated by RRZE.</p>
      embed_provider: "FAU Video Portal (fau.tv)"
    - html: |
        <h3>YouTube</h3>
        <p>Videos on this website may be embedded via YouTube (Google Ireland Limited) in privacy-enhanced mode (youtube-nocookie.com).</p>
      embed_provider: "YouTube"
```

When `embed_provider` is specified, the Privacy Policy automatically renders a consent/revocation control (`misc/external-embed-revoke.html`) synchronized with the visitor's browser storage for that provider. Items without `embed_provider` (or plain HTML strings) render as static informational blocks.

---

## Accessibility Statement Variables (`layout: accessibility`)

Compliance status labels, alert styles, evaluation methods, and standardized non-accessible content items are synced directly from `upstream/rrze-legal` into `_data/legal_defaults.yml` (`_accessibility_meta`) and localized automatically for `de` and `en`.

### Compliance Status & Review Metadata

| Variable | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| <code>accessibility_compliance_<wbr>status_conformity</code> | String | `"1"` | Sets the declaration of conformity box (`style` + localized `label`) and controls whether the status table and non-accessible content section are displayed:<br>• `"2"`: **Completely compliant** (`alert-success`, hides non-accessible content list)<br>• `"1"`: **Partially compliant** (`alert-warning`, default)<br>• `"0"`: **Non-compliant** (`alert-danger`)<br>• `"-1"`: **Unknown / not rated** (`alert-danger`, hides status table and non-accessible content list) |
| <code>accessibility_compliance_<wbr>status_method</code> | String | `"1"` | Assessment method shown in the status table:<br>• `"1"`: **Self-Evaluation** (*Selbstbewertung*)<br>• `"2"`: **Third party rating** (*Bewertung durch Dritte*) |
| <code>accessibility_compliance_<wbr>status_creation_date</code> | String | `nil` | Date the accessibility statement was created (e.g., `"15.01.2026"`). |
| <code>accessibility_compliance_<wbr>status_last_review_date</code> | String | `nil` | Date of the most recent accessibility review (e.g., `"01.12.2026"`). |
| <code>accessibility_compliance_<wbr>status_report_url</code> | String | `nil` | Optional URL linking to a detailed accessibility test report. |

### Non-Accessible Content & Explanations

When `accessibility_compliance_status_conformity` is `"1"` (partially compliant) or `"0"` (non-compliant), you can toggle any combination of the 8 standardized `rrze-legal` deficiency items under `accessibility_statement_non_accessible_content_list` and supplement them with free-text explanations:

| Variable | Type | Description |
| :--- | :--- | :--- |
| <code>accessibility_statement_<wbr>non_accessible_<wbr>content_list</code> | Map / List | Boolean toggles (or list of keys) for standard non-accessible items:<br>• `pdf_not_accessible` (`"1"`): PDF documents not yet converted to accessible format<br>• `third_party_documents` (`"3"`): Third-party documents unavailable in accessible version<br>• `videos_no_subtitles` (`"4"`): Embedded videos without subtitles or transcription<br>• `maps_no_description` (`"5"`): Maps or directions missing textual descriptions<br>• `images_no_alt` (`"6"`): Graphics or images missing complete text descriptions<br>• `layout_tables` (`"7"`): Tables used for optical layout purposes<br>• `multilingual_lang_missing` (`"8"`): Multilingual passages missing HTML `lang` attributes<br>• `logo_contrast` (`"9"`): Insufficient contrast in full-title logo text |
| <code>accessibility_statement_<wbr>non_accessible_<wbr>content_text</code> | String | Additional German free-text list of non-accessible content (`_en` suffix for English). |
| <code>accessibility_statement_<wbr>non_accessible_<wbr>content_reason</code> | String | German justification for why accessibility could not yet be achieved (`_en` suffix for English). |
| <code>accessibility_statement_<wbr>non_accessible_<wbr>content_alternative</code> | String | German description of accessible alternatives available to users (`_en` suffix for English). |

### Feedback Mechanism & Supervisory Authority

| Variable | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| <code>accessibility_feedback_<wbr>contact_person</code> | String | `nil` | Name of the contact person or office for reporting accessibility barriers. |
| <code>accessibility_feedback_<wbr>contact_address</code> | String | `nil` | Postal address for barrier reports (optional). |
| <code>accessibility_feedback_<wbr>contact_phone</code> | String | `nil` | Telephone number for barrier reports (optional). |
| <code>accessibility_feedback_<wbr>contact_email</code> | String | `nil` | Email address for reporting accessibility barriers. |
| <code>accessibility_supervisory_<wbr>authority_*</code> | String | Preset | Enforcement body and legal references (`_name`, `_postal_co`, `_postal_street`, `_postal_code`, `_postal_city`, `_url`, `_url_law`, `_url_vo`) inherited from `preset`. |

### Example: Accessibility Statement Configuration

```yaml
legal:
  preset: "fau"
  accessibility_compliance_status_conformity: "1"
  accessibility_compliance_status_method: "1"
  accessibility_compliance_status_creation_date: "15.01.2026"
  accessibility_compliance_status_last_review_date: "01.12.2026"
  accessibility_statement_non_accessible_content_list:
    pdf_not_accessible: true
    third_party_documents: true
    videos_no_subtitles: false
    maps_no_description: false
    images_no_alt: true
    layout_tables: false
    multilingual_lang_missing: false
    logo_contrast: false
  accessibility_statement_non_accessible_content_reason_en: |
    <p>Older PDF lecture materials created prior to September 2018 are being replaced incrementally during course revisions.</p>
  accessibility_statement_non_accessible_content_alternative_en: |
    <p>Accessible versions of specific documents can be requested directly via the feedback contact below.</p>
  accessibility_feedback_contact_person: "Web Accessibility Team"
  accessibility_feedback_contact_email: "accessibility@example.fau.de"
```


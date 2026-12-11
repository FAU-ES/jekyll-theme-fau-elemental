#!/usr/bin/env python3
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
UPSTREAM_LEGAL = ROOT / "upstream" / "rrze-legal"
TOS_DIR = UPSTREAM_LEGAL / "templates" / "tos"
DATA_OUT = ROOT / "_data" / "legal_defaults.yml"
INCLUDES_ROOT = ROOT / "_includes"
LAYOUTS_ROOT = ROOT / "_layouts"
CATEGORIES = ("imprint", "privacy", "accessibility")


def unescape_php_string(raw):
    return raw[1:-1].replace("\\'", "'").replace('\\"', '"').replace("\\\\", "\\")


def parse_php_array(php_text):
    """Pure-Python parser for PHP associative/indexed arrays in data/tos.php."""
    text = re.sub(r"<\?php.*?\n", "", php_text)
    text = re.sub(r"^\s*(namespace|defined)\b.*?;\s*$", "", text, flags=re.MULTILINE)

    match = re.search(r"\$data\s*=\s*(\[.*\])\s*;", text, flags=re.DOTALL)
    if not match:
        raise ValueError("Could not locate $data = [...] in data/tos.php")
    expr = match.group(1)

    token_spec = [
        ("COMMENT", r"//[^\n]*|/\*.*?\*/"),
        ("I18N", r"__\(\s*(?P<I18N_STR>'(?:\\.|[^'])*'|\"(?:\\.|[^\"])*\")\s*,\s*(?:'(?:\\.|[^'])*'|\"(?:\\.|[^\"])*\")\s*\)"),
        ("SQUOTE", r"'(?:\\.|[^'])*'"),
        ("DQUOTE", r'"(?:\\.|[^"])*"'),
        ("ARROW", r"=>"),
        ("LBRACK", r"\["),
        ("RBRACK", r"\]"),
        ("COMMA", r","),
        ("BOOL", r"\b(?:true|false)\b"),
        ("NULL", r"\bnull\b"),
        ("NUM", r"\b\d+\b"),
        ("WS", r"\s+"),
    ]
    tok_regex = "|".join(f"(?P<{name}>{pattern})" for name, pattern in token_spec)
    tokens = []
    for m in re.finditer(tok_regex, expr, flags=re.DOTALL):
        kind = m.lastgroup
        val = m.group()
        if kind in ("WS", "COMMENT"):
            continue
        if kind == "I18N":
            val = unescape_php_string(m.group("I18N_STR"))
            kind = "STR"
        elif kind in ("SQUOTE", "DQUOTE"):
            val = unescape_php_string(val)
            kind = "STR"
        elif kind == "BOOL":
            val = val == "true"
        elif kind == "NULL":
            val = None
        elif kind == "NUM":
            val = int(val)
        tokens.append((kind, val))

    pos = 0

    def parse_value():
        nonlocal pos
        kind, val = tokens[pos]
        if kind == "LBRACK":
            pos += 1
            items = []
            is_dict = False
            while tokens[pos][0] != "RBRACK":
                first = parse_value()
                if tokens[pos][0] == "ARROW":
                    is_dict = True
                    pos += 1
                    second = parse_value()
                    items.append((first, second))
                else:
                    items.append(first)
                if tokens[pos][0] == "COMMA":
                    pos += 1
            pos += 1
            return dict(items) if is_dict else items
        elif kind in ("STR", "BOOL", "NULL", "NUM"):
            pos += 1
            return val
        raise SyntaxError(f"Unexpected token at {pos}: {tokens[pos]}")

    return parse_value()


def export_php_tos_data():
    """Parse upstream/rrze-legal/data/tos.php and flatten keys per preset."""
    tos_file = UPSTREAM_LEGAL / "data" / "tos.php"
    data = parse_php_array(tos_file.read_text(encoding="utf-8"))

    flattened = {}
    for preset, sections in data.get("items", {}).items():
        if not isinstance(sections, dict):
            continue
        flat = {
            "institution_name": sections.get("name", ""),
            "domains": sections.get("domains", []),
        }
        for section_key, values in sections.items():
            if section_key in ("name", "domains") or not isinstance(values, dict):
                continue
            for field, val in values.items():
                if field == "_readonly":
                    continue
                flat[f"{section_key}_{field}"] = val
        flattened[preset] = flat
    return flattened


def to_yaml(obj, indent=0):
    lines = []
    prefix = "  " * indent
    if isinstance(obj, dict):
        for k, v in obj.items():
            if isinstance(v, (dict, list)):
                lines.append(f"{prefix}{k}:")
                lines.append(to_yaml(v, indent + 1))
            elif isinstance(v, bool):
                lines.append(f"{prefix}{k}: {'true' if v else 'false'}")
            elif v is None or v == "":
                lines.append(f"{prefix}{k}: null")
            else:
                escaped = str(v).replace("\\", "\\\\").replace('"', '\\"')
                lines.append(f'{prefix}{k}: "{escaped}"')
    elif isinstance(obj, list):
        for item in obj:
            escaped = str(item).replace("\\", "\\\\").replace('"', '\\"')
            lines.append(f'{prefix}- "{escaped}"')
    return "\n".join(lines)


def get_category(name):
    for cat in CATEGORIES:
        if name == cat or name.startswith(f"{cat}-") or name.startswith(f"{cat}_"):
            return cat
    return "legal"


def convert_template_to_liquid(html_text, lang):
    """Convert rrze-legal template tags into Jekyll Liquid syntax."""
    service_providers_loop = (
        "{% for item in legal.service_providers_template %}"
        "{% if item['html'] %}"
        "{{ item['html'] }}"
        "{% assign embed_provider = item['embed_provider'] %}"
        "{% if embed_provider %}"
        "{% include misc/external-embed-revoke.html provider=embed_provider lang=legal_lang %}"
        "{% endif %}"
        "{% else %}"
        "{{ item }}"
        "{% endif %}"
        "{% endfor %}"
    )

    def replace_subtemplate(match):
        raw_name = match.group(1)
        hyphenated = raw_name.replace("_", "-")
        filename = f"{hyphenated}-{lang}.html"
        if (TOS_DIR / filename).exists():
            cat = get_category(hyphenated)
            return f"{{% include {cat}/{filename} %}}"

        if raw_name == "service_providers":
            return (
                "{% if legal.service_providers_template[0] %}"
                + service_providers_loop
                + "{% else %}"
                "{{ legal.service_providers_template }}"
                "{% endif %}"
            )

        var_name = f"{raw_name}_template"
        return (
            f"{{% if legal.{var_name}[0] %}}"
            f"{{% for item in legal.{var_name} %}}{{{{ item }}}}{{% endfor %}}"
            f"{{% else %}}"
            f"{{{{ legal.{var_name} }}}}"
            f"{{% endif %}}"
        )

    text = re.sub(r"\{\{=([a-zA-Z0-9_]+)_template\}\}", replace_subtemplate, html_text)
    text = re.sub(
        r"\{\{@service_providers_template\}\}.*?\{\{/@service_providers_template\}\}",
        service_providers_loop,
        text,
        flags=re.DOTALL,
    )
    text = re.sub(r"\{\{@([a-zA-Z0-9_]+)\}\}", r"{% for item in legal.\1 %}", text)
    text = re.sub(r"\{\{/@([a-zA-Z0-9_]+)\}\}", r"{% endfor %}", text)
    text = text.replace("{{=_val}}", "{{ item }}")
    text = re.sub(r"\{\{:([a-zA-Z0-9_-]*)\}\}", r"{% else %}", text)
    text = re.sub(r"\{\{/!?([a-zA-Z0-9_-]+)\}\}", r"{% endif %}", text)

    def replace_var(match):
        key = match.group(1)
        if "-" in key:
            return f'{{{{ legal["{key}"] }}}}'
        return f"{{{{ legal.{key} }}}}"

    text = re.sub(r"\{\{=([a-zA-Z0-9_-]+)\}\}", replace_var, text)

    def replace_unless(match):
        key = match.group(1)
        accessor = f'legal["{key}"]' if "-" in key else f"legal.{key}"
        return f"{{% unless {accessor} %}}"

    text = re.sub(r"\{\{!([a-zA-Z0-9_-]+)\}\}", replace_unless, text)

    def replace_if(match):
        key = match.group(1)
        accessor = f'legal["{key}"]' if "-" in key else f"legal.{key}"
        return f"{{% if {accessor} %}}"

    text = re.sub(r"\{\{([a-zA-Z0-9_-]+)\}\}", replace_if, text)
    
    # Strip WordPress-only #RRZELegalBanner cookie preferences trigger button and its intro paragraph
    text = re.sub(
        r"<p>\s*(?:Alle im Webauftritt verwendeten Cookies können individuell eingesehen|All cookies used on the website can be viewed individually).*?</p>\s*(?:<p>\s*)?<button[^>]*rrzelegal-cookie-preference[^>]*>.*?</button>(?:\s*</p>)?",
        "",
        text,
        flags=re.DOTALL,
    )

    return text


def write_layout_file(category):
    """Generate _layouts/<category>.html matching _layouts/page.html structure."""
    de_raw = (TOS_DIR / f"{category}-de.html").read_text(encoding="utf-8").strip()
    en_raw = (TOS_DIR / f"{category}-en.html").read_text(encoding="utf-8").strip()

    de_liquid = convert_template_to_liquid(de_raw, "de")
    en_liquid = convert_template_to_liquid(en_raw, "en")

    extra_class = " rrze-legal-privacy-numbered-headings" if category == "privacy" else ""

    layout_content = f"""---
layout: default
---
{{% comment %}} Auto-generated from upstream/rrze-legal/templates/tos/{category}-*.html {{% endcomment %}}
{{% assign legal_lang = page.lang | default: site.lang | default: site.fau_theme.language | default: "de" | slice: 0, 2 | downcase %}}
{{% assign legal = site | build_legal_context %}}

<main id="main" lang="{{{{ legal_lang }}}}">
  {{% include components/hero-page.html %}}

  <div class="is-layout-flow wp-block-post-content rrze-legal{extra_class}">
    {{% if legal_lang == "en" %}}
{en_liquid}
    {{% else %}}
{de_liquid}
    {{% endif %}}
    {{{{ content }}}}
  </div>
</main>
"""
    (LAYOUTS_ROOT / f"{category}.html").write_text(layout_content, encoding="utf-8")


def main():
    if not UPSTREAM_LEGAL.exists():
        print(f"Skipping legal generation: {UPSTREAM_LEGAL} not found.")
        return

    # 1. Generate _data/legal_defaults.yml
    flattened_presets = export_php_tos_data()
    DATA_OUT.parent.mkdir(parents=True, exist_ok=True)
    DATA_OUT.write_text(
        "# Auto-generated from upstream/rrze-legal/data/tos.php\n"
        + to_yaml(flattened_presets)
        + "\n",
        encoding="utf-8",
    )

    # 2. Clean old _includes/legal/ and _layouts/legal.html if present
    legacy_dir = INCLUDES_ROOT / "legal"
    if legacy_dir.exists():
        for old_file in legacy_dir.glob("*.html"):
            old_file.unlink()
        legacy_dir.rmdir()

    legacy_layout = LAYOUTS_ROOT / "legal.html"
    if legacy_layout.exists():
        legacy_layout.unlink()

    # 3. Clean category include directories
    for cat in CATEGORIES:
        cat_dir = INCLUDES_ROOT / cat
        cat_dir.mkdir(parents=True, exist_ok=True)
        for old_file in cat_dir.glob("*.html"):
            old_file.unlink()

    # 4. Write top-level templates directly as _layouts/{imprint,privacy,accessibility}.html
    #    and sub-templates as components in _includes/{imprint,privacy,accessibility}/
    LAYOUTS_ROOT.mkdir(parents=True, exist_ok=True)
    top_level_files = {f"{cat}-{lang}.html" for cat in CATEGORIES for lang in ("de", "en")}

    for cat in CATEGORIES:
        write_layout_file(cat)

    for src_path in sorted(TOS_DIR.glob("*.html")):
        if src_path.name in top_level_files:
            continue
        lang = "en" if src_path.stem.endswith("-en") else "de"
        cat = get_category(src_path.stem)
        converted = convert_template_to_liquid(src_path.read_text(encoding="utf-8"), lang)
        (INCLUDES_ROOT / cat / src_path.name).write_text(converted, encoding="utf-8")

    print(f"Generated {DATA_OUT}, _layouts/{{imprint,privacy,accessibility}}.html, and component includes in _includes/{{imprint,privacy,accessibility}}/")


if __name__ == "__main__":
    main()

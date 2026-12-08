#!/usr/bin/env python3
import re
import sys
from pathlib import Path

try:
    import yaml
except ImportError:
    yaml = None


def parse_php_array(php_path: Path) -> dict:
    """Parse flat PHP associative array entries from fau-orga-breadcrumb data/*.php."""
    text = php_path.read_text(encoding="utf-8")
    # Strip block comments and single-line // comments (outside URLs)
    text = re.sub(r"/\*.*?\*/", "", text, flags=re.S)
    text = re.sub(r"(?m)^\s*//.*$", "", text)

    entries = {}
    entry_pattern = re.compile(
        r"""['"]([^'"]+)['"]\s*=>\s*\[(.*?)\]\s*,""",
        re.S,
    )
    kv_pattern = re.compile(
        r"""['"]([^'"]+)['"]\s*=>\s*(?:['"]((?:\\.|[^'"])*)['"]|(null|true|false))""",
        re.S,
    )

    for match in entry_pattern.finditer(text):
        node_id = match.group(1)
        body = match.group(2)
        props = {"id": node_id}
        for kv in kv_pattern.finditer(body):
            key = kv.group(1)
            if kv.group(2) is not None:
                val = kv.group(2).replace("\\'", "'").replace('\\"', '"').strip()
            else:
                lit = kv.group(3)
                val = None if lit == "null" else (lit == "true")
            props[key] = val
        entries[node_id] = props

    return entries


def build_tree(entries: dict) -> list:
    """Convert flat parent-referenced dict into nested list preserving PHP insertion order."""
    children_map = {k: [] for k in entries}
    roots = []

    for node_id, props in entries.items():
        if props.get("hide") is True:
            continue
        parent_id = props.get("parent")
        if parent_id and parent_id in children_map:
            children_map[parent_id].append(node_id)
        else:
            roots.append(node_id)

    def serialize(node_id: str) -> dict:
        props = entries[node_id]
        node = {
            "id": str(node_id),
            "title": props.get("title", ""),
        }
        if props.get("url"):
            node["url"] = props["url"]
        if props.get("faculty"):
            node["faculty"] = props["faculty"]
        kids = [serialize(cid) for cid in children_map[node_id]]
        if kids:
            node["children"] = kids
        return node

    return [serialize(rid) for rid in roots]


def dump_yaml_fallback(nodes: list, indent: int = 0) -> str:
    """Zero-dependency YAML emitter in case PyYAML is not installed."""
    lines = []
    prefix = " " * indent
    for node in nodes:
        lines.append(f'{prefix}- id: "{node["id"]}"')
        escaped_title = node["title"].replace('"', '\\"')
        lines.append(f'{prefix}  title: "{escaped_title}"')
        if "url" in node:
            lines.append(f'{prefix}  url: "{node["url"]}"')
        if "faculty" in node:
            lines.append(f'{prefix}  faculty: "{node["faculty"]}"')
        if "children" in node:
            lines.append(f"{prefix}  children:")
            lines.append(dump_yaml_fallback(node["children"], indent + 4))
    return "\n".join(lines)


def main():
    data_dir = Path("upstream/fau-orga-breadcrumb/data")
    out_dir = Path("_data")
    out_dir.mkdir(parents=True, exist_ok=True)

    for lang in ("en", "de"):
        src = data_dir / f"fau-elemental-orga-{lang}.php"
        if not src.exists():
            print(f"Warning: {src} not found, skipping.", file=sys.stderr)
            continue

        entries = parse_php_array(src)
        tree = build_tree(entries)
        out_file = out_dir / f"structure_{lang}.yml"

        header = f"# Auto-generated from {src} by scripts/generate-structure.py\n"
        if yaml is not None:
            body = yaml.safe_dump(tree, allow_unicode=True, sort_keys=False)
        else:
            body = dump_yaml_fallback(tree) + "\n"

        out_file.write_text(header + body, encoding="utf-8")
        print(f"Generated {out_file} ({len(entries)} entries)")


if __name__ == "__main__":
    main()

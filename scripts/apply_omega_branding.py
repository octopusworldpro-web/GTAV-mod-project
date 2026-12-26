#!/usr/bin/env python3
"""Change only the compact visual NS badge to OM.

All other NS wording, labels, identifiers, package names, JNI symbols,
preference keys, and file paths are intentionally preserved.
Usage: python3 scripts/apply_omega_branding.py <decoded-apk-root>
"""
from pathlib import Path
import sys

if len(sys.argv) != 2:
    raise SystemExit("usage: apply_omega_branding.py <decoded-apk-root>")

root = Path(sys.argv[1]).resolve()
if not root.is_dir():
    raise SystemExit(f"not a directory: {root}")

# The standalone two-letter badge in the floating visual banner only.
replacements = {'"NS"': '"OM"'}

extensions = {".java", ".smali", ".xml"}
changed = []
for path in root.rglob("*"):
    if not path.is_file() or path.suffix.lower() not in extensions:
        continue
    try:
        original = path.read_text(encoding="utf-8")
    except (UnicodeDecodeError, OSError):
        continue
    updated = original
    for old, new in replacements.items():
        updated = updated.replace(old, new)
    if updated != original:
        path.write_text(updated, encoding="utf-8")
        changed.append(str(path.relative_to(root)))

print(f"Updated {len(changed)} files")
for item in changed:
    print(item)

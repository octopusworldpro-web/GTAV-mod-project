#!/usr/bin/env python3
"""Apply OmegA Mod user-facing branding without renaming JNI/API identifiers.

Usage: python3 scripts/apply_omega_branding.py <decoded-apk-root>
Only exact display-string literals are changed. Class names, package names,
method names, preference keys, file paths, and JNI symbols are deliberately
left unchanged.
"""
from pathlib import Path
import sys

if len(sys.argv) != 2:
    raise SystemExit("usage: apply_omega_branding.py <decoded-apk-root>")

root = Path(sys.argv[1]).resolve()
if not root.is_dir():
    raise SystemExit(f"not a directory: {root}")

replacements = {
    '"NS Trainer"': '"OmegA Mod"',
    '"NS Trainer Files"': '"OmegA Mod Files"',
    '"NS Trainer Files"': '"OmegA Mod Files"',
    '"Not an exposed NS Trainer document"': '"Not an exposed OmegA Mod document"',
    '"NS Speedometer"': '"OM Speedometer"',
    '"NS Wanted Lighting"': '"OM Wanted Lighting"',
    '"NS SERVICE"': '"OM SERVICE"',
    '"Custom NS"': '"Custom OM"',
    '"Could not prepare NS gameconfig"': '"Could not prepare OM gameconfig"',
    # Compact badge shown in the floating notification/banner.
    '"NS"': '"OM"',
    "NS Trainer Files": "OmegA Mod Files",
    "NS Trainer": "OmegA Mod",
    "NS Speedometer": "OM Speedometer",
    "NS Wanted Lighting": "OM Wanted Lighting",
    "NS SERVICE": "OM SERVICE",
    "Custom NS": "Custom OM",
    "Could not prepare NS gameconfig": "Could not prepare OM gameconfig",
    "Not an exposed NS Trainer document": "Not an exposed OmegA Mod document",
}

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

#!/usr/bin/env python3
"""Change only the NS badge literal in the floating NSBanner smali class.

No other visible wording, identifiers, package names, JNI symbols,
preference keys, paths, or resources are modified.
Usage: python3 scripts/apply_omega_branding.py <decoded-apk-root>
"""
from pathlib import Path
import re
import sys

if len(sys.argv) != 2:
    raise SystemExit("usage: apply_omega_branding.py <decoded-apk-root>")

root = Path(sys.argv[1]).resolve()
if not root.is_dir():
    raise SystemExit(f"not a directory: {root}")

candidates = list(root.glob("smali*/com/thegwchr/fuzzy/NSBanner.smali"))
if len(candidates) != 1:
    raise SystemExit(f"expected exactly one NSBanner.smali, found {len(candidates)}")

target = candidates[0]
original = target.read_text(encoding="utf-8")
pattern = re.compile(r'(?m)^(\s*const-string(?:/jumbo)?\s+\w+, )"NS"(\s*)$')
updated, count = pattern.subn(r'\1"OM"\2', original)
if count != 1:
    raise SystemExit(f"expected exactly one standalone NS badge literal, found {count}")

target.write_text(updated, encoding="utf-8")
print(f"Updated visual badge only: {target.relative_to(root)}")

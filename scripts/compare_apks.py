#!/usr/bin/env python3
"""Create a deterministic file/size/hash comparison for two decoded APK trees."""
import argparse, hashlib, json
from pathlib import Path

def inventory(root):
    result = {}
    for p in sorted(Path(root).rglob("*")):
        if p.is_file():
            rel = p.relative_to(root).as_posix()
            h = hashlib.sha256()
            with p.open("rb") as f:
                for block in iter(lambda: f.read(1024 * 1024), b""):
                    h.update(block)
            result[rel] = {"size": p.stat().st_size, "sha256": h.hexdigest()}
    return result

def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("original", nargs="?")
    ap.add_argument("mod", nargs="?")
    ap.add_argument("output", nargs="?")
    ap.add_argument("--summary", action="store_true")
    args = ap.parse_args()
    if args.summary:
        data = json.loads(Path(args.original).read_text())
        print("# APK structural comparison\n")
        print(f"- Original files: {data['counts']['original']}")
        print(f"- Mod files: {data['counts']['mod']}")
        print(f"- Only in original: {len(data['only_original'])}")
        print(f"- Only in mod: {len(data['only_mod'])}")
        print(f"- Same path, different content: {len(data['changed'])}")
        print("\n## Largest changed files")
        for row in sorted(data["changed"], key=lambda x: max(x["original"]["size"], x["mod"]["size"]), reverse=True)[:100]:
            print(f"- {row['path']} — {row['original']['size']} → {row['mod']['size']} bytes")
        return
    a, b = inventory(args.original), inventory(args.mod)
    changed = [{"path": k, "original": a[k], "mod": b[k]} for k in sorted(a.keys() & b.keys()) if a[k]["sha256"] != b[k]["sha256"]]
    payload = {"counts":{"original":len(a),"mod":len(b)},"only_original":sorted(a.keys()-b.keys()),"only_mod":sorted(b.keys()-a.keys()),"changed":changed}
    Path(args.output).write_text(json.dumps(payload, indent=2) + "\n")

if __name__ == "__main__":
    main()

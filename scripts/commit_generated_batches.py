#!/usr/bin/env python3
"""Commit generated files in small batches; oversized files stay in the Actions artifact."""
import subprocess, sys
from pathlib import Path
ROOT = Path(sys.argv[1])
MAX_BATCH = 30 * 1024 * 1024
MAX_FILE = 45 * 1024 * 1024
SKIP_SUFFIXES = {".apk", ".aab"}
def run(*cmd):
    subprocess.run(cmd, check=True)
files = []
for p in sorted(ROOT.rglob("*")):
    if not p.is_file():
        continue
    if p.suffix.lower() in SKIP_SUFFIXES:
        continue
    size = p.stat().st_size
    if size >= MAX_FILE:
        print(f"ARTIFACT ONLY: {p} ({size} bytes)")
        continue
    files.append((p, size))
batch, total, number = [], 0, 0
def commit(items, idx):
    if not items:
        return
    run("git", "add", "--", *[str(p) for p in items])
    staged = subprocess.check_output(["git", "diff", "--cached", "--name-only"], text=True).splitlines()
    if not staged:
        return
    run("git", "commit", "-m", f"Add decompiled APK sources batch {idx:03d}")
    run("git", "push", "origin", "HEAD:reverse-engineering")
    print(f"PUSHED batch {idx:03d}: {len(staged)} files")
for path, size in files:
    if batch and total + size > MAX_BATCH:
        number += 1
        commit(batch, number)
        batch, total = [], 0
    batch.append(path)
    total += size
if batch:
    number += 1
    commit(batch, number)
print(f"Completed {number} size-limited batches.")

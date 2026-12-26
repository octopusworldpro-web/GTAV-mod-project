#!/usr/bin/env python3
"""Commit generated text/source files in small batches; binaries remain in Actions artifact."""
import subprocess, sys
from pathlib import Path

ROOT = Path(sys.argv[1])
MAX_BATCH = 30 * 1024 * 1024
MAX_FILE = 45 * 1024 * 1024
SOURCE_SUFFIXES = {
    ".java", ".kt", ".xml", ".smali", ".json", ".txt", ".md", ".yml",
    ".yaml", ".properties", ".pro", ".mf", ".gradle", ".sh", ".py",
    ".html", ".css", ".js", ".cfg", ".ini", ".toml", ".csv"
}
def run(*cmd):
    subprocess.run(cmd, check=True)

files = []
artifact_only = 0
for p in sorted(ROOT.rglob("*")):
    if not p.is_file():
        continue
    size = p.stat().st_size
    if p.suffix.lower() not in SOURCE_SUFFIXES:
        artifact_only += 1
        continue
    if size >= MAX_FILE:
        print(f"ARTIFACT ONLY (single file exceeds safe Git ceiling): {p} ({size} bytes)")
        artifact_only += 1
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
    print(f"PUSHED batch {idx:03d}: {len(staged)} source files")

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
print(f"Completed {number} source batches; {artifact_only} binary/oversized files remain in Actions artifact.")

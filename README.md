# GTA V APK Reverse Engineering

Run **Actions → APK Reverse Engineering → Run workflow**. The default release tag is v1.0.0-beta.1 and must contain original.apk and mod-referace.apk.

## Output
- reverse-engineering/generated/original/source: JADX Java decompilation
- reverse-engineering/generated/original/resources: APKTool manifest, resources, assets and smali
- reverse-engineering/generated/mod/source: JADX Java decompilation
- reverse-engineering/generated/mod/resources: APKTool manifest, resources, assets and smali
- reverse-engineering/generated/analysis: hashes, logs and structural comparison

Generated output is committed to the reverse-engineering branch in batches capped at about 30 MiB. Individual files at or above 45 MiB remain in the downloadable Actions artifact. APK binaries are never committed to Git.

JADX output is reconstructed code, not original source. Native .so files are extracted as binaries and need separate native analysis; they cannot be restored to original C/C++ source. This workflow analyzes only: it does not patch/re-sign an APK, bypass integrity checks, or access the 73 GB local game data.

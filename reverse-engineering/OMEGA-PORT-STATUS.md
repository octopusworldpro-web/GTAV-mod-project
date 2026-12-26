# OmegA Mod Port Status

Updated base and old reference were unpacked from the successful reverse-engineering artifact on 2026-12-26. The exact APK binaries were subsequently staged and SHA-256 verified from GitHub Actions run `51937837066`.

## Verified APKs

- Updated base: `original.apk`, 82,319,067 bytes, SHA-256 `e6d2c790aa8540383761635935d954e6c93c4a32d1ab9197ec380f0ff17114d8`.
- Old Trainer reference: `mod-referace.apk`, 93,682,451 bytes, SHA-256 `a0730c28fc88ddeeb99e4573ad712010adc1770f07101fc18906a565f823607a`.
- Updated base: version 1.73.0, application ID `com.thegwchr.fuzzy.bootstrap`.
- Old reference: version 1.61.1, same application ID.

## Verified integration facts

- Reference contains 258 Smali classes under `com.openiv.gtavloader`.
- Updated manifest has no Trainer service declaration; reference declares `com.openiv.gtavloader.NSMenuService` in process `:game`.
- Updated `GTAVNativeActivity` must retain its JNI identity. Trainer bridge calls into this activity for the game window manager.
- Reference Trainer depends on `com.thegwchr.fuzzy.NSHistory` and `NSFileAccess`, both absent from Updated.
- Reference includes `libshv.so`, `libnsspeednative.so`, and `libopeniv.so`; Updated does not.
- The Updated and reference `libgtav.so` binaries differ. Updated `libgtav.so` must never be replaced.

## Unsafe legacy behavior excluded

- Reference `NSFileAccess.apply()` scans user/game directories and changes read/write permissions on selected save/config files. Do not port it.
- Reference `NSApplication` performs a one-time import of bundled saves. Do not port it.
- Old Trainer startup is not mode-gated. Do not copy that behavior.
- No online lock, signature/native integrity check, or game protection bypass.

## Existing safety scaffold

- `omega-port/src/main/java/com/omega/gtavmod/TrainerLaunchPolicy.java`: Story default OFF, Sandbox default ON, online sessions denied.
- `omega-port/src/main/java/com/omega/gtavmod/SandboxSaveIsolation.java`: canonical path containment; rejects traversal and overlapping roots.
- `omega-port/src/test/java/com/omega/gtavmod/OmegAIntegrationSelfTest.java`: self-test passed for launch defaults, online denial, path containment, traversal rejection, and root separation.

## Current completion state

The APK binaries are available and static port analysis is complete. Trainer integration into Updated is still in progress: no modified APK has been built, signed, installed, or gameplay-tested. Next work is a controlled class/resource/native merge, safe compatibility shims, mode-gated service startup, and DEX/resource/native verification. Signing credentials exposed in the public repository must be rotated and kept outside the repository before release.

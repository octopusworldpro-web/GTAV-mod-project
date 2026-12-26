# OmegA Mod integration scaffold

This branch contains the first isolated safety layer, verified APK port audit, and safe legacy compatibility shims.

## Implemented and verified

- `TrainerLaunchPolicy`: Story defaults OFF, Sandbox defaults ON; online sessions are always denied.
- `SandboxSaveIsolation`: canonical-path containment for Sandbox saves; rejects traversal and overlapping Story/Sandbox roots.
- Java self-test passed for defaults, online denial, Sandbox containment, traversal rejection, and Story/Sandbox root separation.
- Both release APK binaries were staged from GitHub Actions and SHA-256 verified.
- No-op `NSFileAccess` and `NSHistory` compatibility shims are added under `omega-port/compat`; they do not scan directories, change permissions, or clear history.

## Current integration status

The 1.73.0 Updated APK and 1.61.1 Trainer reference are available for static analysis. The reference contains 258 Trainer Smali classes and legacy JNI dependencies absent from Updated. Its old file-access helper changes permissions on save/config files, and its Application class can import bundled saves. Neither behavior will be copied.

The JNI library `libnsspeednative.so` binds to the old `com.openiv.gtavloader.NSNativeSpeed` class name; `libshv.so` binds to the existing `com.thegwchr.fuzzy.GTAVNativeActivity` name. The Updated `libgtav.so` is different and must not be replaced. See [PORT-AUDIT.md](PORT-AUDIT.md).

The Trainer is **not yet integrated** into the Updated APK. No modified APK has been built, signed, installed, or gameplay-tested. Do not treat this scaffold as a release.

## Required integration gates

1. Port Trainer classes to `com.omega.gtavmod`, retaining the Updated app ID and JNI-bound compatibility classes.
2. Inject the no-op legacy shims; do not copy broad file scans, chmod operations, save imports, or Story save redirection.
3. Verify `libshv.so` against the Updated engine before enabling native Trainer commands; never replace Updated `libgtav.so`.
4. Merge only required resources and manifest entries.
5. Wire explicit mode gating: Story OFF by default, Sandbox ON by default, online always denied.
6. Build, inspect manifest/DEX/resources/native symbols, sign with a rotated key stored outside the public repository, and test on-device.

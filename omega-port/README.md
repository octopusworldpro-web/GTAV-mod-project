# OmegA Mod integration scaffold

This branch contains the first isolated safety layer and the verified APK port audit.

## Implemented and verified

- `TrainerLaunchPolicy`: Story defaults OFF, Sandbox defaults ON; online sessions are always denied.
- `SandboxSaveIsolation`: canonical-path containment for Sandbox saves; rejects traversal and overlapping Story/Sandbox roots.
- Java self-test passed for defaults, online denial, Sandbox containment, traversal rejection, and Story/Sandbox root separation.
- Both release APK binaries were staged from GitHub Actions and SHA-256 verified. See [PORT-AUDIT.md](PORT-AUDIT.md).

## Current integration status

The 1.73.0 Updated APK and 1.61.1 Trainer reference are now available for static analysis. The reference contains 258 Trainer Smali classes, but depends on legacy classes and native libraries absent from Updated. Its old file-access helper changes permissions on save/config files, and its Application class can import bundled saves. Neither behavior will be copied.

The Trainer is **not yet integrated** into the Updated APK. No modified APK has been built, signed, installed, or gameplay-tested. Do not treat this scaffold as a release.

## Required integration gates

1. Port Trainer classes to `com.omega.gtavmod`, preserving the Updated app ID and JNI-bound `com.thegwchr.fuzzy.GTAVNativeActivity` identity.
2. Add narrow compatibility shims; do not copy broad file scans, chmod operations, save imports, or Story save redirection.
3. Merge only required resources and Trainer native dependencies. Never replace Updated `libgtav.so`.
4. Wire explicit mode gating: Story OFF by default, Sandbox ON by default, online always denied.
5. Build, inspect manifest/DEX/resources/native symbols, sign with a rotated key stored outside the public repository, and test on-device.

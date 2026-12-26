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
- Reference Trainer calls into `com.thegwchr.fuzzy.GTAVNativeActivity` for its game window manager and native bridge.
- Reference Trainer depends on `NSHistory.exit(Context)` and `NSFileAccess.apply/file/path`; these classes are absent from Updated.
- Reference includes `libshv.so`, `libnsspeednative.so`, and `libopeniv.so`; Updated does not.
- `libshv.so` exports JNI methods for `com.thegwchr.fuzzy.GTAVNativeActivity`, including the online-lock query. `libnsspeednative.so` exports JNI methods for `com.openiv.gtavloader.NSNativeSpeed`.
- Updated and reference `libgtav.so` binaries differ. Updated `libgtav.so` must never be replaced.

## Trainer merge gate — current blocker

A reproducible static gate is now available at `scripts/audit_trainer_merge.py`. It compares the decoded Updated APK against the reference before any class/resource merge.

Verified against the staged APK decodes:

- Reference Trainer package contains 258 Smali classes; 0 are currently present in Updated.
- The reference `NSMenuService` has 106 direct missing Trainer-package class dependencies in Updated.
- Updated `GTAVNativeActivity` is missing all 7 methods expected by the old Trainer bridge: `getStorySafeState`, `trainerWindowManager`, `shvEngineReady`, `shvOnlineLocked`, `shvQueue`, `shvReply`, and `shvTickCount`.
- Reference manifest declares `NSMenuService`; Updated manifest does not.
- Reference contains `NSBanner`; Updated does not.
- Audit gate result: **FAIL**. The integration is not complete and the old service must not be copied or launched as-is.

The missing native methods cannot safely be recreated as active game controls without a verified Updated-version adapter. Any eventual UI-only port must fail closed for game-changing actions, preserve online lock, and keep Story/Sandbox save paths isolated. The merge gate must pass before the integration step can be marked complete.

## Unsafe legacy behavior excluded

- Reference `NSFileAccess.apply()` scans user/game directories and changes read/write permissions on selected save/config files. Do not port it.
- Reference `NSApplication` performs a one-time import of bundled saves. Do not port it.
- Old Trainer startup is not mode-gated. Do not copy that behavior.
- No online lock, signature/native integrity check, or game protection bypass.

## OmegA visual branding

- Only the compact visual `NS` badge in the floating banner changes to `OM`.
- All other visible wording remains unchanged, including `NS Trainer`, speedometer, wanted-lighting, service, and file-provider labels.
- `scripts/apply_omega_branding.py` now performs only the exact standalone badge-literal replacement; package/class/JNI identifiers, preference keys, and file paths are untouched.
- A build attempt confirmed the Updated 1.73.0 APK has no `NSBanner.smali`; the banner exists only in the old Trainer reference. Therefore a standalone visual-only rebuild is not valid before the Trainer overlay merge. The premature build workflow was removed. The exact visual-only patch remains ready for the overlay merge stage.

## Compatibility shims and native gate added

- `omega-port/compat/src/main/java/com/thegwchr/fuzzy/NSFileAccess.java`: no-op implementations for legacy calls; no directory scan or chmod.
- `omega-port/compat/src/main/java/com/thegwchr/fuzzy/NSHistory.java`: no-op exit hook; no history deletion or rewrite.
- `omega-port/src/main/java/com/omega/gtavmod/NativeTrainerBridge.java`: fail-closed adapter boundary; no native commands without an installed version-verified adapter.
- `omega-port/compat/src/main/java/com/openiv/gtavloader/NSNativeSpeed.java`: retains the old class name as an inert stub and no longer loads the unverified JNI library.
- `omega-port/NATIVE-COMPATIBILITY.md`: documents the ABI gate and release checks.

A local Java test passed for the bridge's default fail-closed behavior. These source shims are not yet injected into the APK.

## Existing safety scaffold

- `omega-port/src/main/java/com/omega/gtavmod/TrainerLaunchPolicy.java`: Story default OFF, Sandbox default ON, online sessions denied.
- `omega-port/src/main/java/com/omega/gtavmod/SandboxSaveIsolation.java`: canonical path containment; rejects traversal and overlapping roots.
- `omega-port/src/test/java/com/omega/gtavmod/OmegAIntegrationSelfTest.java`: self-test passed for launch defaults, online denial, path containment, traversal rejection, and root separation.

## Current completion state

APK binaries are available and static port analysis is complete. Safe legacy compatibility shims and a fail-closed native compatibility boundary are committed; the boundary's Java smoke test passed. Trainer integration into Updated is still in progress: no modified APK has been built, signed, installed, or gameplay-tested. The old native ABI remains unverified and native Trainer actions are deliberately disabled. Next work is the controlled overlay class/resource merge, mode-gated service startup, DEX/resource verification, and device testing. User has explicitly instructed reuse of the existing `omega-release` signing key. It is present in the public repository and therefore compromised: reuse can preserve update-signature continuity, but cannot provide trustworthy exclusive signing. Do not claim the signature is secure.

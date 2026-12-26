# OmegA Mod integration scaffold

This branch contains the safety layer, verified APK audit, source inventory, and safe legacy compatibility shims.

## Implemented and verified

- `TrainerLaunchPolicy`: Story defaults OFF, Sandbox defaults ON; online sessions are always denied.
- `SandboxSaveIsolation`: canonical-path containment for Sandbox saves; rejects traversal and overlapping Story/Sandbox roots.
- Java self-test passed for defaults, online denial, Sandbox containment, traversal rejection, and Story/Sandbox root separation.
- Both release APK binaries were staged from GitHub Actions and SHA-256 verified.
- No-op `NSFileAccess` and `NSHistory` compatibility shims are added under `omega-port/compat`; they do not scan directories, change permissions, or clear history.
- `scripts/apply_omega_branding.py` changes only the standalone `NS` badge literal inside the reference `NSBanner.smali` to `OM`; a dry-run confirmed `NS SERVICE` and other wording remain unchanged. The Updated APK has no `NSBanner` class, so this patch cannot be built into Updated until the Trainer overlay itself is integrated.
- `NativeTrainerBridge` now fails closed unless a version-specific verified adapter is installed; the legacy `NSNativeSpeed` JNI class is inert and no longer loads the unverified native library. See [NATIVE-COMPATIBILITY.md](NATIVE-COMPATIBILITY.md).
- Exact reference source inventory is documented in [SOURCE-INVENTORY-AND-MERGE-GATES.md](SOURCE-INVENTORY-AND-MERGE-GATES.md): 258 Smali files (252 executable classes plus six generated R classes), with package and app-dependency breakdown.

## Current integration status

The 1.73.0 Updated APK and 1.61.1 Trainer reference are available for static analysis. The reference contains 258 Trainer Smali files and legacy JNI dependencies absent from Updated. Its old file-access helper changes permissions on save/config files, and its Application class can import bundled saves. Neither behavior will be copied.

The legacy JNI class name is retained as an inert stub; `libshv.so` still requires a version-specific adapter and remains disabled. The Updated `libgtav.so` is different and must not be replaced. See [PORT-AUDIT.md](PORT-AUDIT.md) and [NATIVE-COMPATIBILITY.md](NATIVE-COMPATIBILITY.md).

The Trainer is **not yet integrated** into the Updated APK. No modified APK has been built, signed, installed, or gameplay-tested. Do not treat this scaffold as a release.

## Required integration gates

1. Port the selected overlay classes to `com.omega.gtavmod`, retaining the Updated app ID and JNI-bound compatibility classes.
2. Inject the no-op legacy shims; do not copy broad file scans, chmod operations, save imports, or Story save redirection.
3. Verify `libshv.so` against the Updated engine before enabling native Trainer commands; never overwrite Updated `libgtav.so`.
4. Merge only required resource symbols using collision-safe remapping; never copy reference `R` values as-is.
5. Wire explicit mode gating: Story OFF by default, Sandbox ON by default, online always denied.
6. Build, inspect manifest/DEX/resources/native symbols, sign with the existing `omega-release` key as explicitly requested; note that this key was exposed in the public repository, so signatures made with it cannot be treated as secure or exclusive, and test on-device.

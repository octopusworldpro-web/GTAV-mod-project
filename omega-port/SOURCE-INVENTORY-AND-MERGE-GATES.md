# OmegA Trainer source inventory and merge gate

Generated from the reverse-engineering artifact `gta-v-apk-reverse-engineering.zip` (run `51908650419`) on 2026-12-26. This is a source inventory, not a successful APK integration.

## Exact source inventory

The reference APK contains 258 Smali files under `com/openiv/gtavloader`:

| Package path | Files |
|---|---:|
| `com.openiv.gtavloader` | 184 |
| `com.openiv.gtavloader.rpf` | 60 |
| `com.openiv.gtavloader.ui` | 14 |
| **Total** | **258** |

The 184 root-package files include the six generated resource-ID classes (`R`, `R$color`, `R$drawable`, `R$id`, `R$layout`, `R$string`). The remaining 252 are executable classes. The RPF editor and UI packages are distinct source groups and should not be assumed to be required for the floating Trainer overlay.

## Confirmed Updated-app dependencies

The following legacy Trainer classes reference Updated-app classes outside the Trainer package:

| Trainer class | Updated-app dependency |
|---|---|
| `SkinListStore` | `com.thegwchr.fuzzy.NSFileAccess` |
| `NSSettingsAction` | `com.thegwchr.fuzzy.NSHistory` |
| `ExitClick` | `com.thegwchr.fuzzy.NSHistory` |
| `Bridge$Command` | `com.thegwchr.fuzzy.GTAVNativeActivity` |
| `NativeDispatch` | `com.thegwchr.fuzzy.GTAVNativeActivity` |
| `NSMenuService` | `GTAVNativeActivity`, `NSFileAccess` |

The compatibility shims in `omega-port/compat` cover the absent legacy file/history helpers without copying their old file-system side effects. The JNI-bound `GTAVNativeActivity` class identity must remain unchanged.

## Why automatic class-copy is blocked

1. The Updated manifest does not declare the reference `NSMenuService`; the service must not be enabled until its mode gate is wired.
2. The reference contains native libraries absent from Updated. In particular, `libshv.so` has JNI entry points bound to `GTAVNativeActivity`, but its compatibility with the Updated game engine has not been established.
3. The two APKs contain different `libgtav.so` binaries. The Updated binary must remain byte-for-byte unchanged.
4. The Trainer's generated `R` classes contain resource IDs from the reference APK. Copying them as-is can bind UI code to unrelated resources in Updated; resource symbols need a collision-safe remap/merge.
5. The RPF editor and skin features introduce additional dependencies and should be separated from the minimum overlay feature set before packaging.
6. Story mode must default OFF, Sandbox ON, and online sessions must remain denied. The old service has no verified integration with this policy yet.

## Safe merge requirements

- Preserve the Updated application ID `com.thegwchr.fuzzy.bootstrap`.
- Relocate Trainer Java classes to `com.omega.gtavmod`, but retain the minimal old-package JNI bridge for `com.openiv.gtavloader.NSNativeSpeed` until its native library is rebuilt.
- Preserve `com.thegwchr.fuzzy.GTAVNativeActivity` and all its existing Updated implementation; do not overwrite it with the reference class.
- Inject only no-op `NSFileAccess` and `NSHistory` compatibility implementations.
- Do not copy the reference Application class, automatic save import, file scanning, chmod, Story-save redirection, or online-lock bypass.
- Merge only resource symbols required by the selected overlay classes; regenerate/remap resource IDs rather than copying reference `R` values.
- Verify JNI/native ABI compatibility before enabling any native Trainer command.
- Run DEX verification, manifest checks, resource-reference checks, native-library hash checks, signature verification, and on-device Story/Sandbox/online-denial tests.

## Status

The source inventory and dependency blockers are now recorded. No merged DEX, rebuilt APK, signing, installation, or gameplay test has been completed. A release must remain blocked until all safety and compatibility gates above pass.

# OmegA Trainer port audit (2026-12-26)

## APK inputs verified

Both release assets were staged from tag `v1.0.0-beta.1` through GitHub Actions and downloaded from artifact `omega-release-apks` (run `51937837066`).

- Updated base: `original.apk`, 82,319,067 bytes, SHA-256 `e6d2c790aa8540383761635935d954e6c93c4a32d1ab9197ec380f0ff17114d8`.
- Trainer reference: `mod-referace.apk`, 93,682,451 bytes, SHA-256 `a0730c28fc88ddeeb99e4573ad712010adc1770f07101fc18906a565f823607a`.

## Confirmed port surface

- Reference contains 258 Smali classes under `com.openiv.gtavloader` (split across dex directories).
- Updated base has no `com.openiv.gtavloader.NSMenuService` and no Trainer service declaration.
- Reference manifest declares `NSMenuService` in process `:game`; Updated manifest does not.
- Reference Trainer code references Updated activity class `com.thegwchr.fuzzy.GTAVNativeActivity` and also references `com.thegwchr.fuzzy.NSHistory` and `com.thegwchr.fuzzy.NSFileAccess`, both absent from Updated.
- Reference includes `libshv.so`, `libnsspeednative.so`, and `libopeniv.so`; Updated does not.
- Both APKs contain `libgtav.so`, but their binaries differ. The Updated `libgtav.so` must remain untouched.

## Unsafe legacy behavior explicitly excluded

- `NSFileAccess.apply()` scans user/game directories, including Sandbox and game folders; its file handler changes read/write permissions on save/config filenames. Do not port this implementation.
- The reference `NSApplication` performs one-time automatic save import from bundled `savedata`. Do not copy this class or its startup behavior.
- The old Trainer starts without a Story/Sandbox mode gate. Do not reproduce that startup behavior.
- No online lock, signature check, native integrity check, or game protection is to be bypassed.

## Required compatibility work

1. Port the overlay package to `com.omega.gtavmod` while preserving the Updated app's app ID and `GTAVNativeActivity` JNI identity.
2. Add a narrow, no-op compatibility shim for legacy optional file-access calls; do not scan, chmod, move, rename, or redirect Story saves.
3. Review `NSHistory` separately; port only if its behavior is non-mutating and required by the service.
4. Resolve Trainer JNI methods against `libshv.so` and `libnsspeednative.so`; retain the Updated engine library and verify ABI/symbol compatibility before packaging.
5. Merge only required manifest entries/resources, preserving existing Updated launcher/activity behavior.
6. Wire explicit mode state: Story OFF by default, Sandbox ON by default; online sessions always deny Trainer startup.
7. Build and run DEX/resource/native checks, then install and test Story, Sandbox, and online-denial cases.

## Status

APK binaries are now available and checksum-verified. Static port analysis has identified the missing classes, service declaration, native libraries, and unsafe legacy behavior. The Trainer is **not yet integrated into the Updated APK**; no candidate APK has been built or tested. The next implementation step is a controlled class/resource/native merge with the compatibility shims and launch gate above.

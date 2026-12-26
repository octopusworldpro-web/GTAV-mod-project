# OmegA Trainer port audit (2026-12-26)

## APK inputs verified

Both release assets were staged from tag `v1.0.0-beta.1` through GitHub Actions and downloaded from artifact `omega-release-apks` (run `51937837066`).

- Updated base: `original.apk`, 82,319,067 bytes, SHA-256 `e6d2c790aa8540383761635935d954e6c93c4a32d1ab9197ec380f0ff17114d8`.
- Trainer reference: `mod-referace.apk`, 93,682,451 bytes, SHA-256 `a0730c28fc88ddeeb99e4573ad712010adc1770f07101fc18906a565f823607a`.

## Confirmed port surface

- Reference contains 258 Smali classes under `com.openiv.gtavloader` (split across dex directories).
- Updated base has no `com.openiv.gtavloader.NSMenuService` and no Trainer service declaration.
- Reference manifest declares `NSMenuService` in process `:game`; Updated manifest does not.
- Reference Trainer code calls the Updated app's `com.thegwchr.fuzzy.GTAVNativeActivity` and also references `NSHistory.exit(Context)` plus `NSFileAccess.apply(Context)`, `file(File)`, and `path(Path)`.
- Reference includes `libshv.so`, `libnsspeednative.so`, and `libopeniv.so`; Updated does not.
- `libshv.so` exports JNI methods named for `com.thegwchr.fuzzy.GTAVNativeActivity`, including `shvEngineReady`, `shvOnlineLocked`, `shvQueue`, `shvReply`, and `shvTickCount`.
- `libnsspeednative.so` exports JNI methods named for `com.openiv.gtavloader.NSNativeSpeed` (`sample` and `clear`). This class needs a compatibility shim or the native library must be rebuilt if the Java package is renamed.
- Both APKs contain `libgtav.so`, but their binaries differ. The Updated `libgtav.so` must remain untouched.

## Unsafe legacy behavior explicitly excluded

- `NSFileAccess.apply()` scans user/game directories, including Sandbox and game folders; its file handler changes read/write permissions on save/config filenames. Do not port this implementation.
- The reference `NSApplication` performs one-time automatic save import from bundled `savedata`. Do not copy this class or its startup behavior.
- The old Trainer starts without a Story/Sandbox mode gate. Do not reproduce that startup behavior.
- No online lock, signature check, native integrity check, or game protection is to be bypassed.

## Compatibility shims added on `omega-integration-work`

- `omega-port/compat/src/main/java/com/thegwchr/fuzzy/NSFileAccess.java`: no-op methods for the exact legacy signatures; never scans directories or changes file permissions.
- `omega-port/compat/src/main/java/com/thegwchr/fuzzy/NSHistory.java`: no-op `exit(Context)`; does not clear or rewrite history files.

These are source-level compatibility shims, not yet injected into a rebuilt APK. Keep the old `GTAVNativeActivity` JNI identity. A small `NSNativeSpeed` bridge in its old package will also be needed unless its JNI library is rebuilt.

## Required compatibility work

1. Port the overlay package to `com.omega.gtavmod` while preserving the Updated app's app ID and `GTAVNativeActivity` JNI identity.
2. Inject the no-op legacy shims above; never copy broad file scans, chmod operations, save moves, or Story save redirection.
3. Keep a minimal `com.openiv.gtavloader.NSNativeSpeed` JNI bridge (or rebuild its native library for the new class name).
4. Review `libshv.so` against the Updated engine version. Its standard ELF dependencies alone do not prove game-engine ABI compatibility; do not enable native Trainer commands until this is verified.
5. Merge only required manifest entries/resources, preserving existing Updated launcher/activity behavior.
6. Wire explicit mode state: Story OFF by default, Sandbox ON by default; online sessions always deny Trainer startup.
7. Build and run DEX/resource/native checks, then install and test Story, Sandbox, and online-denial cases.

## Status

APK binaries are available and checksum-verified. Static port analysis has identified the missing classes, service declaration, native libraries, JNI name constraints, and unsafe legacy behavior. Safe no-op compatibility shims have been added to the work branch. The Trainer is **not yet integrated into the Updated APK**; no candidate APK has been built or tested. The next implementation step is a controlled class/resource/native merge with the launch gate above.

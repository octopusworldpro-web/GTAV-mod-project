# Trainer integration dependency audit (APK-only)

Generated from the two supplied APK decompilations on 2026-12-26. No developer source tree was used.

## Input identity

- Updated base APK: `original.apk`, SHA-256 `e6d2c790aa8540383761635935d954e6c93c4a32d1ab9197ec380f0ff17114d8`.
- Reference Trainer APK: `mod-referace.apk`, SHA-256 `a0730c28fc88ddeeb99e4573ad712010adc1770f07101fc18906a565f823607a`.

The archive's directory names are historical: `original/` is the Updated base, and `mod/` is the older Trainer reference.

## Static class-closure result

A descriptor-level traversal was performed from the reference Trainer service and its related overlay roots (`NSMenuService`, its generated lambda/inner classes, `NSWantedLight`, `NSWantedPoll`, `NSSpeedHud`, and `NSSpeedToggle`). The traversal follows references within `com.openiv.gtavloader` and `com.thegwchr.fuzzy`.

| Measurement | Result |
|---|---:|
| Reference classes in the two app namespaces | 435 |
| Updated-base classes in the two app namespaces | 96 |
| Classes in the selected Trainer closure | 338 |
| Closure classes already present in Updated base | 81 |
| Closure classes absent from Updated base | 257 |

Missing closure classes by namespace:
- `com.openiv.gtavloader`: 154
- `com.thegwchr.fuzzy`: 103

This is a conservative dependency closure, not a claim that all 338 classes are required for a minimal floating UI. The service is a large combined feature surface; the next engineering step is to split its UI-only path from game-command handlers and unrelated editor/features, then repeat the closure from the reduced UI roots.

## Integration constraints confirmed by the APK comparison

- The reference manifest declares `com.openiv.gtavloader.NSMenuService` in process `:game`; Updated base does not declare it.
- The Updated `GTAVNativeActivity` must remain the class loaded by the Updated game binary. Replacing it with the reference class is not a safe merge.
- Reference Trainer native entry points cannot be enabled until their ABI against Updated 1.73.0 is independently verified.
- Keep Updated `libgtav.so` unchanged.
- Do not port the reference one-time bundled-save import or any code that rewrites Story save paths/permissions.
- Resource IDs from the reference APK must not be copied unchanged; a collision-safe resource merge or programmatic UI is required.
- Keep online lock and fail-closed native command gating.

## Current result

This audit is reproducible static evidence from the APKs. It is not an APK build and does not mark Trainer integration complete. No class/resource/native merge is performed by this report.

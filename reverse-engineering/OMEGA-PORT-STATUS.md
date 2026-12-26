# OmegA Mod Port Status

Updated base and old reference were unpacked from the successful reverse-engineering artifact on 2026-12-26.

## Verified from decoded APKs

- Updated base: 1.73.0, application ID `com.thegwchr.fuzzy.bootstrap`.
- Old reference: 1.61.1, same application ID.
- Updated manifest has no Trainer service declaration and no Sandbox-specific launch component.
- Old manifest declares `com.openiv.gtavloader.NSMenuService` in process `:game`, plus the Android special-use foreground-service permission/property.
- Old `GTAVNativeActivity` declares the five `shv*` JNI methods, loads `libshv.so`, and exposes `trainerWindowManager()`.
- Updated `GTAVNativeActivity` has none of those Trainer methods or service startup calls.
- Old `NSMenuService.onCreate()` obtains the game window manager through `GTAVNativeActivity.trainerWindowManager()`, then creates the floating overlay.
- Old activity starts the Trainer on focus without a mode gate. That behavior must not be copied as-is.
- Old Trainer code references `com.thegwchr.fuzzy.NSFileAccess` and `NSHistory`; neither class exists in the Updated base. The old file-access implementation must not be copied because it performs broad file scans.
- Updated native engine must remain in place. The two engine binaries differ; the old Trainer bridge can only be considered a candidate pending runtime compatibility checks.

## Integration sequence

1. Port the Trainer Java/Smali package to `com.omega.gtavmod`, preserving references to the Updated app's `GTAVNativeActivity`.
2. Add only the Trainer JNI declarations and window-manager accessor to the Updated activity; load the old `libshv.so` against the Updated `libgtav.so` only after static symbol checks.
3. Add a Sandbox-only service gate. The Trainer must not start on focus in Story Mode by default. Story opt-in must be explicit and independent.
4. Add a minimal compatibility layer for optional history/file-access calls. No broad scans, save moves, or Story save redirection.
5. Merge only required Trainer resources and native dependencies; never overwrite Updated `libgtav.so`.
6. Build, inspect APK contents/signature, and validate launch/service lifecycle before treating the APK as releasable.

## Current completion state

This is an evidence-backed port plan, not a completed APK. No modified APK has been built, signed, installed, or gameplay-tested yet. The decompiled artifact remains the source for the next implementation pass.

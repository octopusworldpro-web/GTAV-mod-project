# OmegA Native Bridge ABI Notes

Static ELF inspection of the old 1.61.1 reference libraries:

## libshv.so

- ELF architecture: arm64-v8a.
- DT_NEEDED: Android system libraries only (`liblog`, `libdl`, `libm`, `libc`).
- Exports `JNI_OnLoad` and native entry points bound to the existing app class `com.thegwchr.fuzzy.GTAVNativeActivity`.
- Relevant exported JNI names include `shvEngineReady`, `shvOnlineLocked`, `shvQueue`, `shvReply`, and `shvTickCount`.
- This means the app's main activity class must retain its current package/name; only Trainer-owned classes should move to `com.omega.gtavmod`.
- Keep the online-session lock check. Do not bypass it.

## libnsspeednative.so

- ELF architecture: arm64-v8a.
- DT_NEEDED: `libdl`, `libc`.
- JNI exports are hard-bound to `com.openiv.gtavloader.NSNativeSpeed.sample` and `.clear`.
- If the Trainer Java package is renamed, either keep a minimal compatibility shim at that exact JNI class name or replace this library with a properly rebuilt equivalent. Do not silently rename the JNI class and expect native speed sampling to work.

## Optional archive libraries

- `libarchive-jni.so` exports JNI symbols for `me.zhanghai.android.libarchive.Archive` and `ArchiveEntry`; the Java package must remain compatible if archive features are retained.
- `libopeniv.so` has no plain exported `Java_*` methods in the inspected symbol table; it is loaded through its own integration path.
- Archive/OpenIV features are not required for the first safe Trainer-only port. Avoid copying their file mutation or background daemon behavior into the initial integration.

## Non-negotiable engine rule

Do not copy or replace `libgtav.so` from the old APK. The Updated 1.73.0 engine remains the only game engine in the output. Static compatibility evidence is not a substitute for runtime validation.

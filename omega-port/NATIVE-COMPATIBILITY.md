# Native compatibility gate

## Current decision

The Trainer reference's `libshv.so` and `libnsspeednative.so` are not proven compatible with the Updated 1.73.0 game engine. Matching JNI symbol names and standard ELF dependencies are not sufficient evidence of ABI compatibility.

**Native Trainer commands remain disabled.** The Updated `libgtav.so` must remain byte-for-byte unchanged.

## Adapter strategy

- `NativeTrainerBridge` is a fail-closed Java boundary. No adapter is installed by default; commands return unavailable until a version-specific adapter is verified.
- `NSNativeSpeed` remains at its legacy JNI-bound class name for bytecode compatibility, but is deliberately inert and does not load the unverified native library.
- A future adapter must identify the exact Updated engine build, validate all JNI signatures and native call contracts, pass static checks, and pass device tests before registration.
- If the old native implementation cannot be rebuilt against a documented/verified interface, leave native-dependent features disabled. Do not patch or replace the Updated game engine binary.

## Release gate

Do not label an APK release as Trainer-functional while the adapter is absent. Verify DEX resolution, manifest/service gating, resource remapping, native library hashes, signature, and device behavior in Story, Sandbox, and online-denial cases.

# GTA V APK Reverse-Engineering Report

## Inputs and version identity

The workflow downloaded and decompiled both release assets from `v1.0.0-beta.1`.

| Release asset | Verified app version | Working label |
|---|---:|---|
| `original.apk` | `1.73.0` | Updated APK (playable base) |
| `mod-referace.apk` | `1.61.1` | Old APK (Trainer reference) |

Both decode as package `com.thegwchr.fuzzy.bootstrap`, min SDK 30, target SDK 36. Do not infer version identity from the filenames; the decoded versionName values establish it.

## Workflow result

- Workflow run: [#4](https://github.com/octopusworldpro-web/GTAV-mod-project/actions/runs/51908650419)
- Result: successful
- JADX and APKTool completed for both APKs.
- Structural inventory: 1,008 files in Updated; 1,626 in Old.
- Comparison: 629 paths only in Old, 11 only in Updated, 85 same-path files with different contents.
- Artifact: [gta-v-apk-reverse-engineering](https://github.com/octopusworldpro-web/GTAV-mod-project/actions/runs/51908650419/artifacts/17897080697), 174,519,455 bytes, 2,642 files, expires 2027-01-25.
- The source-commit step was skipped because this run was a push-triggered run, not a workflow_dispatch run with `commit_generated_sources=true`. The full extraction currently exists in the Actions artifact, not as generated-source commits.

## Trainer subsystem found in Old APK

The Old APK adds these principal native libraries absent from Updated:

- `libshv.so` — 196,124 bytes; native Trainer/script-dispatch bridge.
- `libnsspeednative.so` — 6,456 bytes; native speed sampling.
- `libopeniv.so` — 72,880 bytes; separate OpenIV/archive integration.
- `libarchive-jni.so` — 2,031,592 bytes; archive support.

The main Java Trainer components include `NSMenuService`, `Bridge`, `NativeDispatch`, `NSVehicleGodAction`, `NSSuperGodAction`, `NSMoneyAction`, speed/HUD components, camera/teleport/player/world pages, and supporting UI classes.

The Old APK's `GTAVNativeActivity` declares these JNI entry points supplied by `libshv.so`:

- `shvEngineReady()`
- `shvOnlineLocked()`
- `shvQueue(String)`
- `shvReply()`
- `shvTickCount()`

It loads `libshv.so` after `super.onCreate()`, starts `NSMenuService` on first window focus, marks the game visible/invisible on resume/pause, and stops the service on destroy. Updated APK currently has none of those Trainer integrations.

## Native engine compatibility checks

The two `libgtav.so` files differ:

- Updated 1.73.0: 71,099,024 bytes.
- Old 1.61.1: 70,910,776 bytes.
- Updated is 188,248 bytes larger; the ELF Build IDs differ.

However, the internal RAGE symbols used by `libshv.so` are present in both engines with matching function sizes:

| Symbol | Updated address | Old address | Size |
|---|---:|---:|---:|
| `rage::scrThread::Update(int)` | `0x2e7b8d0` | `0x2e59d7c` | 48 |
| `rage::scrThread::Run(int)` | `0x2e7a044` | `0x2e584f0` | 5,732 |
| `rage::scrThread::UpdateAll(int)` | `0x2e7b900` | `0x2e59dac` | 340 |
| `rage::scrThread::Wait(...)` | `0x2e7bcbc` | `0x2e5a168` | 148 |
| `rage::scrThread::CreateThread(...)` | `0x2e7bd50` | `0x2e5a1fc` | 6,784 |

The relevant global symbols are also present in both builds with matching object sizes. A disassembly comparison of `scrThread::Run(int)` found the same instruction mnemonics throughout and 1,389 of 1,433 instruction words identical; the differences are primarily changed global/PLT references and offsets.

The `libshv.so` strings indicate that it locates `scrThread::Update` and searches for the dispatch `blr x8` instruction, with a `scrThread::Run` fallback, rather than relying only on a single hard-coded function address. This is encouraging evidence for porting, but it is not proof of runtime compatibility. The hook must be tested against the Updated engine without bypassing signature or native-library integrity checks.

The common libraries `libfile_redirect_hook.so`, `libfzvulkan.so`, `libgsl_alloc_hook.so`, `libhook_impl.so`, and `libmain_hook.so` have matching SHA-256 hashes in both APKs.

## Safety and porting constraints

1. Use Updated 1.73.0 as the base. Do not replace its `libgtav.so` with the Old engine.
2. Port the Trainer subsystem selectively; do not transplant the Old `GTAVNativeActivity` or entire launcher over Updated.
3. Keep Story Mode on Updated's existing launch path and feature set. The Old APK's Story Safe profile logic is not a reason to alter Story Mode.
4. Expose Trainer only in Sandbox Mode. The Old Trainer starts its service on first window focus without a Sandbox-only gate, so that behavior must not be copied unchanged.
5. Keep Sandbox saves in a separate `save_sandbox` directory. Do not move, overwrite, or delete the user's existing Story saves or 73 GB game installation.
6. Keep the Old native offline-session lock. The native bridge reports a locked state for multiplayer/transition sessions. Do not remove or bypass that check.
7. Do not patch signature verification, native-library integrity checks, or engine validation.
8. Do not produce or publish a modified APK until the integration has been built and checked for regressions and startup crashes.

## Current conclusion

Static inspection shows a plausible path to adapt the Old Trainer bridge to the Updated 1.73.0 engine: the core script-thread symbols and function sizes remain compatible, and the dispatch function shape is substantially preserved. The next work is a narrow Trainer integration into Updated, with Sandbox-only gating and separate saves, followed by a controlled runtime validation. No APK has been modified by this analysis.

# GTA V APK reverse-engineering findings

## APK identity

The release contains two APKs:

- `original.apk`: build-stamp epoch `1795775049` (2026-11-27 10:24:09 UTC); this is the newer/Updated candidate.
- `mod-referace.apk`: build-stamp epoch `1795184303` (2026-11-20 14:18:23 UTC); this is the older Trainer reference candidate.

The names are treated as filenames, not proof of version role; the build stamps support the mapping above.

## Extraction status

- JADX and APKTool completed successfully for both APKs.
- Structural inventory: 1,008 files in `original.apk`, 1,626 in `mod-referace.apk`.
- Comparison: 629 paths only in the Trainer reference, 85 same-path files changed, 11 paths only in the Updated candidate.
- Reconstructed source/Smali/XML and comparison report are committed on `reverse-engineering`; native binaries and other binary assets remain in the Actions artifact.

## Native Trainer compatibility

The reference APK's `libshv.so` resolves engine symbols by name (its strings include `s_CommandHash`, `scrCommandHash::Insert`, `scrThread` symbols, and `EndUserBenchmarks::OutputBenchmarkResults`). The Updated candidate's `libgtav.so` contains those symbols.

The following reference/Updated engine symbol sizes match, and their decoded AArch64 instruction-mnemonic sequences are identical:

| Symbol | Size in both engines |
|---|---:|
| `scrThread::Update` | 48 bytes |
| `scrThread::UpdateAll` | 340 bytes |
| `scrThread::Run` | 5,732 bytes |
| `scrThread::Wait` | 148 bytes |
| `scrThread::CreateThread(const char*, ...)` | 6,784 bytes |
| `scrThread::CreateThread(scrProgramId, ...)` | 548 bytes |
| `scrCommandHash::Insert` | 428 bytes |
| `scrThread::RegisterBuiltinCommands` | 1,132 bytes |
| `EndUserBenchmarks::OutputBenchmarkResults` | 2,144 bytes |

The `s_CommandHash` object is 2,056 bytes in both engines. The benchmark globals used by the reference library also retain their sizes (8,000-byte frame-time slots and an 8-byte pointer).

This is strong static compatibility evidence for `libshv.so`, not a runtime guarantee. The absolute addresses moved between engine builds, so the symbol-based lookup matters; runtime testing is still required.

## Unsafe optional native library identified

Do **not** copy `libnsspeednative.so` unchanged.

That library hardcodes the old engine's `GtaThread::Update` function and `GtaThread` vtable addresses:

- Reference engine: function `0x180941c`, vtable `0x30d4b20`.
- Updated engine: function `0x1823ebc`, vtable `0x30f67b8`.

Its hook would inspect/patch the wrong locations in the Updated engine. The Trainer speedometer should instead use the reference Trainer's `speed` command through the existing Bridge at a conservative polling interval, or be omitted until independently verified.

## Safe port boundaries

Keep the Updated APK's game engine and existing Story Mode path intact. Add the Trainer only to Sandbox Mode:

1. Add a separate Sandbox launch action; leave the existing Story launch action and its behavior unchanged.
2. Load `libshv.so` only for Sandbox, in the game process, after NativeActivity initialization.
3. Start `NSMenuService` only for Sandbox. The service and activity must share the existing `:game` process.
4. Keep the Trainer's online-session lock; Sandbox remains offline.
5. Keep Story saves in the existing user directory. Use a separate `save_sandbox` directory and seed it only if it contains no existing save slot. Never move, rename, or overwrite Story saves.
6. Keep custom Trainer lists in app user-data storage, not in the selected 73 GB game directory.
7. Do not port the reference APK's OpenIV/RPF file-redirection, root/agent shell attachment, or game-file replacement routines. In particular, do not copy `ShellExecutor`, `libopeniv.so`, or the old speed-hook library.
8. Do not patch APK signature checks or native-library integrity checks, and do not replace the Updated `libgtav.so`.

## Remaining validation

- Build a minimal Sandbox-only integration from the Updated APK.
- Verify APKTool rebuild, DEX verification, native-library packaging, and manifest service declaration.
- Runtime test on the target device before claiming compatibility.
- An installable update must be signed with the same private signing key as the installed Updated APK. The decompiled APK exposes the certificate, not its private key; the signing keystore must be supplied by the owner before an update APK can safely replace the installed app.

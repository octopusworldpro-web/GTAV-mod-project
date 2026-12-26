# OmegA Mod Integration Requirements

Status: implementation requirements; no APK modification or signing has been completed yet.

## Product identity

- Keep the APK output filename exactly as already used by the repository/release workflow. Do not rename the APK asset.
- Trainer display name: **OmegA Mod**. Replace user-visible "NS Trainer" wording with "OmegA Mod".
- Rename the Trainer-owned Java/Smali symbols and internal identifiers from the old `NS` prefix to `OM` where safe and practical. Do not blindly rename unrelated game/engine identifiers or compatibility strings.
- Trainer Java/Smali package namespace: `com.omega.gtavmod`.
- Preserve the Updated APK's existing application ID `com.thegwchr.fuzzy.bootstrap`. The requested `com.omega.gtavmod` namespace is for the Trainer component, not the whole APK. Changing the app ID can break update continuity and access to existing app data.

## Branding assets already in repository

- APK icon source: `important-logos/apk-logo.png`.
- Trainer logo source: `important-logos/trainer-logo.png`.
- Use the APK logo for the Android launcher icon and the Trainer logo for OmegA Mod UI/branding, after checking dimensions/transparency and adapting density variants as needed.

## Game modes and Trainer availability

- Updated APK 1.73.0 remains the base.
- The launcher must provide a clear **OmegA Mod Trainer** enable/disable option for Story Mode. Story Mode Trainer is **off by default** so an ordinary Story launch remains unchanged; the user may explicitly enable it before launching Story Mode.
- Sandbox Mode remains a separate offline mode and has its own Trainer availability setting; the floating OmegA Mod menu is enabled by default there, with an in-game way to show/hide it.
- The in-game floating overlay must initialize only when the selected launch mode and its Trainer setting permit it. Do not start the service merely because the game activity receives focus.
- Keep Story and Sandbox launch flags explicit and independent. A stale Sandbox flag must never enable Trainer in Story Mode, and vice versa.
- Keep Sandbox save/config data isolated from Story Mode. Never move, delete, or overwrite Story saves.
- When the user explicitly enables Trainer in Story Mode, do not silently redirect Story saves to Sandbox or alter the selected game directory. Preserve the game's normal Story save path and avoid any Trainer-side save manipulation. Clearly separate any Trainer settings/config from game save data.
- Preserve dynamic game-directory selection and do not hardcode a path or copy/re-download the user's game installation.
- Do not replace the Updated APK's `libgtav.so`; native integration must be compatibility-tested against it.
- Do not bypass APK signature checks, native-library integrity checks, or online protections. Trainer actions must remain unavailable in online sessions; enforce the existing offline/session safety gate.

## Signing and release

- Produce one signed APK artifact using one stable signing key. Keep the existing APK filename.
- Reuse exactly the same keystore and signing certificate for every future release so Android update signatures remain compatible.
- Never commit the keystore, private key, or passwords to Git. Store them only as protected GitHub Actions secrets or another private secret store.
- Before the signing workflow can run, the owner must supply/configure the keystore and signing secrets. No key has been generated or selected yet.

## Current evidence

- Base APK: Updated 1.73.0, application ID `com.thegwchr.fuzzy.bootstrap`.
- Reference APK: Old 1.61.1.
- Repository already contains the two logo assets above.
- The existing decompilation/analysis is research material, not a completed build. No modified APK has been assembled, runtime-tested, or signed.

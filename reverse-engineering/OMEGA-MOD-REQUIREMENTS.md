# OmegA Mod Integration Requirements

Status: implementation requirements; no APK modification or signing has been completed yet.

## Product identity

- Keep the APK output filename exactly as already used by the repository/release workflow. Do not rename the APK asset.
- Trainer display name: **OmegA Mod**. Replace user-visible "NS Trainer" wording with "OmegA Mod".
- Rename the Trainer-owned Java/Smali symbols and internal identifiers from the old `NS` prefix to `OM` where safe and practical. Do not blindly rename unrelated game/engine identifiers or compatibility strings.
- Trainer Java/Smali package namespace: `com.omega.gtavmod`.
- Preserve the Updated APK's existing application ID `com.thegwchr.fuzzy.bootstrap` unless a separate explicit decision is made to change the whole app identity. The requested `com.omega.gtavmod` namespace is for the OmegA Mod Trainer component, not automatically the APK application ID. Changing the application ID would make Android treat it as a different app and can affect upgrades and app-private data.

## Branding assets already in repository

- APK icon source: `important-logos/apk-logo.png`.
- Trainer logo source: `important-logos/trainer-logo.png`.
- Use the APK logo for the Android launcher icon and the Trainer logo for OmegA Mod UI/branding, after checking dimensions/transparency and adapting density variants as needed.

## Mode separation and compatibility requirements

- Updated APK 1.73.0 remains the base.
- Existing Story Mode behavior and features must remain unchanged; the Trainer must not initialize or appear in Story Mode.
- OmegA Mod Trainer is available only in the separate offline Sandbox Mode.
- Sandbox save/config data must be isolated from Story Mode. Never move, delete, or overwrite Story saves.
- Preserve dynamic game-directory selection and do not hardcode a path or copy/re-download the user's game installation.
- Do not replace the Updated APK's `libgtav.so`; native integration must be compatibility-tested against it.
- Do not bypass APK signature checks, native-library integrity checks, or online protections.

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

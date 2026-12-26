# OmegA Mod APK signing

The signing workflow is `.github/workflows/sign-omega-apk.yml` on the `reverse-engineering` branch.

## One-time GitHub setup

The repository is public, so the keystore password must **not** be committed to the repository.

1. Download the private `omega-signing-bundle.zip` supplied separately and extract it. It contains:
   - `omega-mod-release.jks`
   - `KEYSTORE_PASSWORD.txt`
2. In the repository, open **Settings → Secrets and variables → Actions → New repository secret**.
3. Add these two repository secrets:
   - `OMEGA_KEYSTORE_BASE64`: the one-line Base64 output of `omega-mod-release.jks` (Linux/macOS: `base64 -w0 omega-mod-release.jks`; on macOS use `base64 < omega-mod-release.jks | tr -d '\\n'`).
   - `OMEGA_KEYSTORE_PASSWORD`: the exact contents of `KEYSTORE_PASSWORD.txt`.
4. Do not publish either secret or the password file.

## Sign an APK

1. Upload the unsigned APK as a release asset (default filename: `unsigned.apk`).
2. Open **Actions → Sign OmegA Mod APK → Run workflow**.
3. Enter the release tag and exact unsigned APK asset filename.
4. Download the `omega-mod-signed-apk` artifact. The workflow verifies the APK signature and writes a SHA-256 checksum.

## Certificate

- Alias: `omega-mod`
- Format: JKS
- Key: RSA 3072, SHA256withRSA
- Validity: 10,000 days
- SHA-256 certificate fingerprint: `72:18:6F:8C:64:37:10:63:19:D4:29:9F:E2:14:24:09:72:D5:97:FE:A4:70:97:C0:48:63:4D:3A:35:72:B3:5C`

Keep this keystore and password permanently. Every future update must use this same key or Android will reject it as an update to the installed app.

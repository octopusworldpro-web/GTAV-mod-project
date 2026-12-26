# OmegA Mod integration scaffold

This branch contains the first isolated, build-independent safety layer for the Trainer port.

## Implemented here

- TrainerLaunchPolicy: Story defaults OFF, Sandbox defaults ON; online sessions are always denied.
- SandboxSaveIsolation: resolves a save filename under a dedicated Sandbox directory, rejects traversal, canonicalizes paths, and rejects overlapping Story/Sandbox roots.
- These helpers do not modify Story saves or bypass native/online checks.

## Not integrated or release-ready yet

The current reverse-engineering artifact contains decoded APK trees, not the original APK binary. It also does not include the Android build tools/framework package needed to rebuild this APK in the current environment. The helper classes must be wired into the actual Updated launcher/activity/service and exercised on-device before release.

The old Trainer depends on JNI symbols and classes from the previous APK. Keep com.thegwchr.fuzzy.GTAVNativeActivity JNI compatibility intact; do not blindly rename JNI-bound classes. Preserve the Updated libgtav.so.

## Required integration gates

1. Obtain the exact Updated 1.73.0 APK binary and matching Android build environment.
2. Port Trainer classes/resources to com.omega.gtavmod, retaining compatibility shims where native JNI names require them.
3. Wire mode selection and preferences into the Updated launcher; do not transplant the old launcher wholesale.
4. Start the overlay only when TrainerLaunchPolicy.mayStart(...) permits it.
5. Resolve Sandbox saves through SandboxSaveIsolation; never redirect Story paths.
6. Build, inspect manifest/DEX/native libraries, sign with a newly protected key, install, and test Story/Sandbox/online behavior.

No APK produced by this scaffold should be treated as a release.

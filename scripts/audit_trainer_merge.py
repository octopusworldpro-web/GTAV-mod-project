#!/usr/bin/env python3
"""Static gate for porting the reference Trainer into an Updated APK decode."""
from __future__ import annotations
import argparse, json, re
from pathlib import Path

TRAINER_PREFIX = "com/openiv/gtavloader/"
ACTIVITY_DESC = "com/thegwchr/fuzzy/GTAVNativeActivity"
REQUIRED_ACTIVITY_METHODS = [
    "getStorySafeState()I",
    "trainerWindowManager()Landroid/view/WindowManager;",
    "shvEngineReady()Z",
    "shvOnlineLocked()Z",
    "shvQueue(Ljava/lang/String;)V",
    "shvReply()Ljava/lang/String;",
    "shvTickCount()I",
]

def class_files(root: Path) -> dict[str, Path]:
    out = {}
    for dex in root.glob("smali*"):
        if dex.is_dir():
            for p in dex.rglob("*.smali"):
                rel = p.relative_to(dex).as_posix()
                out[rel[:-6]] = p
    return out

def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--updated", required=True, type=Path)
    ap.add_argument("--reference", required=True, type=Path)
    args = ap.parse_args()
    updated = args.updated.resolve()
    reference = args.reference.resolve()
    old = class_files(reference)
    new = class_files(updated)
    trainer = {k: v for k, v in old.items() if k.startswith(TRAINER_PREFIX)}
    missing_trainer = sorted(set(trainer) - set(new))
    service = old.get(TRAINER_PREFIX + "NSMenuService")
    missing_direct = []
    if service:
        refs = sorted(set(re.findall(r"L([\\w$/]+);", service.read_text(errors="replace"))))
        missing_direct = [key for key in refs if key.startswith(TRAINER_PREFIX) and key not in new]
    activity = new.get(ACTIVITY_DESC)
    activity_text = activity.read_text(errors="replace") if activity else ""
    missing_methods = [m for m in REQUIRED_ACTIVITY_METHODS if m not in activity_text]
    updated_manifest = (updated / "AndroidManifest.xml").read_text(errors="replace")
    reference_manifest = (reference / "AndroidManifest.xml").read_text(errors="replace")
    old_banner = any(k.endswith("/NSBanner") for k in old)
    new_banner = any(k.endswith("/NSBanner") for k in new)
    report = {
        "reference_trainer_class_count": len(trainer),
        "trainer_classes_present_in_updated": len(set(trainer) & set(new)),
        "trainer_classes_missing_from_updated": len(missing_trainer),
        "service_direct_trainer_dependencies_missing": len(missing_direct),
        "missing_direct_dependencies": missing_direct,
        "missing_activity_bridge_methods": missing_methods,
        "reference_manifest_declares_menu_service": "com.openiv.gtavloader.NSMenuService" in reference_manifest,
        "updated_manifest_declares_menu_service": "com.openiv.gtavloader.NSMenuService" in updated_manifest,
        "reference_has_ns_banner": old_banner,
        "updated_has_ns_banner": new_banner,
        "integration_gate_passed": not missing_trainer and not missing_direct and not missing_methods and "com.openiv.gtavloader.NSMenuService" in updated_manifest,
    }
    print(json.dumps(report, indent=2))
    if not report["integration_gate_passed"]:
        raise SystemExit(2)

if __name__ == "__main__":
    main()

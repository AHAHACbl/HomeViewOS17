#!/usr/bin/env python3
"""
Dump Objective-C / Swift class surfaces from every standalone Mach-O binary in the
HomeView firmware image (apps + app extensions) with dyld_info -objc.

Frameworks on HomeView live inside the 4 GB arm64e dyld shared cache, so their code
is not individually on disk; app extensions and apps are standalone Mach-O and are
scanned here. Output: RE/data/objc_classes.json

Usage:
  python3 extract_objc_classes.py --firmware /path/to/mounted/HomeView_OS --out ../data/objc_classes.json
"""
import argparse
import json
import os
import plistlib
import re
import subprocess


def scan(path, label, out):
    try:
        text = subprocess.check_output(["dyld_info", "-objc", path], stderr=subprocess.DEVNULL, timeout=30).decode("utf-8", "ignore")
    except Exception:
        return
    classes, methods, current = [], {}, None
    for line in text.splitlines():
        m = re.match(r"^\s+@interface\s+(\S+)\s*:\s*(\S+)", line)
        if m:
            current = m.group(1)
            classes.append({"name": current, "super": m.group(2)})
            methods[current] = []
            continue
        m = re.match(r"^\s+[-+]\s*\[([^\]]+)\]", line.strip())
        if m and current is not None:
            methods[current].append(line.strip())
    classes = [c for c in classes if c["name"] != "NSObject"]
    if classes:
        keep = {c["name"] for c in classes}
        out[label] = {
            "classes": classes,
            "objcMethods": {k: v for k, v in methods.items() if k in keep and v},
        }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--firmware", required=True)
    ap.add_argument("--out", default=os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "data", "objc_classes.json"))
    args = ap.parse_args()
    root = os.path.abspath(args.firmware)
    out = {}

    apps_dir = os.path.join(root, "Applications")
    for app in sorted(os.listdir(apps_dir)) if os.path.isdir(apps_dir) else []:
        if not app.endswith(".app"):
            continue
        try:
            info = plistlib.load(open(os.path.join(apps_dir, app, "Info.plist"), "rb"))
        except Exception:
            continue
        exe = info.get("CFBundleExecutable")
        p = os.path.join(apps_dir, app, exe) if exe else None
        if p and os.path.isfile(p) and os.path.getsize(p) > 50000:
            scan(p, "Applications/" + app, out)

    for base in (os.path.join(root, "Applications"), os.path.join(root, "System/Library/PrivateFrameworks"),
                 os.path.join(root, "System/Library/Frameworks")):
        for dp, dns, _ in os.walk(base):
            for dn in list(dns):
                if not dn.endswith(".appex"):
                    continue
                p = os.path.join(dp, dn)
                try:
                    info = plistlib.load(open(os.path.join(p, "Info.plist"), "rb"))
                except Exception:
                    dns.remove(dn)
                    continue
                exe = info.get("CFBundleExecutable")
                ep = os.path.join(p, exe) if exe else None
                if ep and os.path.exists(ep) and os.path.getsize(ep) > 10000:
                    scan(ep, os.path.relpath(p, root), out)
                dns.remove(dn)

    out = dict(sorted(out.items()))
    os.makedirs(os.path.dirname(args.out), exist_ok=True)
    json.dump(out, open(args.out, "w"), indent=1, sort_keys=True)
    classes = sum(len(v["classes"]) for v in out.values())
    print("scanned %d binaries, %d classes -> %s" % (len(out), classes, args.out))


if __name__ == "__main__":
    main()

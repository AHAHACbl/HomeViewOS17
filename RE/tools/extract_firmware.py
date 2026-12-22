#!/usr/bin/env python3
"""
HomeView OS 27.3 (24V669) firmware extraction / disassembly companion.

Walks a mounted HomeView restore image and produces the clean-room evidence files
used by the HomeViewOS17 reimplementation:

  RE/data/inventory.json     apps, app extensions, launch daemons, framework counts
  RE/data/materials.json     every CoreMaterial / MaterialKit recipe + visual style set
  RE/data/widgets.json       every Chrono / WidgetKit extension with bundle metadata
  RE/data/faces.json         every poster / ambient face extension and its looks
  RE/data/animations.json    .caar / .ca CAML animations decoded from NSKeyedArchiver + CAML
  RE/data/metallibs.json     Metal shader libraries, entry-point candidates and uniform fields
  RE/data/localization.json  English UI strings from the relevant HomeView bundles

Usage:
  python3 extract_firmware.py --firmware /path/to/mounted/HomeView_OS --out ../data
"""
import argparse
import json
import os
import plistlib
import re
import subprocess
import sys
import xml.etree.ElementTree as ET
from collections import Counter

MATERIAL_EXT = (".materialrecipe", ".visualstyleset", ".descendantrecipe", ".descendantstyleset")
WIDGET_BUNDLE_HINTS = ("Widget", "Extension", "Face")
KEY_ANIMATION_SUFFIXES = (
    "CupBoard.app/Brightness.caar", "CupBoard.app/Volume.caar", "CupBoard.app/Mute.caar",
    "PebbleNowPlaying.framework/PlayPauseStop.caar", "PebbleNowPlaying.framework/Skip.caar",
    "PebbleNowPlaying.framework/FFWD RWND.caar", "MediaCoreUI.framework/PlayPauseStop.caar",
    "MediaCoreUI.framework/BouncyBars.caar", "Compact Time Toggle.ca/main.caml",
    "Icon Size Toggle.ca/main.caml", "Dim Icon Asset.ca/main.caml",
    "suggestion-icon.ca/main.caml", "ranking-icon.ca/main.caml",
    "CreateAFaceShuffle.ca/main.caml", "DisplayOverlay.ca/main.caml",
    "Press and hold.ca/main.caml", "Double Tap.ca/main.caml",
)
METALLIBS = (
    "System/Library/Frameworks/QuartzCore.framework/default.metallib",
    "System/Library/PrivateFrameworks/DesignLibrary.framework/default.metallib",
    "System/Library/PrivateFrameworks/DesignLibrary.framework/SiriWaveArchive.metallib",
    "System/Library/PrivateFrameworks/MaterialTimeKit.framework/default.metallib",
    "System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/DimensionalAnalogPosterExtension.appex/default.metallib",
    "System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/ResponsiveArtPosterExtension.appex/ResponsiveArt.binary.metallib",
    "System/Library/PrivateFrameworks/HomeAccessoryControlUI.framework/default.metallib",
    "System/Library/PrivateFrameworks/WeatherUI.framework/ForegroundEffectShaders.metallib",
    "System/Library/PrivateFrameworks/WeatherUI.framework/default.metallib",
)
LOCALIZATION_BUNDLES = (
    "Applications/Alarms.app", "Applications/Timers.app", "Applications/World Clock.app",
    "Applications/Weather.app", "Applications/CalendarPebble.app", "Applications/Home.app",
    "Applications/SoundScapesApp.app", "Applications/NowCooking.app", "Applications/Intercom.app",
    "Applications/FaceTime.app", "Applications/CupBoard.app", "Applications/Cerberus.app",
    "Applications/Rushmore.app", "Applications/PebbleSettingsApp.app", "Applications/Siri AI.app",
    "System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/DimensionalAnalogPosterExtension.appex",
    "System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/ResponsiveArtPosterExtension.appex",
    "System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/SimpleClockPosterExtension.appex",
    "System/Library/PrivateFrameworks/ClockFacePosters.framework/PlugIns/SimpleDigitalPosterExtension.appex",
    "System/Library/PrivateFrameworks/WatchFacesWallpaperSupport.framework/PlugIns/SnoopyPoster.appex",
    "Applications/CalendarPebble.app/Extensions/CalendarPosterExtension.appex",
    "Applications/Home.app/Extensions/HomeFace.appex",
    "Applications/Home.app/Extensions/CameraFace.appex",
    "Applications/Weather.app/PlugIns/WeatherFace.appex",
)


def load_plist(path):
    try:
        with open(path, "rb") as fh:
            return plistlib.load(fh)
    except Exception:
        return None


def jsonable(obj, depth=0):
    if depth > 30:
        return None
    if isinstance(obj, bytes):
        return "<bytes:%d>" % len(obj)
    if isinstance(obj, dict):
        return {str(k): jsonable(v, depth + 1) for k, v in obj.items()}
    if isinstance(obj, (list, tuple)):
        return [jsonable(v, depth + 1) for v in obj]
    if isinstance(obj, (str, int, float, bool)) or obj is None:
        return obj
    return str(obj)


# ---------------------------------------------------------------------------
# NSKeyedArchiver / CAML decoding for CoreAnimation archives
# ---------------------------------------------------------------------------

class Archive:
    """Targeted decoder: we only materialize scalar animation fields, never layer trees."""

    def __init__(self, objects):
        self.objects = objects

    def raw(self, value):
        if isinstance(value, plistlib.UID):
            return self.objects[value.data]
        return value

    def scalar(self, value, depth=0):
        if depth > 6:
            return None
        obj = self.raw(value)
        if obj is None or obj == "$null":
            return None
        if isinstance(obj, (str, int, float, bool)):
            return obj
        if isinstance(obj, bytes):
            return "<bytes:%d>" % len(obj)
        if isinstance(obj, list):
            return [self.scalar(x, depth + 1) for x in obj[:32]]
        if isinstance(obj, dict):
            if "NS.string" in obj:
                return self.scalar(obj["NS.string"], depth + 1)
            if "NS.time" in obj:
                return self.scalar(obj["NS.time"], depth + 1)
            if "NS.keys" in obj and "NS.objects" in obj:
                out = {}
                for k, v in zip(obj["NS.keys"], obj["NS.objects"]):
                    kk = self.scalar(k, depth + 1)
                    vv = self.scalar(v, depth + 1)
                    if kk is not None:
                        out[str(kk)] = vv
                return out
            if "NS.objects" in obj:
                return [self.scalar(x, depth + 1) for x in obj["NS.objects"][:32]]
            return {k: self.scalar(v, depth + 1) for k, v in obj.items() if k != "$class"}
        return None

    def animation_entries(self):
        entries = []
        fields = ("keyPath", "duration", "mass", "stiffness", "damping", "velocity",
                  "fillMode", "removedOnCompletion", "beginTime", "speed", "repeatCount",
                  "autoreverses", "timingFunction", "fromValue", "toValue", "values",
                  "keyTimes", "timingFunctions", "type", "path", "name", "initialVelocity")
        for obj in self.objects:
            if not isinstance(obj, dict):
                continue
            if "NS.keys" in obj and "NS.objects" in obj:
                mapping = {}
                for k, v in zip(obj["NS.keys"], obj["NS.objects"]):
                    kk = self.scalar(k)
                    if isinstance(kk, str):
                        mapping[kk] = v
            else:
                mapping = {k: v for k, v in obj.items() if k != "$class"}
            keys = set(mapping.keys())
            if "keyPath" in keys and keys & {"duration", "stiffness", "timingFunction", "values", "fromValue", "toValue"}:
                entry = {}
                for k in fields:
                    if k in mapping:
                        val = self.scalar(mapping[k], 1)
                        if isinstance(val, (dict, list)):
                            val = json.dumps(val, sort_keys=True)[:240]
                        entry[k] = val
                entries.append(entry)
        return entries


def parse_caar(path):
    data = load_plist(path)
    if not isinstance(data, dict):
        return []
    return Archive(data.get("$objects", [])).animation_entries()


def parse_caml(path):
    try:
        root = ET.parse(path).getroot()
    except Exception:
        return []
    entries = []
    for el in root.iter():
        if el.tag.split("}")[-1] == "animation":
            entry = dict(el.attrib)
            entry["_tag"] = "animation"
            entries.append(entry)
    return entries


def spring_key(e):
    return (round(float(e.get("mass", 1)), 3), round(float(e.get("stiffness", 0)), 2), round(float(e.get("damping", 0)), 3))


def animation_summary(entries):
    springs = Counter()
    durations = Counter()
    keypaths = Counter()
    kinds = Counter()
    for e in entries:
        if e.get("stiffness") is not None:
            try:
                springs[spring_key(e)] += 1
            except Exception:
                pass
            kinds[e.get("type") or e.get("_tag") or "CASpringAnimation"] += 1
        elif e.get("timingFunction"):
            kinds["CABasicAnimation/timingFunction"] += 1
        else:
            kinds[e.get("type") or e.get("_tag") or "CAKeyframeAnimation"] += 1
        if e.get("duration") is not None:
            try:
                durations[round(float(e["duration"]), 4)] += 1
            except Exception:
                pass
        if e.get("keyPath"):
            keypaths[e["keyPath"]] += 1
    return {
        "count": len(entries),
        "springs": [{"mass": m, "stiffness": k, "damping": d, "count": c} for (m, k, d), c in springs.most_common()],
        "durations": [{"duration": d, "count": c} for d, c in durations.most_common(10)],
        "keyPaths": [{"keyPath": k, "count": c} for k, c in keypaths.most_common(12)],
        "kinds": dict(kinds),
    }


def collect_animations(root):
    animation_files = []
    for sub in ("Applications", "System/Library/PrivateFrameworks", "System/Library/Frameworks",
                "System/Library/ExtensionKit"):
        base = os.path.join(root, sub)
        if not os.path.isdir(base):
            continue
        for dirpath, dirnames, filenames in os.walk(base):
            for fn in filenames:
                if fn.endswith(".caar"):
                    animation_files.append(os.path.join(dirpath, fn))
                elif fn == "main.caml" and dirpath.endswith(".ca"):
                    animation_files.append(os.path.join(dirpath, fn))
    animation_files.sort()
    key_details = {}
    global_springs = Counter()
    global_durations = Counter()
    all_summaries = []
    for path in animation_files:
        rel = os.path.relpath(path, root)
        entries = parse_caar(path) if path.endswith(".caar") else parse_caml(path)
        summary = animation_summary(entries)
        for s in summary["springs"]:
            global_springs[(s["mass"], s["stiffness"], s["damping"])] += s["count"]
        for d in summary["durations"]:
            global_durations[d["duration"]] += d["count"]
        all_summaries.append({"file": rel, **summary})
        if any(rel.endswith(suf) for suf in KEY_ANIMATION_SUFFIXES):
            key_details[rel] = {"summary": summary, "entries": entries}
    return {
        "animation_file_count": len(animation_files),
        "entry_count": sum(s["count"] for s in all_summaries),
        "top_springs": [{"mass": m, "stiffness": k, "damping": d, "count": c}
                        for (m, k, d), c in global_springs.most_common(40)],
        "top_durations": [{"duration": d, "count": c} for d, c in global_durations.most_common(25)],
        "key_animations": key_details,
        "files": all_summaries,
    }


# ---------------------------------------------------------------------------
# Bundle inventory
# ---------------------------------------------------------------------------

def collect_inventory(root, metadata=None):
    apps = []
    apps_dir = os.path.join(root, "Applications")
    for name in sorted(os.listdir(apps_dir)) if os.path.isdir(apps_dir) else []:
        if not name.endswith(".app"):
            continue
        path = os.path.join(apps_dir, name)
        info = load_plist(os.path.join(path, "Info.plist")) or {}
        exe = info.get("CFBundleExecutable", "")
        exe_path = os.path.join(path, exe) if exe else ""
        apps.append({
            "bundle": name,
            "bundleIdentifier": info.get("CFBundleIdentifier", ""),
            "displayName": info.get("CFBundleDisplayName") or info.get("CFBundleName") or name[:-4],
            "executable": exe,
            "executableBytes": os.path.getsize(exe_path) if exe and os.path.exists(exe_path) else 0,
            "minimumOS": info.get("MinimumOSVersion", ""),
            "usesPebbleUI": bool(info.get("BBUsePebbleUI", 0)),
            "urlSchemes": [s for t in info.get("CFBundleURLTypes", []) for s in t.get("CFBundleURLSchemes", [])],
        })
    extensions = []
    for sub in ("Applications", "System/Library/PrivateFrameworks", "System/Library/Frameworks"):
        base = os.path.join(root, sub)
        for dirpath, dirnames, filenames in os.walk(base):
            for dn in list(dirnames):
                if dn.endswith(".appex"):
                    p = os.path.join(dirpath, dn)
                    info = load_plist(os.path.join(p, "Info.plist")) or {}
                    ext = info.get("NSExtension", {}) if isinstance(info.get("NSExtension"), dict) else {}
                    exattr = info.get("EXAppExtensionAttributes", {}) if isinstance(info.get("EXAppExtensionAttributes"), dict) else {}
                    extensions.append({
                        "bundle": os.path.relpath(p, root),
                        "bundleIdentifier": info.get("CFBundleIdentifier", ""),
                        "displayName": info.get("CFBundleDisplayName") or info.get("CFBundleName") or dn[:-6],
                        "extensionPoint": ext.get("NSExtensionPointIdentifier") or exattr.get("EXExtensionPointIdentifier") or "",
                        "principalClass": ext.get("NSExtensionPrincipalClass", ""),
                    })
                    dirnames.remove(dn)
    daemons = []
    for d in ("System/Library/LaunchDaemons", "System/Library/LaunchAgents"):
        base = os.path.join(root, d)
        if os.path.isdir(base):
            for fn in sorted(os.listdir(base)):
                if fn.endswith(".plist"):
                    daemons.append(d + "/" + fn)
    return {
        "systemVersion": load_plist(os.path.join(metadata or root, "SystemVersion.plist")) or {},
        "restore": load_plist(os.path.join(metadata or root, "Restore.plist")) or {},
        "appCount": len(apps),
        "extensionCount": len(extensions),
        "apps": apps,
        "extensions": extensions,
        "launchDaemons": daemons,
    }


def collect_materials(root):
    materials = {}
    counts = Counter()
    for sub in ("Applications", "System/Library/PrivateFrameworks", "System/Library/Frameworks",
                "System/Library/AccessibilityBundles", "System/Library/ExtensionKit"):
        base = os.path.join(root, sub)
        if not os.path.isdir(base):
            continue
        for dirpath, dirnames, filenames in os.walk(base):
            for fn in filenames:
                if not fn.endswith(MATERIAL_EXT):
                    continue
                path = os.path.join(dirpath, fn)
                data = load_plist(path)
                if data is None:
                    continue
                rel = os.path.relpath(path, root)
                materials[rel] = jsonable(data)
                counts[fn] += 1
    return materials, counts


def collect_widgets_and_faces(root, extensions):
    widgets, faces = [], []
    for ext in extensions:
        point = ext.get("extensionPoint", "")
        base = os.path.join(root, ext["bundle"])
        info = load_plist(os.path.join(base, "Info.plist")) or {}
        entry = {
            "bundle": ext["bundle"],
            "bundleIdentifier": ext["bundleIdentifier"],
            "displayName": ext["displayName"],
            "extensionPoint": point,
            "entitlements": load_plist(os.path.join(base, "Info.plist")) or {},
        }
        # collect English strings for look names / labels
        strings = {}
        en = os.path.join(base, "en.lproj", "Localizable.strings")
        if os.path.exists(en):
            # Localizable.strings can be binary or old-style plist. plutil handles both.
            try:
                out = subprocess.check_output(["plutil", "-convert", "json", "-o", "-", en], stderr=subprocess.DEVNULL)
                strings = json.loads(out)
            except Exception:
                strings = {}
        entry["englishStringCount"] = len(strings)
        entry["looks"] = sorted({v for k, v in strings.items() if k.startswith(("LOOK_", "EDIT_OPTION_LOOK_", "EDIT_OPTION_")) and v})
        entry.pop("entitlements", None)
        descriptors = info.get("PRStaticDescriptors", {}) if isinstance(info.get("PRStaticDescriptors"), dict) else {}
        decoded_descriptors = {}
        for key, desc in descriptors.items():
            if not isinstance(desc, dict):
                continue
            user_info = desc.get("PRStaticDescriptorUserInfo", {}) if isinstance(desc.get("PRStaticDescriptorUserInfo"), dict) else {}
            poster_data = user_info.get("posterData")
            decoded = None
            if isinstance(poster_data, (bytes, bytearray)):
                try:
                    decoded = json.loads(bytes(poster_data).decode("utf-8"))
                except Exception:
                    decoded = None
            decoded_descriptors[key] = {
                "displayNameKey": desc.get("PRStaticDescriptorDisplayNameLocalizationKey"),
                "role": desc.get("PRStaticDescriptorRole"),
                "posterData": decoded,
            }
        if decoded_descriptors:
            entry["staticDescriptors"] = decoded_descriptors
        if point == "com.apple.widgetkit-extension":
            widgets.append(entry)
        elif "poster" in point or point.endswith(".provider"):
            entry["posterRoles"] = sorted({str(r) for cfg in (info.get("PRPosterRole") and [] or []) for r in ([cfg] if isinstance(cfg, str) else [])})
            faces.append(entry)
    return widgets, faces


def collect_localization(root):
    result = {}
    for rel in LOCALIZATION_BUNDLES:
        base = os.path.join(root, rel)
        strings = {}
        for lp in ("en.lproj/Localizable.strings", "en.lproj/InfoPlist.strings"):
            path = os.path.join(base, lp)
            if not os.path.exists(path):
                continue
            try:
                out = subprocess.check_output(["plutil", "-convert", "json", "-o", "-", path], stderr=subprocess.DEVNULL)
                data = json.loads(out)
                if isinstance(data, dict) and len(data) > len(strings):
                    strings = data
            except Exception:
                pass
        if strings:
            result[rel] = {"keyCount": len(strings), "strings": strings}
    return result


def collect_metallibs(root):
    result = {}
    for rel in METALLIBS:
        path = os.path.join(root, rel)
        if not os.path.exists(path):
            continue
        raw = subprocess.check_output(["strings", "-a", "-n", "4", path])
        tokens = []
        seen = set()
        for line in raw.decode("utf-8", "ignore").splitlines():
            line = line.strip()
            if re.match(r"^[A-Za-z_][A-Za-z0-9_]{3,63}$", line) and line not in seen:
                seen.add(line)
                tokens.append(line)
        uniform_like = [t for t in tokens if re.search(r"(Uniforms|Arguments|Parameters|Info|Data|ShaderArguments)$", t)]
        entry_like = [t for t in tokens if (
            t.endswith(("_lpf", "_lph")) or t.startswith(("glass_", "fluidSim", "siriEffect", "droplets_", "frost_",
            "weather_material", "aegir_", "downsample_blur", "narrow_blur", "brim_", "fc_", "compute_simd_blur"))
            or t in ("glassMaterialEmboss", "glassMaterialSheen", "glassMaterialSheenGradient", "fragmentShader",
                     "vertexShader", "meshFragment", "meshVertex", "vertex_main", "vertexID", "siriEffect", "wave",
                     "fluidDots", "fluidSimAdvect", "fluidSimSplat")
        )]
        result[rel] = {
            "bytes": os.path.getsize(path),
            "tokenCount": len(tokens),
            "entryPointCandidates": sorted(set(entry_like)),
            "uniformStructs": sorted(set(uniform_like)),
            "tokens": tokens,
        }
    return result


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--firmware", required=True, help="Mounted HomeView restore image root")
    parser.add_argument("--out", default=os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "data"))
    parser.add_argument("--metadata", default=None, help="Directory holding Restore.plist / SystemVersion.plist")
    args = parser.parse_args()
    root = os.path.abspath(args.firmware)
    out = os.path.abspath(args.out)
    os.makedirs(out, exist_ok=True)

    print("[1/6] inventory ...", flush=True)
    inventory = collect_inventory(root, args.metadata)
    inventory["appExtensions"] = None
    print("[2/6] materials ...", flush=True)
    materials, mat_counts = collect_materials(root)
    print("[3/6] widgets & faces ...", flush=True)
    widgets, faces = collect_widgets_and_faces(root, inventory["extensions"])
    print("[4/6] localization ...", flush=True)
    localization = collect_localization(root)
    print("[5/6] animations ...", flush=True)
    animations = collect_animations(root)
    print("[6/6] metallibs ...", flush=True)
    metallibs = collect_metallibs(root)

    def dump(name, obj):
        path = os.path.join(out, name)
        with open(path, "w") as fh:
            json.dump(jsonable(obj), fh, indent=1, sort_keys=True)
        print("  wrote %s (%d bytes)" % (name, os.path.getsize(path)))

    dump("inventory.json", inventory)
    dump("materials.json", materials)
    dump("material_index.json", {
        "count": len(materials),
        "filenameCounts": dict(mat_counts),
    })
    dump("widgets.json", widgets)
    dump("faces.json", faces)
    dump("localization.json", localization)
    dump("animations.json", animations)
    dump("metallibs.json", metallibs)
    dump("manifest.json", {
        "firmware": inventory["systemVersion"],
        "restore": inventory["restore"],
        "apps": inventory["appCount"],
        "extensions": inventory["extensionCount"],
        "materialFiles": len(materials),
        "widgetExtensions": len(widgets),
        "posterFaces": len(faces),
        "animationFiles": animations["animation_file_count"],
        "animationEntries": animations["entry_count"],
        "metallibs": len(metallibs),
    })


if __name__ == "__main__":
    main()

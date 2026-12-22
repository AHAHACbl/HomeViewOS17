import os, plistlib, json, subprocess, sys, glob, re, struct

HV = "/private/var/folders/k8/m588kyfj1k1ggvqxtfdp9_1w0000gp/T/opencode/hv-os"
OUT = "/Users/arseny/Projects/stuff/HomeViewOS17/RE/analysis"

def load_plist(path):
    with open(path, 'rb') as f:
        data = f.read()
    try:
        return plistlib.loads(data)
    except Exception:
        # try plutil convert to xml/json
        try:
            out = subprocess.check_output(['plutil', '-convert', 'xml1', '-o', '-', path], stderr=subprocess.DEVNULL)
            return plistlib.loads(out)
        except Exception:
            return None

def to_jsonable(o):
    if isinstance(o, dict):
        return {str(k): to_jsonable(v) for k,v in o.items()}
    if isinstance(o, (list, tuple)):
        return [to_jsonable(v) for v in o]
    if isinstance(o, bytes):
        try:
            return o.decode('utf-8')
        except Exception:
            return o.hex()
    if hasattr(o, 'isoformat'):
        return o.isoformat()
    if isinstance(o, plistlib.UID):
        return {'UID': o.data}
    return o

def parse_strings_file(path):
    """Return dict of key->value from .strings/.stringsdict/.loctable (best effort)."""
    try:
        raw = open(path,'rb').read()
    except Exception:
        return {}
    obj = None
    if raw[:6] == b'bplist':
        try:
            obj = plistlib.loads(raw)
        except Exception:
            obj = None
    if obj is None:
        # try text decode utf-16 / utf-8
        txt = None
        for enc in ('utf-16','utf-8','utf-8-sig','latin-1'):
            try:
                txt = raw.decode(enc)
                if '=' in txt or '"' in txt:
                    break
            except Exception:
                continue
        if txt is None:
            return {}
        # try plutil on temp? Use simple parser for "key" = "value";
        pairs = {}
        # handle quoted keys/values with escapes
        pat = re.compile(r'"((?:[^"\\]|\\.)*)"\s*=\s*"((?:[^"\\]|\\.)*)"\s*;', re.S)
        for m in pat.finditer(txt):
            k = bytes(m.group(1),'utf-8').decode('unicode_escape') if '\\' in m.group(1) else m.group(1)
            v = bytes(m.group(2),'utf-8').decode('unicode_escape') if '\\' in m.group(2) else m.group(2)
            pairs[k]=v
        return pairs
    if isinstance(obj, dict):
        if 'Root' in obj and isinstance(obj['Root'], dict):
            obj = obj['Root']
        return {str(k): to_jsonable(v) for k,v in obj.items()}
    return {}

def find_en_bundles(roots=None):
    if roots is None:
        roots = ["Applications", "System/Library/CoreServices", "System/Library/ExtensionKit/Extensions",
                 "System/Library/PrivateFrameworks", "System/Library/Frameworks", "System/Library/PreferenceBundles",
                 "System/Library/AccessibilityBundles", "System/Library/Snippets", "System/Library/UserNotifications/Bundles"]
    results = {}
    for root in roots:
        base = os.path.join(HV, root)
        if not os.path.isdir(base): continue
        for dirpath, dirnames, filenames in os.walk(base):
            # prune locales/_CodeSignature etc
            dirnames[:] = [d for d in dirnames if d not in ('_CodeSignature','ja.lproj','es_419.lproj','es_US.lproj','pt_BR.lproj','fr_CA.lproj','ko.lproj','en_AU.lproj','en_GB.lproj','en_IN.lproj','zh_CN.lproj')]
            if os.path.basename(dirpath) == 'en.lproj':
                files = [f for f in filenames if f.endswith(('.strings','.loctable','.stringsdict'))]
                if files:
                    bundle = os.path.dirname(dirpath)
                    rel = os.path.relpath(bundle, HV)
                    results[rel] = sorted(files)
    return results

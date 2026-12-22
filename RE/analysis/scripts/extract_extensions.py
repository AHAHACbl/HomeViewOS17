import sys, os, json
sys.path.insert(0, os.path.dirname(__file__))
from common import *

exts = []
for root in ["Applications", "System/Library", "Library"]:
    base = os.path.join(HV, root)
    if not os.path.isdir(base): continue
    for dirpath, dirnames, filenames in os.walk(base):
        if dirpath.endswith('.appex') or dirpath.endswith('.bundle') or dirpath.endswith('.app'):
            pass
        if 'Info.plist' in filenames and (dirpath.endswith('.appex') or dirpath.endswith('.app')):
            # skip contents/plugins nested handled naturally
            p = os.path.join(dirpath,'Info.plist')
            try:
                if os.path.islink(p) or os.path.getsize(p) == 0: continue
                d = load_plist(p)
            except Exception:
                continue
            if not isinstance(d, dict): continue
            extattr = d.get('EXAppExtensionAttributes') or {}
            ep = None
            if isinstance(extattr, dict):
                ep = extattr.get('EXExtensionPointIdentifier')
            ns = d.get('NSExtension') or {}
            if isinstance(ns, dict):
                ep = ep or ns.get('NSExtensionPointIdentifier')
                nsattrs = ns.get('NSExtensionAttributes')
            else:
                nsattrs = None
            if ep is None and 'PRSupportedRoles' not in d and 'PRStaticDescriptors' not in d and 'CFBundleIdentifier' not in d:
                continue
            rel = os.path.relpath(dirpath, HV)
            item = {
                'path': rel,
                'kind': 'appex' if dirpath.endswith('.appex') else 'app',
                'bundleID': d.get('CFBundleIdentifier'),
                'name': d.get('CFBundleName'),
                'displayName': d.get('CFBundleDisplayName'),
                'version': d.get('CFBundleVersion'),
                'shortVersion': d.get('CFBundleShortVersionString'),
                'extensionPoint': ep,
                'BBUsePebbleUI': d.get('BBUsePebbleUI'),
                'UIDeviceFamily': d.get('UIDeviceFamily'),
                'UIApplicationSupportsAlwaysOnDisplay': d.get('UIApplicationSupportsAlwaysOnDisplay'),
                'SBAppTags': d.get('SBAppTags'),
                'PRSupportedRoles': d.get('PRSupportedRoles'),
                'PRStaticDescriptors': d.get('PRStaticDescriptors'),
                'NSExtensionAttributes': nsattrs,
                'keys': sorted(list(d.keys())),
            }
            ext = extattr if isinstance(extattr, dict) else {}
            item['EXAppExtensionAttributes'] = ext
            exts.append(item)

print("total", len(exts))
json.dump(to_jsonable(exts), open(os.path.join(OUT,'data','extensions_index.json'),'w'), indent=1)
# faces & widgets
faces = [e for e in exts if (e.get('extensionPoint') or '') == 'com.apple.posterkit.provider' or e.get('PRSupportedRoles') or e.get('PRStaticDescriptors')]
widgets = [e for e in exts if (e.get('extensionPoint') or '') == 'com.apple.widgetkit-extension' or 'Widget' in (e.get('name') or '')]
print("faces", len(faces), "widgets", len(widgets))
for e in faces:
    print("FACE", e['path'], e['bundleID'], e['displayName'], e.get('PRSupportedRoles'), list((e.get('PRStaticDescriptors') or {}).keys())[:8], e.get('EXAppExtensionAttributes'))
for e in widgets:
    print("WIDGET", e['path'], e['bundleID'], e['displayName'], e.get('EXAppExtensionAttributes'))

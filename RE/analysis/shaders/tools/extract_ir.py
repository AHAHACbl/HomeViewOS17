#!/usr/bin/env python3
"""Extract & disassemble embedded LLVM AIR bitcode from Apple .metallib files.
Uses llvmlite 0.50 (LLVM 22) for parsing. Writes .ll files into outdir.
"""
import sys, os, struct, hashlib, json, re, time
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), 'llvm_new'))
import llvmlite.binding as ll

WRAP = bytes.fromhex('dec0170b')
BCMAGIC = b'BC\xc0\xde'

def find_wrappers(b):
    out = []
    pos = 0
    n = len(b)
    while True:
        i = b.find(WRAP, pos)
        if i < 0: break
        pos = i + 1
        if i + 20 > n: continue
        ver, off, size, cpu = struct.unpack_from('<IIII', b, i + 4)
        if off < 16 or off > 64: continue
        if size < 64 or i + off + size > n: continue
        if b[i+off:i+off+4] != BCMAGIC: continue
        out.append((i, off, size, cpu, ver))
    return out

def disasm(path, outdir, only=None, dump_meta=False):
    b = open(path, 'rb').read()
    os.makedirs(outdir, exist_ok=True)
    res = []
    seen = set()
    for (i, off, size, cpu, ver) in find_wrappers(b):
        data = b[i+off:i+off+size]
        h = hashlib.sha1(data).hexdigest()[:12]
        if h in seen: continue
        seen.add(h)
        try:
            mod = ll.parse_bitcode(data)
            txt = str(mod)
        except Exception as e:
            res.append({'off': i, 'size': size, 'error': str(e)})
            continue
        m = re.search(r'source_filename = "([^"]+)"', txt)
        name = m.group(1) if m else ('mod_' + h)
        # all defined functions
        funcs = re.findall(r'^define .*?@([A-Za-z0-9_$.]+)\(', txt, re.M)
        if only and not any((o in name) or (o in funcs) for o in only):
            res.append({'off': i, 'size': size, 'name': name, 'funcs': funcs, 'skipped': True})
            continue
        safe = re.sub(r'[^A-Za-z0-9_.+-]', '_', name)
        fn = os.path.join(outdir, f'{safe}.ll')
        if os.path.exists(fn):
            fn = os.path.join(outdir, f'{safe}__{h}.ll')
        with open(fn, 'w') as f:
            f.write(txt)
        res.append({'off': i, 'size': size, 'name': name, 'funcs': funcs, 'file': os.path.basename(fn), 'sha': h, 'nx': len(txt)})
    return res

if __name__ == '__main__':
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument('metallib')
    ap.add_argument('outdir')
    ap.add_argument('--only', nargs='*')
    args = ap.parse_args()
    t0 = time.time()
    r = disasm(args.metallib, args.outdir, args.only)
    ok = [x for x in r if 'file' in x]
    err = [x for x in r if 'error' in x]
    print(f"modules: {len(r)} ok: {len(ok)} err: {len(err)} time {time.time()-t0:.1f}s")
    for x in err[:20]: print('ERR', x)
    with open(os.path.join(args.outdir, '_index.json'), 'w') as f:
        json.dump(r, f, indent=1)
    for x in ok[:200]:
        print(x['name'], x['size'], [y for y in x['funcs']][:3])

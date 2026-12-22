#!/usr/bin/env python3
"""Print AIR entry-point metadata (args, samplers, structs) from an .ll file."""
import re, sys, json
sys.path.insert(0, '.')
import ir2pseudo as P

def main(path):
    txt = open(path).read()
    metas = {}
    for line in txt.splitlines():
        m = re.match(r'^!(\d+) = (.*)$', line)
        if m: metas[int(m.group(1))] = m.group(2)
    # find air.fragment/air.vertex/air.kernel
    for kind in ('air.fragment','air.vertex','air.kernel'):
        m = re.search(r'!%s = !\{!(\d+)\}' % kind, txt)
        if m:
            entry_id = int(m.group(1))
            body = metas[entry_id]
            ids = [int(x) for x in re.findall(r'!(\d+)', body)]
            print(f"ENTRY {kind} {body}")
            if len(ids) >= 2:
                args_body = metas[ids[1]]
                print("  args:", args_body[:500])
                for aid in [int(x) for x in re.findall(r'!(\d+)', args_body)]:
                    ab = metas.get(aid,'')
                    idx = re.match(r'!\{i32 (\d+),', ab)
                    name = re.search(r'!"air\.arg_name", !"([^"]*)"', ab)
                    ty = re.search(r'!"air\.arg_type_name", !"([^"]*)"', ab)
                    loc = re.search(r'!"air\.location_index", i32 (\d+)', ab)
                    sz = re.search(r'!"air\.buffer_size", i32 (\d+)', ab)
                    gen = re.search(r'!"(generated\([^"]*\))"', ab)
                    kindto = re.search(r'!"(air\.[a-z_]+)"', ab)
                    print(f"    arg {idx.group(1) if idx else '?'}: kind={kindto.group(1) if kindto else ''} name={name.group(1) if name else ''} type={ty.group(1) if ty else ''} loc={loc.group(1) if loc else ''} size={sz.group(1) if sz else ''} gen={gen.group(1) if gen else ''}")
    # print sampler states
    for line in txt.splitlines():
        if '__air_sampler_state' in line and '=' in line and 'constant' in line:
            print("SAMPLER:", line.strip()[:300])
    st = P.parse_structs(txt)
    for k,v in st.items():
        print(f"STRUCT {k} size={v['size']} field={v['field_name']}")
        for off,sz,al,ty,nm in v['fields']:
            print(f"  @{off:4d} +{sz:3d} {ty:10s} {nm}")

if __name__ == '__main__':
    for p in sys.argv[1:]:
        print("="*20, p)
        main(p)

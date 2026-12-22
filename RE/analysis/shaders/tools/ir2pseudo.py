#!/usr/bin/env python3
"""Convert Apple Metal AIR LLVM IR (.ll) into readable pseudo-C (heuristic)."""
import re, sys, struct, math

def f32_from_hex(h):
    try:
        return struct.unpack('>d', bytes.fromhex(h.zfill(16)))[0]
    except Exception:
        return 0.0

def half_from_hex(h):
    v = int(h, 16)
    s = (v >> 15) & 1; e = (v >> 10) & 0x1f; m = v & 0x3ff
    if e == 0: val = m / 1024.0 * 2**-14
    elif e == 31: val = float('inf') if m == 0 else float('nan')
    else: val = (1 + m/1024.0) * 2**(e-15)
    return -val if s else val

def fmtnum(x):
    if x == 0: return "0"
    if math.isfinite(x) and (abs(x) >= 1e-4 and abs(x) < 1e6):
        s = f"{x:.7g}"
    else:
        s = f"{x:.6e}"
    return s

def tokenize_meta(s):
    out = []; i = 0; n = len(s)
    while i < n:
        c = s[i]
        if c.isspace() or c == ',': i += 1; continue
        if s.startswith('!{', i):
            depth = 0; j = i
            while j < n:
                if s[j] == '{': depth += 1
                elif s[j] == '}':
                    depth -= 1
                    if depth == 0: j += 1; break
                j += 1
            out.append(tokenize_meta(s[i+2:j-1])); i = j; continue
        if s.startswith('!"', i):
            j = s.index('"', i+2)
            out.append(s[i+2:j]); i = j+1; continue
        if c == '!':
            m = re.match(r'!\d+', s[i:])
            if m:
                out.append(('ref', int(m.group(0)[1:]))); i += len(m.group(0)); continue
        if c == '[':
            j = s.index(']', i)
            out.append(s[i:j+1]); i = j+1; continue
        m = re.match(r'(?:i\d+|float|double|half)\s+([^,\s]+)', s[i:])
        if m:
            out.append(m.group(1)); i += len(m.group(0)); continue
        m = re.match(r'[^,\s]+', s[i:])
        out.append(m.group(0)); i += len(m.group(0))
    return out

def parse_structs(txt):
    metas = {}
    for line in txt.splitlines():
        m = re.match(r'^!(\d+) = (.*)$', line)
        if m: metas[int(m.group(1))] = m.group(2)
    cache = {}
    def get_list(tok):
        if isinstance(tok, tuple) and tok[0] == 'ref':
            mid = tok[1]
            if mid in cache: return cache[mid]
            body = metas.get(mid, '')
            cache[mid] = []
            if body.startswith('!{') and body.endswith('}'):
                cache[mid] = tokenize_meta(body[2:-1])
            return cache[mid]
        return tok
    parsed = {}
    def parse_fields(fld):
        fb = get_list(fld)
        fields = []
        if not isinstance(fb, list): return fields
        k = 0
        while k + 4 < len(fb):
            off, sz, al, ty, nm = fb[k:k+5]
            try: off = int(off, 0)
            except: off = -1
            try: sz = int(sz, 0)
            except: sz = -1
            fields.append((off, sz, al, ty, nm))
            k += 5
        return fields
    def walk(node, depth=0):
        if not isinstance(node, list) or depth > 8: return
        i = 0
        while i < len(node):
            if node[i] == 'air.struct_type_info' and i + 1 < len(node):
                fld = node[i+1]
                fb0 = get_list(fld)
                if isinstance(fb0, list) and fb0 and fb0[0] == 'air.struct_type_info':
                    walk(fb0, depth+1); i += 2; continue
                fields = parse_fields(fld)
                # detect format A or B
                nxt = node[i+2] if i+2 < len(node) else None
                if nxt == 'air.arg_type_size':
                    # format B: find arg_type_name/arg_type_size later in same list
                    sz = -1; tname = None
                    j = i+2
                    while j < len(node)-1:
                        if node[j] == 'air.arg_type_size':
                            try: sz = int(node[j+1], 0)
                            except: pass
                        if node[j] == 'air.arg_type_name':
                            tname = node[j+1]
                        j += 1
                    if tname:
                        parsed[tname] = {'fields': fields, 'size': sz, 'field_name': ''}
                    i += 2; continue
                elif i + 6 < len(node):
                    hdr = node[i+2:i+7]
                    try: hsz = int(hdr[1], 0)
                    except: hsz = -1
                    tname = hdr[3]; fname = hdr[4]
                    if isinstance(tname, str) and hdr[0] not in ('air.arg_type_size',):
                        parsed[tname] = {'fields': fields, 'size': hsz, 'field_name': fname}
                    i += 7; continue
            if isinstance(node[i], (tuple, list)):
                walk(get_list(node[i]), depth+1)
            i += 1
    for mid, body in metas.items():
        if 'air.struct_type_info' in body and body.startswith('!{'):
            walk(get_list(('ref', mid)), 0)
    return parsed

INT_FUNCS = {
 'fmax':'fmax','fmin':'fmin','saturate':'saturate','sqrt':'sqrt','rsqrt':'rsqrt','exp':'exp','exp2':'exp2',
 'log':'log','log2':'log2','sin':'sin','cos':'cos','tan':'tan','pow':'pow','fabs':'fabs','floor':'floor',
 'ceil':'ceil','fract':'fract','round':'round','atan':'atan','atan2':'atan2','asin':'asin','acos':'acos',
 'clamp':'clamp','sign':'sign','fma':'fma','mix':'mix','dot':'dot','step':'step','rint':'rint','trunc':'trunc',
 'abs':'abs','min':'min','max':'max','length':'length','normalize':'normalize','cross':'cross','reflect':'reflect',
 'faceforward':'faceforward','smoothstep':'smoothstep','modf':'modf','copysign':'copysign','fmod':'fmod',
}
def map_intrinsic(callee):
    if not callee.startswith('air.'): return None
    rest = callee[4:]
    # strip type suffixes like .v2f32 .f32 .v4f16 .f16 .i32 etc
    rest = re.sub(r'(\.v?\d*f(16|32)|\.v?\d*i(1|8|16|32|64)|\.f(16|32)|\.i(1|8|16|32|64))+$', '', rest)
    rest = rest.replace('.fast_', '.')
    name = rest
    if name.startswith('fast_'): name = name[5:]
    name = name.replace('.', '_')
    return INT_FUNCS.get(name, None)

def dec_const_expr(s):
    s = re.sub(r'(?:\bfloat )?0x([0-9A-Fa-f]{16})\b', lambda m: 'float ' + fmtnum(f32_from_hex(m.group(1))), s)
    s = re.sub(r'(?:\bhalf )?0xH([0-9A-Fa-f]{4})\b', lambda m: 'half ' + fmtnum(half_from_hex(m.group(1))), s)
    s = re.sub(r'\bdouble 0x([0-9A-Fa-f]+)', lambda m: 'double ' + fmtnum(f32_from_hex(m.group(1))), s)
    s = s.replace('poison', 'undef')
    return s

def strip_type(s):
    s = s.strip()
    if not s: return s
    # strip leading metadata suffix lines
    if s.startswith('<'):
        j = s.index('>')
        rest = s[j+1:].strip()
        return rest if rest else s
    if s.startswith('ptr'):
        # ptr addrspace(N) (+attrs) then value
        m = re.match(r'^ptr(?:\s+addrspace\(\d+\))?\s*(?:noundef\s+|readonly\s+|align\s+\d+\s+|captures\([^)]*\)\s+)*?(.*)$', s)
        return m.group(1).strip() if m else s
    # named struct type %struct.X... followed by space then value
    m = re.match(r'^(%[A-Za-z0-9_.]+)\*?\s+(?:noundef\s+)?(%.*)$', s)
    if m and not s.startswith('%struct') is False:
        pass
    if s.startswith('%') and ' ' not in s: return s
    if s.startswith('@') and ' ' not in s: return s
    if s.startswith('%struct') or s.startswith('{'):
        idx = s.find('}')
        if idx >= 0: return s[idx+1:].strip()
        parts = s.split(' ', 1)
        if len(parts) == 2 and (parts[1].startswith('%') or parts[1].startswith('@')):
            return parts[1].strip()
        return s
    # base scalar type
    m = re.match(r'^(?:i\d+|float|half|double|void)\s+(.*)$', s)
    if m:
        v = m.group(1).strip()
        # strip attributes
        v = re.sub(r'^(?:noundef\s+|readonly\s+|align\s+\d+\s+)+', '', v)
        return v
    return s

def split_args(args_s):
    out=[]; depth=0; cur=''
    for c in args_s:
        if c in '<{(': depth+=1
        if c in '>})': depth-=1
        if c==',' and depth==0:
            out.append(cur.strip()); cur=''; continue
        cur+=c
    if cur.strip(): out.append(cur.strip())
    return out

def operand(s):
    s = s.strip()
    s = re.sub(r', ![a-zA-Z0-9_.]+ !\d+', '', s)
    return strip_type(s)

def pseudo(path, fname_filter=None, no_helpers=False):
    txt = open(path).read()
    structs = parse_structs(txt)
    type_map = {}
    for m in re.finditer(r'^(%\S+) = type \{', txt, re.M):
        tn = m.group(1); base = tn[1:]
        if base.startswith('struct.'): base = base[len('struct.'):]
        best = None
        for sn in structs:
            if base == sn or base.startswith(sn + '.'):
                if best is None or len(sn) > len(best): best = sn
        if best: type_map[tn] = best
    out = []
    funcs = re.split(r'\n(?=define |declare )', txt)
    for f in funcs:
        if not f.startswith('define '): continue
        sig = f.split('\n',1)[0]
        m = re.search(r'@([A-Za-z0-9_$.]+)\(', sig)
        if not m: continue
        fn = m.group(1)
        if fname_filter and not re.search(fname_filter, fn): continue
        out.append(f"\n// ===== FUNCTION {fn} =====")
        margs = sig[sig.index('(')+1:sig.rindex(')')]
        out.append("// args: " + ', '.join(a.strip() for a in split_args(margs)))
        body = f.split('\n',1)[1]
        defs = {}
        ptrinfo = {}
        aliases = {}
        for ln in body.splitlines():
            s = ln.strip()
            if not s or s.startswith(';') or s.startswith('}') or s.startswith('declare') or s.startswith('attributes') or s.startswith('!'):
                continue
            mlabel = re.match(r'^([A-Za-z0-9_.]+):', s)
            if mlabel:
                out.append(f"\n{mlabel.group(1)}:")
                continue
            m = re.match(r'^(%\S+) = (.*)$', s)
            if not m:
                out.append("  " + dec_const_expr(s))
                continue
            name = m.group(1)
            rhs = m.group(2)
            rhs_c = dec_const_expr(rhs)
            # getelementptr into named struct
            mg = re.match(r'getelementptr(?: inbounds)? (%[A-Za-z0-9_.]+), ptr (?:addrspace\(\d+\) )?(%[A-Za-z0-9_.]+), i64 0(?:, i32 (\d+))?', rhs)
            if mg:
                tn, base = mg.group(1), mg.group(2)
                idx = int(mg.group(3)) if mg.group(3) else 0
                sn = type_map.get(tn)
                if sn and sn in structs and idx < len(structs[sn]['fields']):
                    off, sz, al, ty, nm = structs[sn]['fields'][idx]
                    basepath = ''; total = off
                    if base in ptrinfo:
                        bsn, boff, bpath, bty = ptrinfo[base]
                        total = boff + off; basepath = bpath + '.'
                    path = basepath + nm
                    ptrinfo[name] = (sn, total, path, ty)
                    sname = 'u' if any(k in sn for k in ('Glass','Uniform','Sdf','Params','Config','State')) else ('s_' + sn)
                    aliases[name] = f"{sname}.{path}"
                    continue
                else:
                    # try resolve if base is pointer to struct via bitcast etc
                    aliases[name] = name
                    out.append(f"  // gep {name} = {rhs_c}")
                    continue
            ml = re.match(r'load (?:volatile )?([^,]+), ptr (?:addrspace\(\d+\) )?(%[A-Za-z0-9_.]+)', rhs)
            if ml and ml.group(2) in ptrinfo:
                ty = ml.group(1).strip()
                sn, off, path, fty = ptrinfo[ml.group(2)]
                sname = 'u' if any(k in sn for k in ('Glass','Uniform','Sdf','Params','Config','State')) else ('s_' + sn)
                ex = f"{sname}.{path}"
                out.append(f"  {name} = {ex}  // {ty} @{off}")
                defs[name] = ex; continue
            if rhs.startswith('tail call') or rhs.startswith('call') or rhs.startswith('musttail call'):
                mc = re.search(r'@([A-Za-z0-9_$.]+)\((.*)\)\s*(?:#\d+)?(?:,.*)?$', rhs_c)
                if mc:
                    callee = mc.group(1); args_s = mc.group(2)
                    args_s = re.sub(r', ![a-zA-Z0-9_.]+ !\d+', '', args_s)
                    al = split_args(args_s)
                    vals = [operand(a) for a in al]
                    intr = map_intrinsic(callee)
                    if intr and (len(vals) >= 1):
                        ex = f"{intr}({', '.join(vals)})"
                        out.append(f"  {name} = {ex}")
                        defs[name] = ex; continue
                    if callee.startswith('air.convert') or callee.startswith('air.fptosi') or callee.startswith('air.fptoui') or callee.startswith('air.sitofp') or callee.startswith('air.uitofp'):
                        ex = f"cast<{callee}>({', '.join(vals)})"
                        out.append(f"  {name} = {ex}")
                        defs[name] = ex; continue
                    if callee.startswith('air.'):
                        short = callee.replace('air.', '')
                        ex = f"{short}({', '.join(vals)})"
                        out.append(f"  {name} = {ex}")
                        defs[name] = name; continue
                    short = callee
                    if len(short) > 70: short = short[:70] + '...'
                    out.append(f"  {name} = {short}({', '.join(vals)})")
                    defs[name] = name; continue
            mev = re.match(r'extractvalue (.+?), (\d+)$', rhs_c)
            if mev:
                v = operand(mev.group(1))
                out.append(f"  {name} = {v}.f{mev.group(2)}")
                defs[name] = f"{v}.f{mev.group(2)}"; continue
            ma = re.match(r'(fadd|fsub|fmul|fdiv|frem|add|sub|mul|udiv|sdiv|and|or|xor|shl|lshr|ashr) (?:fast |nuw |nsw |exact )*(.+)$', rhs_c)
            if ma:
                op = {'fadd':'+','fsub':'-','fmul':'*','fdiv':'/','frem':'%','add':'+','sub':'-','mul':'*','and':'&','or':'|','xor':'^'}.get(ma.group(1), ma.group(1))
                ops = split_args(ma.group(2))
                if len(ops)==2:
                    a, b = operand(ops[0]), operand(ops[1])
                    ex = f"{a} {op} {b}"
                    out.append(f"  {name} = {ex}")
                    defs[name] = f"({ex})"; continue
            mf = re.match(r'fneg (?:fast )?(.+)$', rhs_c)
            if mf:
                v = operand(mf.group(1))
                out.append(f"  {name} = -{v}")
                defs[name] = f"(-{v})"; continue
            mfc = re.match(r'fcmp (?:fast )?(\w+) (<[^>]+>|\S+) (.*)$', rhs_c)
            if mfc:
                cond, rest = mfc.group(1), mfc.group(3)
                ops = split_args(rest)
                ex = f"{operand(ops[0])} {cond} {operand(ops[1])}"
                out.append(f"  {name} = {ex}")
                defs[name] = f"({ex})"; continue
            mic = re.match(r'icmp (?:nuw |nsw )?(\w+) (<[^>]+>|\S+) (.*)$', rhs_c)
            if mic:
                cond, rest = mic.group(1), mic.group(3)
                ops = split_args(rest)
                ex = f"{operand(ops[0])} {cond} {operand(ops[1])}"
                out.append(f"  {name} = {ex}")
                defs[name] = f"({ex})"; continue
            msel = re.match(r'select (?:fast )?i1 (.*)$', rhs_c)
            if msel:
                ops = split_args(msel.group(1))
                # first op condition (may contain no comma-nested), then two values
                if len(ops) >= 3:
                    c = operand(ops[0]); a = operand(ops[1]); b = operand(ops[2])
                    # ops[0] might be "(cond), i1 true" case; handle simple
                    if a.startswith('i1 '): a = operand(a)
                    ex = f"{c} ? {a} : {b}"
                    out.append(f"  {name} = {ex}")
                    defs[name] = f"({ex})"; continue
            mex = re.match(r'extractelement (.+?), (?:i\d+ )?(\d+|%\S+)$', rhs_c)
            if mex:
                v = operand(mex.group(1)); idx = mex.group(2)
                ex = f"{v}[{idx}]"
                out.append(f"  {name} = {ex}")
                defs[name] = ex; continue
            mins = re.match(r'insertelement (.+), ([^,]+), (?:i\d+ )?(\d+|%\S+)$', rhs_c)
            if mins:
                v = mins.group(1).strip()
                v = v if (v.startswith('<') and v.endswith('>')) else operand(v)
                val = operand(mins.group(2))
                idx = mins.group(3)
                ex = f"ins({v}, [{idx}]={val})"
                out.append(f"  {name} = {ex}")
                defs[name] = name; continue
            msh = re.match(r'shufflevector (.+?), (.+?), (<[^>]+>)$', rhs_c)
            if msh:
                v1 = operand(msh.group(1)); v2 = operand(msh.group(2)); mask = msh.group(3)
                if 'zeroinitializer' in mask:
                    ex = f"splat({v1}[0])"
                elif re.match(r'<i32 \d+, i32 \d+, i32 \d+, i32 undef>', mask):
                    ex = f"{{ {v1}[lane mask {mask}] }}"
                else:
                    ex = f"shuffle({v1}, {v2}, {mask})"
                out.append(f"  {name} = {ex}")
                defs[name] = ex; continue
            mph = re.match(r'phi (.+)$', rhs_c)
            if mph:
                out.append(f"  {name} = phi({rhs_c[4:]})")
                defs[name] = name; continue
            # default: clean line
            rhs_clean = re.sub(r', !tbaa !\d+', '', rhs_c)
            rhs_clean = re.sub(r', !alias\.scope !\d+', '', rhs_clean)
            rhs_clean = re.sub(r', !noalias !\d+', '', rhs_clean)
            rhs_clean = re.sub(r', !range !\d+', '', rhs_clean)
            out.append(f"  {name} = {rhs_clean}")
            defs[name] = name
    return '\n'.join(out)

if __name__ == '__main__':
    import argparse
    ap = argparse.ArgumentParser()
    ap.add_argument('file')
    ap.add_argument('--func', default=None)
    ap.add_argument('--structs', action='store_true')
    args = ap.parse_args()
    if args.structs:
        txt = open(args.file).read()
        st = parse_structs(txt)
        for k,v in st.items():
            print(f"struct {k} size={v['size']} field={v['field_name']}")
            for off,sz,al,ty,nm in v['fields']:
                print(f"  @{off:4d} +{sz:3d} {ty:10s} {nm}")
    else:
        print(pseudo(args.file, args.func))

#!/usr/bin/env python3
"""Decode NSKeyedArchiver CoreAnimation (.caar / .ca bplist) archives into JSON.
Walks the $objects graph, resolves UIDs and LK*CodingProxy classes, reconstructs
CALayer tree, LKState/LKStateSetValue states and LKStateTransition animations.
Usage: caar_dump.py input.caar [output.json]
"""
import sys, plistlib, json, math, os

class Decoder:
    def __init__(self, path):
        self.path = path
        d = plistlib.load(open(path, 'rb'))
        if not (isinstance(d, dict) and '$objects' in d and '$top' in d):
            raise ValueError('not NSKeyedArchiver plist')
        self.d = d
        self.objs = d['$objects']
        self.classnames = {}
        for i, o in enumerate(self.objs):
            if isinstance(o, dict) and '$classname' in o:
                self.classnames[i] = o['$classname']
        self.cache = {}
        self.layer_nodes = {}   # uid -> node dict
        self.layer_paths = {}   # uid -> path string
        self.special_log = []

    def cls(self, o):
        if isinstance(o, dict) and '$class' in o:
            u = o['$class']
            if isinstance(u, plistlib.UID):
                return self.classnames.get(u.data, '?')
        return None

    def is_classdef(self, o):
        return isinstance(o, dict) and '$classname' in o and '$class' not in o

    def uid(self, o, depth=0, stack=()):
        """Resolve a UID or plain object; returns decoded Python value. Layers are replaced by refs unless expand_layers."""
        if isinstance(o, plistlib.UID):
            return self.resolve(o.data, depth, stack)
        return self.decode_plain(o, depth, stack)

    def resolve(self, idx, depth=0, stack=()):
        if idx == 0:
            return None
        if idx in stack:
            return {'$cycle': idx}
        o = self.objs[idx] if idx < len(self.objs) else None
        if isinstance(o, dict) and self.is_classdef(o):
            return {'$classdef': o.get('$classname')}
        c = self.cls(o)
        if c is None:
            # primitive
            if isinstance(o, float) and (math.isinf(o) or math.isnan(o)):
                return repr(o)
            return o
        stack2 = stack + (idx,)
        if c in ('LKNSArrayCodingProxy',):
            a = o.get('array')
            if isinstance(a, plistlib.UID):
                arr = self.objs[a.data]
                if isinstance(arr, dict) and 'NS.objects' in arr:
                    return [self.uid(x, depth+1, stack2) for x in arr['NS.objects']]
            return self.uid(a, depth+1, stack2)
        if c in ('LKNSDictionaryCodingProxy',):
            d = o.get('dict')
            if isinstance(d, plistlib.UID):
                dd = self.objs[d.data]
                if isinstance(dd, dict) and 'NS.keys' in dd:
                    out = {}
                    for k, v in zip(dd['NS.keys'], dd['NS.objects']):
                        kk = self.uid(k, depth+1, stack2)
                        out[str(kk)] = self.uid(v, depth+1, stack2)
                    return out
            return self.uid(d, depth+1, stack2)
        if c == 'LKCGColorCodingProxy':
            col = {k: o[k] for k in ('r','g','b','a','w') if k in o}
            if 'w' in col and 'r' not in col:
                col['r'] = col['g'] = col['b'] = col['w']
            return self._color(col)
        if c == 'LKNSValueCodingProxy':
            kind = o.get('kind')
            if kind == 0 or ('x' in o and 'y' in o and 'width' not in o and 'm11' not in o):
                return {'type': 'CGPoint', 'x': o.get('x'), 'y': o.get('y')}
            if kind == 2 or ('width' in o and 'height' in o):
                return {'type': 'CGRect', 'x': o.get('x',0), 'y': o.get('y',0), 'width': o.get('width'), 'height': o.get('height')}
            if kind == 3 or 'm11' in o:
                return {'type': 'CATransform3D', **{k: o[k] for k in sorted(o) if k.startswith('m')}}
            if 'width' in o or 'height' in o:
                return {'type': 'CGSize', 'width': o.get('width'), 'height': o.get('height')}
            return {('kind_%s' % kind): {k: v for k, v in o.items() if k not in ('$class',)}}
        if c == 'CAFilter':
            return {
                'type': 'CAFilter',
                'filterType': self.uid(o.get('CAFilterType'), depth+1, stack2),
                'name': self.uid(o.get('CAFilterName'), depth+1, stack2),
                'inputs': self.uid(o.get('CAFilterInputs'), depth+1, stack2),
            }
        if c in ('NSDictionary', 'NSMutableDictionary'):
            if 'NS.keys' in o:
                out = {}
                for k, v in zip(o['NS.keys'], o['NS.objects']):
                    kk = self.uid(k, depth+1, stack2)
                    if isinstance(kk, dict): kk = json.dumps(kk)
                    out[str(kk)] = self.uid(v, depth+1, stack2)
                return out
            return {}
        if c in ('NSArray', 'NSMutableArray', 'NSSet', 'NSMutableSet', 'NSOrderedSet'):
            return [self.uid(x, depth+1, stack2) for x in o.get('NS.objects', [])]
        if c == 'CAMediaTimingFunction':
            return {'type': 'CAMediaTimingFunction', **{k: o[k] for k in ('c1x','c1y','c2x','c2y') if k in o}}
        if c.startswith('CA') and 'Animation' in c or c in ('CATransition',):
            return self.decode_animation(o, c, idx, depth, stack2)
        if c == 'LKState':
            return self.decode_state(o, idx, depth, stack2)
        if c == 'LKStateSetValue':
            return self.decode_setvalue(o, depth, stack2)
        if c == 'LKStateTransition':
            return self.decode_transition(o, idx, depth, stack2)
        if c == 'LKStateTransitionElement':
            return self.decode_transition_element(o, depth, stack2)
        if c in ('LKStateSet', 'LKStateSetTransition'):
            return {'type': c, **{k: self.uid(v, depth+1, stack2) for k, v in o.items() if k not in ('$class','__CACodingContents')}}
        if c.startswith('LK'):
            return {'type': c, **{k: self.uid(v, depth+1, stack2) for k, v in o.items() if k not in ('$class','__CACodingContents')}}
        if self._is_layer_class(c):
            return self.decode_layer(o, c, idx, depth, stack2)
        # unknown object: generic decode
        out = {'$class': c}
        for k, v in o.items():
            if k in ('$class', '__CACodingContents'):
                continue
            out[k] = self.uid(v, depth+1, stack2)
        return out

    def _is_layer_class(self, c):
        return c in ('CALayer','CATransformLayer','CABackdropLayer','CAReplicatorLayer','CAShapeLayer',
                     'CATextLayer','CAGradientLayer','CAEmitterLayer','CAScrollLayer','CATiledLayer',
                     'CAEAGLLayer','CAMetalLayer','CAOpenGLLayer','AVPlayerLayer','CKLayer') or (c.endswith('Layer') and c.startswith('CA'))

    def decode_plain(self, o, depth=0, stack=()):
        return o

    def _color(self, col):
        r, g, b, a = col.get('r', 0), col.get('g', 0), col.get('b', 0), col.get('a', 1)
        def hx(v):
            return int(round(max(0.0, min(1.0, v)) * 255))
        return {
            'r': round(r, 5), 'g': round(g, 5), 'b': round(b, 5), 'a': round(a, 5),
            'hex': '#%02X%02X%02X' % (hx(r), hx(g), hx(b)),
            'rgba255': [hx(r), hx(g), hx(b), hx(a)],
        }

    def decode_animation(self, o, c, idx, depth, stack):
        out = {'type': c, 'uid': idx}
        for k, v in o.items():
            if k in ('$class', '__CACodingContents'):
                continue
            out[k] = self.uid(v, depth+1, stack)
        if c == 'CASpringAnimation':
            m = out.get('mass'); k = out.get('stiffness'); dmp = out.get('damping')
            try:
                m = float(m); k = float(k); dmp = float(dmp)
                out['derived'] = {
                    'omega0': round(math.sqrt(k/m), 5),
                    'dampingRatio': round(dmp / (2.0 * math.sqrt(k*m)), 5),
                    'criticalDamping': round(2.0 * math.sqrt(k*m), 5),
                    'dampingRatioNote': '1=critically damped, <1 underdamped, >1 overdamped'
                }
            except Exception:
                pass
        if 'duration' not in out or out.get('duration') in (None, 0):
            # keep
            pass
        return out

    def decode_layer(self, o, c, idx, depth, stack):
        node = {'uid': idx, 'class': c}
        # decode regular properties first (except sublayers/states/transitions/mask)
        sub_uids = []
        state_uids = []
        trans_uids = []
        mask_uids = []
        for k, v in o.items():
            if k in ('$class', '__CACodingContents'):
                continue
            if k == 'sublayers':
                sub_uids.append(v); continue
            if k in ('states', 'stateSets'):
                state_uids.append(v); continue
            if k == 'stateTransitions':
                trans_uids.append(v); continue
            if k == 'mask':
                mask_uids.append(v); continue
            val = self.uid(v, depth+1, stack)
            node[k] = val
        # defaults + computed frame
        b = node.get('bounds', {})
        p = node.get('position', {})
        ap = node.get('anchorPoint', {'x': 0.5, 'y': 0.5})
        try:
            w = b.get('width', 0.0); h = b.get('height', 0.0)
            node['_frame'] = {
                'x': round(p.get('x', 0.0) - ap.get('x', 0.5) * w, 4),
                'y': round(p.get('y', 0.0) - ap.get('y', 0.5) * h, 4),
                'width': w, 'height': h,
            }
        except Exception:
            pass
        name = node.get('name')
        node['_name'] = name if isinstance(name, str) else c
        self.layer_nodes[idx] = node
        if idx not in self.layer_paths:
            self.layer_paths[idx] = (name if isinstance(name, str) else c) + '#%d' % idx
        # sublayers
        subs = []
        for su in sub_uids:
            if isinstance(su, plistlib.UID):
                so = self.objs[su.data]
                sc = self.cls(so)
                if sc in ('LKNSArrayCodingProxy',):
                    a = so.get('array')
                    so2 = self.objs[a.data] if isinstance(a, plistlib.UID) else None
                    if so2 and 'NS.objects' in so2:
                        for x in so2['NS.objects']:
                            if isinstance(x, plistlib.UID):
                                ch = self.resolve(x.data, depth+1, stack)
                                if isinstance(ch, dict):
                                    self._assign_path(ch, node['_name'])
                                    subs.append(ch)
                elif sc in ('NSArray','NSMutableArray') and 'NS.objects' in so:
                    for x in so['NS.objects']:
                        if isinstance(x, plistlib.UID):
                            ch = self.resolve(x.data, depth+1, stack)
                            if isinstance(ch, dict):
                                self._assign_path(ch, node['_name'])
                                subs.append(ch)
        if subs:
            node['sublayers'] = subs
        # mask
        if mask_uids:
            m = self.uid(mask_uids[0], depth+1, stack)
            if m is not None: node['mask'] = m
        # states/transitions stored on layer (also collected later separately)
        if state_uids:
            node['states'] = self.uid(state_uids[0], depth+1, stack)
        if trans_uids:
            node['stateTransitions'] = self.uid(trans_uids[0], depth+1, stack)
        return node

    def _assign_path(self, node, parent):
        if not isinstance(node, dict) or '$layerRef' in node or '_name' not in node:
            return
        if '_path' not in node:
            node['_path'] = parent + '/' + node['_name']
        for ch in node.get('sublayers', []) or []:
            if isinstance(ch, dict):
                self._assign_path(ch, node['_path'])

    def decode_state(self, o, idx, depth, stack):
        out = {'type': 'LKState', 'uid': idx}
        for k, v in o.items():
            if k in ('$class',): continue
            if k == 'elements':
                out['elements'] = self._decode_element_list(v, depth, stack, 'value')
            elif k == 'name' or k == 'basedOn':
                out[k] = self.uid(v, depth+1, stack)
            else:
                out[k] = self.uid(v, depth+1, stack)
        return out

    def _decode_element_list(self, v, depth, stack, kind):
        arr = self.uid(v, depth+1, stack)
        return arr

    def decode_setvalue(self, o, depth, stack):
        out = {'type': 'LKStateSetValue'}
        out['keyPath'] = self.uid(o.get('keyPath'), depth+1, stack)
        t = o.get('target')
        out['target'] = self._target_ref(t, depth, stack)
        out['value'] = self.uid(o.get('value'), depth+1, stack)
        for k, v in o.items():
            if k not in ('$class','keyPath','target','value'):
                out[k] = self.uid(v, depth+1, stack)
        return out

    def _target_ref(self, t, depth, stack):
        if isinstance(t, plistlib.UID):
            idx = t.data
            if idx in self.layer_nodes:
                n = self.layer_nodes[idx]
                return {'uid': idx, 'name': n.get('name'), 'path': n.get('_path', n.get('_name'))}
            val = self.resolve(idx, depth+1, stack)
            if isinstance(val, dict) and 'uid' in val:
                return val
            return {'value': val, 'uid': idx}
        return t

    def decode_transition(self, o, idx, depth, stack):
        out = {'type': 'LKStateTransition', 'uid': idx}
        for k, v in o.items():
            if k == '$class': continue
            if k == 'elements':
                arr = self.uid(v, depth+1, stack)
                out['elements'] = arr
            else:
                out[k] = self.uid(v, depth+1, stack)
        return out

    def decode_transition_element(self, o, depth, stack):
        out = {'type': 'LKStateTransitionElement'}
        out['target'] = self._target_ref(o.get('target'), depth, stack)
        out['key'] = self.uid(o.get('key'), depth+1, stack)
        out['animation'] = self.uid(o.get('animation'), depth+1, stack)
        for k, v in o.items():
            if k not in ('$class','target','key','animation'):
                out[k] = self.uid(v, depth+1, stack)
        return out

    def fix_paths(self, node, path='', node_map=None):
        if not isinstance(node, dict) or 'uid' not in node or '$layerRef' in node: return
        nm = node.get('_name') or node.get('class') or 'layer'
        p = path + '/' + str(nm) if path else str(nm)
        node['_path'] = p
        self.layer_paths[node['uid']] = p
        if node_map is not None: node_map[node['uid']] = node
        for ch in node.get('sublayers', []) or []:
            self.fix_paths(ch, p, node_map)
        if isinstance(node.get('mask'), dict) and 'uid' in node['mask']:
            self.fix_paths(node['mask'], p + '/mask', node_map)

    def fix_targets(self, res):
        p = res.get('rootLayer')
        node_map = {}
        if p: self.fix_paths(p, '', node_map)
        def fixref(t):
            if isinstance(t, dict) and 'uid' in t and t['uid'] in self.layer_paths:
                n = node_map.get(t['uid']) or self.layer_nodes.get(t['uid']) or {}
                t['name'] = n.get('name') or n.get('_name') or t.get('name')
                t['path'] = self.layer_paths[t['uid']]
        for st in res.get('states', []):
            for e in st.get('elements', []): fixref(e.get('target'))
        for tr in res.get('stateTransitions', []):
            for e in tr.get('elements', []):
                fixref(e.get('target'))
                a = e.get('animation')
        # also fix layer tree paths
        return node_map

    def decode(self):
        top = self.d['$top']
        root_uid = top['root'].data if isinstance(top.get('root'), plistlib.UID) else None
        root_obj = self.objs[root_uid] if root_uid is not None else None
        result = {'file': self.path, 'archiver': self.d.get('$archiver'), 'version': self.d.get('$version')}
        doc = {}
        if isinstance(root_obj, dict) and self.cls(root_obj) in ('NSDictionary','NSMutableDictionary') and 'NS.keys' in root_obj:
            for k, v in zip(root_obj['NS.keys'], root_obj['NS.objects']):
                kk = self.uid(k)
                if kk == 'rootLayer':
                    continue
                doc[str(kk)] = self.uid(v)
            # decode root layer AFTER doc scalars so layer_nodes is populated for state refs
            for k, v in zip(root_obj['NS.keys'], root_obj['NS.objects']):
                if self.uid(k) == 'rootLayer':
                    root_layer = self.uid(v)
                    result['rootLayer'] = root_layer
        result['document'] = doc
        # Collect states & transitions from all layers (traverse)
        states = []
        transitions = []
        def walk(n, path):
            if not isinstance(n, dict) or '$layerRef' in n: return
            nm = n.get('_name') or n.get('class') or 'layer'
            p = path + '/' + str(nm) if path else str(nm)
            if isinstance(n.get('states'), list):
                for st in n['states']:
                    if isinstance(st, dict):
                        st2 = dict(st); st2['owner'] = p; states.append(st2)
            if isinstance(n.get('stateTransitions'), list):
                for tr in n['stateTransitions']:
                    if isinstance(tr, dict):
                        tr2 = dict(tr); tr2['owner'] = p; transitions.append(tr2)
            for ch in n.get('sublayers', []) or []:
                walk(ch, p)
            if isinstance(n.get('mask'), dict):
                walk(n['mask'], p + '/mask')
        if 'rootLayer' in result:
            node_map = self.fix_targets(result)
            self.fix_paths(result['rootLayer'], '', node_map)
            walk(result['rootLayer'], '')
            for ch in result['rootLayer'].get('sublayers', []) or []:
                pass
        result['states'] = states
        result['stateTransitions'] = transitions
        # after paths fixed, ensure target refs updated (walk() captured objects by reference, so ok)
        for st in result['states']:
            for e in st.get('elements', []):
                t = e.get('target')
                if isinstance(t, dict) and t.get('uid') in self.layer_paths:
                    t['path'] = self.layer_paths[t['uid']]
        for tr in result['stateTransitions']:
            for e in tr.get('elements', []):
                t = e.get('target')
                if isinstance(t, dict) and t.get('uid') in self.layer_paths:
                    t['path'] = self.layer_paths[t['uid']]
        return result

def summarize(res):
    s = {}
    doc = res.get('document', {})
    s['documentWidth'] = doc.get('documentWidth'); s['documentHeight'] = doc.get('documentHeight')
    layers = []
    def walk(n, depth=0, path=''):
        if not isinstance(n, dict): return
        if '$layerRef' in n:
            return
        nm = n.get('_name') or n.get('class') or 'layer'
        p = path + '/' + str(nm) if path else str(nm)
        props = {}
        for k in ('class','bounds','position','_frame','anchorPoint','cornerRadius','cornerCurve','backgroundColor','opacity','hidden','transform','filters','instanceCount','instanceTransform','geometryFlipped','masksToBounds','allowsGroupOpacity','contentsFormat'):
            if k in n and k not in ('class',):
                props[k] = n[k]
        layers.append({'depth': depth, 'path': p, 'uid': n.get('uid'), 'class': n.get('class'), 'name': n.get('name'), **{k: v for k, v in props.items() if k not in ('class',)}})
        for ch in n.get('sublayers', []) or []:
            walk(ch, depth+1, p)
        if isinstance(n.get('mask'), dict):
            walk(n['mask'], depth+1, p + '/mask')
    if 'rootLayer' in res: walk(res['rootLayer'])
    s['layers'] = layers
    s['stateNames'] = [x.get('name') for x in res.get('states', [])]
    s['transitionCount'] = len(res.get('stateTransitions', []))
    return s

def _json_default(o):
    import base64
    if isinstance(o, (bytes, bytearray)):
        return {'$bytes_len': len(o), '$b64_head': base64.b64encode(bytes(o)[:64]).decode()}
    return str(o)

def main():
    src = sys.argv[1]
    dec = Decoder(src)
    res = dec.decode()
    res['summary'] = summarize(res)
    out = sys.argv[2] if len(sys.argv) > 2 else None
    txt = json.dumps(res, indent=1, default=_json_default)
    if out:
        os.makedirs(os.path.dirname(os.path.abspath(out)), exist_ok=True)
        open(out, 'w').write(txt)
        print('wrote', out, len(txt), 'bytes')
    else:
        print(txt)

if __name__ == '__main__':
    main()

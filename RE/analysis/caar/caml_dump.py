#!/usr/bin/env python3
"""Parse CAML (.ca directory main.caml XML + index.xml plist) into JSON."""
import sys, os, json, plistlib
import xml.etree.ElementTree as ET

def strip_ns(tag):
    return tag.split('}', 1)[-1] if '}' in tag else tag

def elem_to_obj(el):
    tag = strip_ns(el.tag)
    if tag in ('sublayers',):
        return [layer_to_obj(c) for c in el if strip_ns(c.tag) not in ('#comment',)]
    if tag in ('filters',):
        return [{**c.attrib, '_tag': strip_ns(c.tag)} for c in el]
    if tag in ('states',):
        return [state_to_obj(c) for c in el]
    if tag in ('stateTransitions',):
        return [transition_to_obj(c) for c in el]
    if tag == 'animations':
        return [animation_to_obj(c) for c in el]
    if len(el) == 0:
        d = {'_tag': tag, **el.attrib}
        return d
    # generic nested: switch to layer-like if contains CALayer
    kids = [elem_to_obj(c) for c in el]
    return {'_tag': tag, 'attrs': dict(el.attrib), 'children': kids}

def animation_to_obj(el):
    tag = strip_ns(el.tag)
    d = {'_tag': tag, **el.attrib}
    kids = {}
    for c in el:
        ct = strip_ns(c.tag)
        v = elem_to_obj(c)
        kids.setdefault(ct, []).append(v)
    if kids:
        d['_children'] = kids
    return d

def value_to_obj(el):
    attrs = dict(el.attrib)
    kids = [value_to_obj(c) if len(c) else {'_tag': strip_ns(c.tag), **c.attrib} for c in el]
    out = {'_tag': strip_ns(el.tag), **attrs}
    if kids: out['_children'] = kids
    return out

def state_to_obj(el):
    name = el.attrib.get('name')
    elements = []
    for c in el:
        ct = strip_ns(c.tag)
        if ct == 'elements':
            for e in c:
                et = strip_ns(e.tag)
                item = {'_tag': et, **e.attrib}
                kids = [value_to_obj(k) for k in e]
                if kids: item['value'] = kids[0] if len(kids) == 1 else kids
                elements.append(item)
        elif ct in ('#comment',): continue
        else:
            elements.append({'_tag': ct, **c.attrib})
    out = {'name': name, 'elements': elements}
    for k, v in el.attrib.items():
        if k != 'name': out[k] = v
    return out

def transition_to_obj(el):
    out = {'fromState': el.attrib.get('fromState'), 'toState': el.attrib.get('toState'), 'elements': []}
    for c in el:
        if strip_ns(c.tag) == 'elements':
            for e in c:
                item = {'_tag': strip_ns(e.tag), **e.attrib}
                anims = []
                for a in e:
                    if strip_ns(a.tag) == 'animation':
                        ad = {'_tag': 'animation', **a.attrib}
                        kids = {}
                        for k in a:
                            kt = strip_ns(k.tag)
                            if len(k):
                                kids[kt] = elem_to_obj(k)
                            else:
                                kids[kt] = {'_tag': kt, **k.attrib}
                        if kids: ad['_children'] = kids
                        anims.append(ad)
                if anims: item['animation'] = anims[0] if len(anims) == 1 else anims
                out['elements'].append(item)
    return out

def layer_to_obj(el):
    tag = strip_ns(el.tag)
    d = {'_tag': tag, 'attrs': dict(el.attrib), 'props': {}}
    for c in el:
        ct = strip_ns(c.tag)
        if ct == 'sublayers':
            d['sublayers'] = [layer_to_obj(x) for x in c if len(x)]
        elif ct in ('states',):
            d['states'] = [state_to_obj(x) for x in c]
        elif ct in ('stateTransitions',):
            d['stateTransitions'] = [transition_to_obj(x) for x in c]
        elif ct in ('filters',):
            d['filters'] = [{**x.attrib, '_tag': strip_ns(x.tag)} for x in c]
        elif ct in ('animations',):
            d['animations'] = [animation_to_obj(x) for x in c]
        elif len(c) == 0:
            d['props'][ct] = dict(c.attrib)
        else:
            d['props'][ct] = [(strip_ns(x.tag), dict(x.attrib)) for x in c]
    return d

def parse_index(path):
    try:
        return plistlib.load(open(path, 'rb'))
    except Exception as e:
        return {'_error': str(e)}

def parse_ca_dir(dirpath):
    main = os.path.join(dirpath, 'main.caml')
    tree = ET.parse(main)
    root = tree.getroot()
    layers = [c for c in root if strip_ns(c.tag) not in ('#comment',)]
    meta = parse_index(os.path.join(dirpath, 'index.xml')) if os.path.exists(os.path.join(dirpath, 'index.xml')) else {}
    out = {'dir': dirpath, 'index': meta, 'root': layer_to_obj(layers[0]) if layers else None}
    if len(layers) > 1:
        out['other_root_children'] = [strip_ns(x.tag) for x in layers[1:]]
    return out

def summarize(res):
    s = {'documentWidth': res.get('index', {}).get('documentWidth'), 'documentHeight': res.get('index', {}).get('documentHeight'), 'layers': []}
    def walk(n, depth=0, path=''):
        a = n.get('attrs', {})
        nm = a.get('name') or n.get('_tag')
        p = path + '/' + nm if path else nm
        bg = n.get('props', {}).get('backgroundColor')
        row = {'depth': depth, 'path': p, 'tag': n.get('_tag'), 'id': a.get('id'), 'name': a.get('name'),
               'bounds': a.get('bounds'), 'position': a.get('position'), 'cornerRadius': a.get('cornerRadius'),
               'cornerCurve': a.get('cornerCurve'), 'backgroundColor': bg, 'opacity': a.get('opacity'),
               'hidden': a.get('hidden'), 'transform': a.get('transform')}
        s['layers'].append({k: v for k, v in row.items() if v is not None})
        for ch in n.get('sublayers', []) or []:
            walk(ch, depth+1, p)
    if res.get('root'): walk(res['root'])
    return s

if __name__ == '__main__':
    src = sys.argv[1]; out = sys.argv[2]
    res = parse_ca_dir(src)
    res['summary'] = summarize(res)
    json.dump(res, open(out, 'w'), indent=1)
    print('wrote', out)

"""Full-custom style PLL layout for SCL CP8D (0.8 um, 1 poly, 2 metal), generated from circuits.py.

Floorplan: horizontal strips. In each strip NMOS sit above a VSS rail, PMOS below a VDD rail, and the channel between
them is routed with metal-1 horizontal tracks and metal-2 verticals. Inter-strip nets use metal-2 columns on the right;
VDD/VSS trunks are on the left. All dimensions in um.
"""
import os, sys
import klayout.db as kdb
from circuits import CELLS, VDD, VSS
ROOT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..')
LAY = dict(nwell=(1,0), diff=(2,0), nwrev=(3,0), poly=(4,0), bnrev=(5,0), boron=(6,0), cont=(7,0), m1=(8,0), m1l=(8,7),
           via=(9,0), m2=(10,0), m2l=(10,7), res=(35,0), respin=(36,0), bound=(28,0))
RAIL, YN0, GCON, PINUP, TP, VPAD = 6.0, 7.5, 1.9, 4.8, 3.8, 1.25   # rail height, first diffusion, gate contact, pin row, track pitch, half via pad

class Stack:
    def __init__(s, st, pre, con):
        r = lambda n: con.get(n, n if n in (VDD, VSS) else pre + n)
        s.t, s.W, s.L = st['t'], float(st['W']), float(st['L'])
        s.nets = [r(n) for n in st['nets']]; s.gates = [r(g) for g in st['gates']]
        s.name = pre
        s.c = round(s.L / 2 + 1.7, 3); s.q = max(4.0, s.c)
    def geom(s, flip):
        """x offsets relative to first gate: gates, ends -> (net, contact x, pin x or None)"""
        g, n = (s.gates, s.nets) if not flip else (s.gates[::-1], s.nets[::-1])
        rail = VSS if s.t == 'N' else VDD; w = 4.0 * (len(g) - 1)
        ends = [(n[0], -s.c, None if n[0] == rail else -s.q, -1), (n[-1], w + s.c, None if n[-1] == rail else w + s.q, 1)]
        pins = [(net, 4.0 * i) for i, net in enumerate(g)] + [(e[0], e[2]) for e in ends if e[2] is not None]
        lo = min([-s.c - 1.3] + [x - VPAD for _, x in pins]); hi = max([w + s.c + 1.3] + [x + VPAD for _, x in pins])
        return g, ends, pins, lo, hi, w

class Res:
    t = 'R'
    def __init__(s, a, b, w, l): s.a, s.b, s.w, s.l = a, b, w, l

def flatten(name, pre='', con=None):
    con = con or {}; c = CELLS[name]; out = []
    for col in c['cols']:
        sts = [Stack(st, pre, con) for st in col]; ms = [st['m'] for st in col]
        if max(ms) > 1: out += [[Stack(st, pre, con)] for st in col for _ in range(st['m'])]
        else: out.append(sts)
    for a, b, w, l in c['res']: out.append([Res(con.get(a, pre + a), con.get(b, pre + b), w, l)])
    for nm, ref, cc in c['insts']:
        sub = {p[0]: con.get(cc.get(p[0], p[0]), (pre + cc.get(p[0], p[0])) if cc.get(p[0], p[0]) not in (VDD, VSS) else cc.get(p[0], p[0])) for p in CELLS[ref]['pins']}
        out += flatten(ref, f'{pre}{nm}.', sub)
    return out

class Layout:
    def __init__(s, top):
        s.ly = kdb.Layout(); s.ly.dbu = 0.001; s.top = s.ly.create_cell(top); s.l = {k: s.ly.layer(*v) for k, v in LAY.items()}; s.n = 0
    def box(s, lay, x1, y1, x2, y2):
        s.top.shapes(s.l[lay]).insert(kdb.Box(*[int(round(v * 1000)) for v in (min(x1,x2), min(y1,y2), max(x1,x2), max(y1,y2))]))
    def sq(s, lay, x, y, w): s.box(lay, x - w/2, y - w/2, x + w/2, y + w/2)
    def via(s, x, y): s.sq('via', x, y, 1.5); s.sq('m1', x, y, 2.5); s.sq('m2', x, y, 2.5)
    def text(s, lay, x, y, t): s.top.shapes(s.l[lay]).insert(kdb.Text(t, kdb.Trans(int(x*1000), int(y*1000))))
    def contacts(s, x, y1, y2, pitch=2.2):
        n = int((y2 - y1 - 1.2) / pitch + 1e-6) + 1; st = pitch if n > 1 else 0; o = (y1 + y2) / 2 - st * (n - 1) / 2; o = round(o, 3)
        for i in range(n): s.sq('cont', x, o + i * st, 1.2)

def place(columns, wmax):
    """Greedy placement: every channel pin gets its own metal-2 column unless PMOS/NMOS pins of the same net line up exactly."""
    strips = []; cur = None
    def new(): return dict(items=[], front=dict(P=0.0, N=0.0), pins=[])
    def ok(p, net, x): return all((abs(x - x2) >= 3.95) or (net == n2 and abs(x - x2) < 1e-6) for n2, x2 in p)
    cur = new()
    for col in columns:
        if max(cur['front'].values()) > wmax: strips.append(cur); cur = new()
        for st in col:
            if st.t == 'R':
                x = cur['front']['N'] + 5; cur['items'].append((st, x, 0)); cur['pins'] += [(st.a, x - 2.5), (st.b, x + st.l + 2.5)]
                cur['front']['N'] = x + st.l + 5 + 7.5; continue
            best = None
            for flip in (0, 1):
                g, ends, pins, lo, hi, w = st.geom(flip); x = -(-(cur['front'][st.t] - lo) // 0.5) * 0.5
                while not all(ok(cur['pins'], n, x + dx) for n, dx in pins): x += 0.5
                if best is None or x + hi < best[0] - 1e-6: best = (x + hi, x, flip, pins)
            hi, x, flip, pins = best
            cur['items'].append((st, x, flip)); cur['pins'] += [(n, x + dx) for n, dx in pins]; cur['front'][st.t] = hi + 1.5
    strips.append(cur); return strips

def draw_mos(L, st, x, flip, yrail_edge, yb, ypin):
    """yb: diffusion edge next to the rail. d=+1 for NMOS (channel above), -1 for PMOS (channel below)."""
    d = 1 if st.t == 'N' else -1; Y = lambda v: yb + d * v; W = st.W
    g, ends, pins, lo, hi, w = st.geom(flip)
    L.box('diff', x - st.c - 1.3, Y(0), x + w + st.c + 1.3, Y(W))
    for i, net in enumerate(g):
        gx = x + 4.0 * i; h = st.L / 2
        L.box('poly', gx - h, Y(-1.0), gx + h, Y(W + 1.0)); L.box('poly', gx - min(h, 1.1), Y(W), gx + min(h, 1.1), Y(W + 3.0))
        L.box('poly', gx - 1.1, Y(W + 0.8), gx + 1.1, Y(W + 3.0)); L.sq('cont', gx, Y(W + GCON), 1.2)
        L.box('m1', gx - 1.0, Y(W + 0.9), gx + 1.0, ypin); L.via(gx, ypin)
    for net, cx, px, side in ends:
        c = x + cx; L.contacts(c, min(Y(0.7), Y(W - 0.7)), max(Y(0.7), Y(W - 0.7)))
        if px is None: L.box('m1', c - 1, yrail_edge - d * 1.0, c + 1, Y(W - 0.3))
        else:
            L.box('m1', c - 1, Y(0.3), c + 1, Y(W - 0.3)); p = x + px
            if abs(px - cx) < 1e-6: L.box('m1', c - 1, Y(0.3), c + 1, ypin)
            else:
                inner = p - side * 1.55; outer = p + side * 1.0
                L.box('m1', inner, Y(max(W - 2.6, 0.3)), outer, ypin)
            L.via(p, ypin)

def tracks(iv):
    """left-edge track assignment; iv: list of (x1, x2, net)"""
    tr = []; out = {}
    for x1, x2, net in sorted(iv):
        for k, e in enumerate(tr):
            if x1 - e >= 2 * VPAD + 1.25: tr[k] = x2; out[net] = k; break
        else: tr.append(x2); out[net] = len(tr) - 1
    return out, len(tr)

TVDD, TVSS = (-32.0, -22.0), (-18.0, -8.0)
def trunk_vias(L, rng, yc):
    xm = (rng[0] + rng[1]) / 2
    for dx in (-3, 0, 3):
        for dy in (-1.5, 1.5): L.sq('via', xm + dx, yc + dy, 1.5)

def build(top, groups, ports, wmax):
    L = Layout(top); strips = []
    for g in groups: strips += place(g[0], g[1] or wmax)
    use = {}
    for i, s in enumerate(strips):
        for n, _ in s['pins']: use.setdefault(n, set()).add(i)
    glob = [n for n in use if n not in (VDD, VSS) and (len(use[n]) > 1 or n in ports)]
    glob.sort(key=lambda n: (n == 'VCTRL', n)); XR = max(max(s['front'].values()) for s in strips)
    gx = {}; x = XR + 6
    for n in glob: x += 8 if n == 'VCTRL' else 4; gx[n] = round(x, 1)
    gy = {n: [] for n in glob}; y = 0.0; last_vdd = None; ysup = {VDD: [], VSS: []}
    for si, s in enumerate(strips):
        N = [i for i in s['items'] if i[0].t == 'N']; Pp = [i for i in s['items'] if i[0].t == 'P']; R = [i for i in s['items'] if i[0].t == 'R']
        xe = max(s['front'].values()); y0 = y
        # VSS rail with p+ substrate taps
        L.box('m1', TVSS[0], y0, xe, y0 + RAIL); L.box('diff', 0, y0 + 1.7, xe, y0 + 4.3)
        for l in ('boron', 'bnrev'): L.box(l, -0.7, y0 + 1.0, xe + 0.7, y0 + 5.0)
        k = 1.5
        while k < xe - 1.4: L.sq('cont', round(k, 1), y0 + 3, 1.2); k += 5
        trunk_vias(L, TVSS, y0 + 3); ysup[VSS].append(y0 + 3)
        yN = y0 + YN0; hN = max([i[0].W for i in N] + [i[0].w + 2 for i in R] + [0]); ypN = yN + hN + PINUP
        for st, x, f in N: draw_mos(L, st, x, f, y0 + RAIL, yN, ypN)
        for r, x, _ in R:
            ya = yN + 2; yb = ya + r.w; E = 5.0
            L.box('nwell', x - E, ya, x + r.l + E, yb); L.box('nwrev', x - E - 2, ya - 2, x + r.l + E + 2, yb + 2); L.box('res', x, ya, x + r.l, yb)
            for xa in (x - E, x + r.l):
                L.box('respin', xa, ya, xa + E, yb); xc = xa + 2.5
                L.box('diff', xc - 1.3, ya + 0.7, xc + 1.3, yb - 0.7); L.contacts(xc, ya + 1.4, yb - 1.4)
                L.box('m1', xc - 1, ya + 1.0, xc + 1, ypN); L.via(xc, ypN)
        # channel
        iv = {}
        for n, x in s['pins']: iv.setdefault(n, []).append(x)
        for n in list(iv):
            if n in gx: iv[n].append(gx[n])
            if n == VDD: iv[n].append(sum(TVDD) / 2)
            if n == VSS: iv[n].append(sum(TVSS) / 2)
        tk, nt = tracks([(min(v), max(v), n) for n, v in iv.items()])
        ty = lambda n: round(ypN + TP * (tk[n] + 1), 3)
        ypP = ypN + TP * (nt + 1)
        for n, v in iv.items():
            L.box('m1', min(v), ty(n) - 0.85, max(v), ty(n) + 0.85)
            for x in v: L.via(x, ty(n))
            if n in gx: gy[n].append(ty(n))
        hP = max([i[0].W for i in Pp] + [0]); ydP = ypP + PINUP + hP      # PMOS diffusion edge next to VDD rail
        pinrow = {}
        for st, x, f in s['items']:
            if st.t == 'R': pl = [(st.a, x - 2.5), (st.b, x + st.l + 2.5)]; yp = ypN
            else: pl = [(n, x + dx) for n, dx in st.geom(f)[2]]; yp = ypN if st.t == 'N' else ypP
            for n, px in pl: L.box('m2', px - 1, yp, px + 1, ty(n))
        if Pp:
            yr = ydP + 1.5
            for st, x, f in Pp: draw_mos(L, st, x, f, yr, ydP, ypP)
            L.box('m1', TVDD[0], yr, xe, yr + RAIL); L.box('diff', 0, yr + 1.7, xe, yr + 4.3)
            k = 1.5
            while k < xe - 1.4: L.sq('cont', round(k, 1), yr + 3, 1.2); k += 5
            trunk_vias(L, TVDD, yr + 3); ysup[VDD].append(yr + 3)
            lo = ydP - hP
            for l in ('boron', 'bnrev'): L.box(l, -2.0, lo - 0.7, xe + 1, ydP + 0.7)
            L.box('nwell', -5, lo - 3, xe + 4, yr + RAIL); L.box('nwrev', -7, lo - 5, xe + 6, yr + RAIL + 2)
            y = yr + RAIL + 3.0
        else: y = ypN + TP * nt + 1.25 + 1.5
        s['y'] = (y0, y)
    H = y
    L.box('m2', TVSS[0], 0, TVSS[1], H); L.box('m2', TVDD[0], 0, TVDD[1], H)
    L.text('m2l', sum(TVSS) / 2, 2, VSS); L.text('m2l', sum(TVDD) / 2, 2, VDD)
    for n in glob:
        yy = gy[n] + ([H] if n in ports else [])
        L.box('m2', gx[n] - 1, min(yy), gx[n] + 1, max(yy))
        if n in ports: L.sq('m2', gx[n], H - 1.25, 2.5); L.text('m2l', gx[n], H - 1.25, n)
    x2 = max(gx.values()) + 3
    L.box('bound', TVDD[0] - 1, -1, x2, H + 1)
    for t in range(L.ly.layers()): pass
    for li in L.ly.layer_indexes():                                   # merge abutting shapes
        r = kdb.Region(L.top.shapes(li)); r.merge(); tx = [t.text for t in L.top.shapes(li).each() if t.is_text()]
        L.top.shapes(li).clear(); L.top.shapes(li).insert(r); [L.top.shapes(li).insert(t) for t in tx]
    print(f'{top}: {len(strips)} strips, {x2 - TVDD[0]:.0f} x {H:.0f} um, globals {glob}')
    for s in strips: print('  strip y %.0f..%.0f width %.0f' % (*s['y'], max(s['front'].values())))
    return L

if __name__ == '__main__':
    os.makedirs(f'{ROOT}/layout', exist_ok=True)
    allc = flatten('pll_top')
    pick = lambda *p: [c for c in allc if c[0].t != 'R' and any(c[0].name.startswith(q) for q in p)]
    caps = [c for c in allc if c[0].t == 'N' and c[0].L > 20]; caps = sorted(caps, key=lambda c: c[0].gates[0] == 'VCTRL')
    res = [c for c in allc if c[0].t == 'R']
    W = float(os.environ.get('WMAX', 410))
    groups = [(caps, 428), (res, 1e9), (pick('xcp', 'xvco', 'xbuf'), W), (pick('xpfd'), W), (pick('xdiv'), W)]
    L = build('pll_top', groups, {'REF', 'IBIAS', 'CLKOUT', 'VCTRL', 'FB'}, W)
    L.ly.write(f'{ROOT}/layout/pll_top.gds')

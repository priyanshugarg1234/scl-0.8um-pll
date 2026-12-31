"""Draw wired circuit diagrams (images/circuits/*.png). Every transistor is checked against circuits.py. Needs matplotlib."""
import os
from collections import Counter
import matplotlib; matplotlib.use('Agg')
import matplotlib.pyplot as plt
from matplotlib.patches import Circle, Arc
from circuits import CELLS
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'images', 'circuits'); os.makedirs(OUT, exist_ok=True)
K, NET, SZ = '#1b2a2f', '#1f5fbf', '#6b7780'

class D:
    def __init__(s, w, h, title):
        s.f, s.a = plt.subplots(figsize=(w * .62, h * .62)); s.a.set(aspect='equal'); s.a.axis('off'); s.used = Counter(); s.title = title
    def w(s, *p, c=K, lw=1.6): s.a.plot([q[0] for q in p], [q[1] for q in p], color=c, lw=lw, solid_capstyle='round', solid_joinstyle='round')
    def dot(s, *p):
        for x, y in p: s.a.add_patch(Circle((x, y), .085, color=K, zorder=5))
    def t(s, x, y, txt, ha='center', c=NET, fs=11, b=True, va='center'): s.a.text(x, y, txt, ha=ha, va=va, color=c, fontsize=fs, fontweight='bold' if b else 'normal')
    def pin(s, x, y, txt, side='l'):
        s.a.add_patch(Circle((x, y), .1, fc='white', ec=K, lw=1.5, zorder=6)); s.t(x + (-.2 if side == 'l' else .2), y, txt, 'right' if side == 'l' else 'left')
    def rail(s, x1, x2, y, txt): s.w((x1, y), (x2, y), lw=2.6); s.t(x1 - .15, y, txt, 'right', K)
    def fet(s, x, y, t, name, W, L, nets, flip=False, m=1):
        """nets = (gate, top, bottom). Terminals: top (x,y+1), bottom (x,y-1), gate (x-1,y) or (x+1,y)"""
        k = 1 if flip else -1
        s.w((x, y + 1), (x, y + .45), (x + k * .42, y + .45)); s.w((x, y - 1), (x, y - .45), (x + k * .42, y - .45))
        s.w((x + k * .42, y + .62), (x + k * .42, y - .62), lw=2.6); s.w((x + k * .58, y + .45), (x + k * .58, y - .45), lw=2.2)
        if t == 'P': s.a.add_patch(Circle((x + k * .7, y), .1, fc='white', ec=K, lw=1.5, zorder=4)); s.w((x + k * .8, y), (x + k, y))
        else: s.w((x + k * .58, y), (x + k, y))
        ys = y + .45 if t == 'P' else y - .45            # source arrow
        a, b = ((x, ys), (x + k * .36, ys)) if t == 'P' else ((x + k * .4, ys), (x + k * .02, ys))
        s.a.annotate('', b, a, arrowprops=dict(arrowstyle='-|>', color=K, lw=1.2, shrinkA=0, shrinkB=0, mutation_scale=9))
        ha = 'left' if not flip else 'right'; tx = x + (.16 if not flip else -.16)
        s.t(tx, y + .16, name, ha, K, 9); s.t(tx, y - .2, f'{m}×{W:g}/{L:g}' if m > 1 else f'{W:g}/{L:g}', ha, SZ, 8.5, False)
        s.used[(t, W, L, m) + tuple(nets)] += 1
    def nand(s, x, y, n, name, h=None):
        h = h or max(1.2, .5 * n + .1); s.w((x, y + h/2), (x + .7, y + h/2), lw=1.8); s.w((x, y - h/2), (x + .7, y - h/2), lw=1.8); s.w((x, y - h/2), (x, y + h/2), lw=1.8)
        s.a.add_patch(Arc((x + .7, y), h, h, theta1=-90, theta2=90, color=K, lw=1.8)); r = x + .7 + h/2; s.a.add_patch(Circle((r + .1, y), .1, fc='white', ec=K, lw=1.5)); s.t(x + .55, y, name, c=SZ, fs=8.5, b=False)
        st = h / n; return [(x, y + h/2 - st * (i + .5)) for i in range(n)], (r + .2, y)
    def inv(s, x, y, name, k=1):
        s.w((x, y + .5), (x, y - .5), (x + .85, y), (x, y + .5), lw=1.8); s.a.add_patch(Circle((x + .95, y), .1, fc='white', ec=K, lw=1.5)); s.t(x + .28, y, name, c=SZ, fs=7.5, b=False); return (x, y), (x + 1.05, y)
    def save(s, f, cells=None):
        if cells:
            ref = Counter()
            for c in cells:
                for col in CELLS[c]['cols']:
                    for st in col:
                        for i, g in enumerate(st['gates']): ref[(st['t'], st['W'], st['L'], st['m'], g, st['nets'][i], st['nets'][i+1])] += 1
            assert ref == s.used, (f, 'only netlist', ref - s.used, 'only drawing', s.used - ref)
        s.a.set_title(s.title, fontsize=14, fontweight='bold', color=K, pad=16); s.a.autoscale_view(); s.a.margins(.03); s.f.savefig(f'{OUT}/{f}.png', dpi=170, bbox_inches='tight', facecolor='white'); plt.close(s.f); print(f, sum(s.used.values()), 'transistors', 'match circuits.py' if cells else '')

# ---------------------------------------------------------------- charge pump
d = D(17, 13, 'Charge pump'); y = [8.75, 6.25, 3.75, 1.25]
d.rail(.5, 13, 10.3, 'VDD'); d.rail(.5, 13, -.3, 'VSS')
d.fet(2, y[2], 'N', 'MN1', 6, 2, ('IBIAS', 'IBIAS', 'nr'), True); d.fet(2, y[3], 'N', 'MN2', 6, .8, ('VDD', 'nr', 'VSS'))
d.fet(6.6, y[0], 'P', 'MP1', 12, .8, ('VSS', 'VDD', 'pr1')); d.fet(6.6, y[1], 'P', 'MP2', 18, 2, ('pbias', 'pr1', 'pbias'), True)
d.fet(6.6, y[2], 'N', 'MN3', 6, 2, ('IBIAS', 'pbias', 'nr2')); d.fet(6.6, y[3], 'N', 'MN4', 6, .8, ('VDD', 'nr2', 'VSS'))
d.fet(11.4, y[0], 'P', 'MP3', 12, .8, ('UPB', 'VDD', 'psw')); d.fet(11.4, y[1], 'P', 'MP4', 18, 2, ('pbias', 'psw', 'CPOUT'))
d.fet(11.4, y[2], 'N', 'MN5', 6, 2, ('IBIAS', 'CPOUT', 'nsw')); d.fet(11.4, y[3], 'N', 'MN6', 6, .8, ('DN', 'nsw', 'VSS'))
for x in (6.6, 11.4): d.w((x, 9.75), (x, 10.3)); d.w((x, .25), (x, -.3)); [d.w((x, a - 1), (x, b + 1)) for a, b in zip(y, y[1:])]; d.dot((x, 10.3), (x, -.3))
d.w((2, 2.75), (2, 2.25)); d.w((2, .25), (2, -.3)); d.dot((2, -.3)); d.w((2, 4.75), (2, 6.6)); d.pin(2, 6.7, ''); d.t(2, 7.1, 'IBIAS (10 µA in)')
d.w((3, 3.75), (3, 5.1), (2, 5.1)); d.dot((2, 5.1)); d.w((3, 3.75), (5.6, 3.75)); d.dot((3, 3.75)); d.w((4.8, 3.75), (4.8, 2.5), (9.6, 2.5), (9.6, 3.75), (10.4, 3.75)); d.dot((4.8, 3.75))
d.w((7.6, 6.25), (7.6, 5), (6.6, 5)); d.dot((6.6, 5), (7.6, 6.25)); d.w((7.6, 6.25), (10.4, 6.25)); d.t(9, 6.5, 'pbias')
for x in (1, 5.6): d.t(x - .1, 1.25, 'VDD', 'right')
d.t(5.5, 8.75, 'VSS', 'right'); d.w((9.7, 8.75), (10.4, 8.75)); d.pin(9.6, 8.75, 'UPB'); d.w((9.7, 1.25), (10.4, 1.25)); d.pin(9.6, 1.25, 'DN'); d.w((11.4, 5), (13.4, 5)); d.dot((11.4, 5)); d.pin(13.5, 5, 'CPOUT (VCTRL)', 'r')
d.t(3.9, -1.0, 'Bias branch', c=SZ, fs=10, b=False); d.t(11.4, -1.0, 'Output branch', c=SZ, fs=10, b=False); d.save('charge_pump', ['charge_pump'])

# ---------------------------------------------------------------- VCO
d = D(27, 14, '5-stage current-starved ring VCO'); P0 = 3.6; xs = [1.6] + [5.2 + P0 * i for i in range(5)]
d.rail(.3, 21, 10.3, 'VDD'); d.rail(.3, 21, -.3, 'VSS')
d.fet(xs[0], 8.75, 'P', 'MPB', 10, 3, ('vbp', 'VDD', 'vbp'), True); d.fet(xs[0], 1.25, 'N', 'MNB', 4, 3, ('VCTRL', 'vbp', 'VSS'))
d.w((xs[0], 9.75), (xs[0], 10.3)); d.w((xs[0], .25), (xs[0], -.3)); d.dot((xs[0], 10.3), (xs[0], -.3)); d.w((xs[0], 7.75), (xs[0], 2.25))
d.w((xs[0] + 1, 8.75), (xs[0] + 1, 7.5), (xs[0], 7.5)); d.dot((xs[0], 7.5), (xs[0] + 1, 7.5)); d.w((xs[0] + 1, 7.5), (xs[5] - 1, 7.5)); d.t(3.4, 7.75, 'vbp')
d.pin(-.4, 2.5, 'VCTRL'); d.w((-.3, 2.5), (xs[5] - 1, 2.5)); d.w((xs[0] - 1, 2.5), (xs[0] - 1, 1.25)); d.dot((xs[0] - 1, 2.5))
for i, x in enumerate(xs[1:], 1):
    for yy, t, W, L, n in ((8.75, 'P', 10, 3, ('VBP', 'VDD', 'sp')), (6.25, 'P', 12, .8, ('A', 'sp', 'Y')), (3.75, 'N', 6, .8, ('A', 'Y', 'sn')), (1.25, 'N', 4, 3, ('VCTRL', 'sn', 'VSS'))): d.fet(x, yy, t, '', W, L, n)
    d.w((x, 9.75), (x, 10.3)); d.w((x, .25), (x, -.3)); d.dot((x, 10.3), (x, -.3), (x, 5), (x - 1, 5)); [d.w((x, a - 1), (x, a - 1.5)) for a in (8.75, 6.25, 3.75)]
    d.w((x - 1, 8.75), (x - 1, 7.5)); d.w((x - 1, 1.25), (x - 1, 2.5)); d.w((x - 1, 6.25), (x - 1, 3.75))
    if i < 5: d.dot((x - 1, 7.5), (x - 1, 2.5)); d.w((x, 5), (x + P0 - 1, 5)); d.t(x + 1.4, 5.25, f'o{i}')
    d.t(x - .1, -.85, f'Stage {i}', c=SZ, fs=10, b=False)
x5, x1 = xs[5], xs[1]; d.w((x5, 5), (x5 + 2.0, 5)); d.dot((x5 + 1.3, 5)); d.t(x5 + .7, 5.25, 'o5'); d.w((x5 + 1.3, 5), (x5 + 1.3, -1.5), (x1 - 1.7, -1.5), (x1 - 1.7, 5), (x1 - 1, 5))
a, b = d.inv(x5 + 2.0, 5, 'x1'); a2, b2 = d.inv(b[0] + .5, 5, 'x4'); d.w(b, a2); d.w(b2, (b2[0] + .5, 5)); d.pin(b2[0] + .6, 5, 'CLK', 'r')
one = d.used.copy(); d.used = Counter({k: (v if k[4] == 'vbp' or k[5] == 'vbp' else v // 5) for k, v in one.items()}); d.save('vco', ['vco', 'vco_stage'])

# ---------------------------------------------------------------- loop filter
d = D(14, 9, 'Loop filter'); d.pin(-.2, 6, 'VCTRL'); d.w((-.1, 6), (7, 6)); d.rail(-.5, 10.2, 0, 'VSS')
yy = 6
for i in range(4): d.w((7, yy), (7, yy - .02)); d.w((7, yy), *[(7 + (.2 if j % 2 else -.2), yy - .07 - .085 * j) for j in range(6)], (7, yy - .62)); d.t(7.4, yy - .3, f'R{i+1}  8 kΩ', 'left', K, 9); yy -= .72; d.w((7, yy + .1), (7, yy))
d.fet(4, 1.6, 'N', '', 27, 27, ('VCTRL', 'VSS', 'VSS'), m=3); d.fet(8, 1.6, 'N', '', 27, 27, ('vz', 'VSS', 'VSS'), m=48)
for x, n, c in ((4, 'C2 ≈ 4 pF', 0), (8, 'C1 ≈ 66 pF', 0)): d.w((x, 2.6), (x + 1.7, 2.6), (x + 1.7, 0)); d.w((x, .6), (x, 0)); d.dot((x, 0), (x + 1.7, 0)); d.t(x + .16, 2.2, n, 'left', K, 9.5)
d.w((3, 1.6), (3, 6)); d.dot((3, 6)); d.w((7, yy), (7, 1.6)); d.t(6.8, 2.5, 'vz', 'right'); d.t(4.5, -.7, 'R: n-well resistors, 32 kΩ in total.   C1, C2: NMOS gate capacitors (source and drain at VSS)', c=SZ, fs=9.5, b=False); d.save('loop_filter', ['loop_filter'])

# ---------------------------------------------------------------- toggle flip-flop
d = D(33, 14, 'Toggle flip-flop (divide by 2), three in series make the ÷8 divider'); S = 3.3
cols = [('inv', 'CK', 'cb'), ('inv', 'cb', 'c'), ('c2', ('QB', 'c', 'cb', 'QB'), 'm', ('m_p1', 'm_n1')), ('inv', 'm', 'mb'), ('c2', ('mb', 'cb', 'c', 'mb'), 'm', ('mfp', 'mfn')), ('c2', ('mb', 'cb', 'c', 'mb'), 's', ('s_p1', 's_n1')), ('inv', 's', 'Q'), ('c2', ('Q', 'c', 'cb', 'Q'), 's', ('sfp', 'sfn')), ('inv', 'Q', 'QB')]
d.rail(.2, S * 8 + 3.2, 10.3, 'VDD'); d.rail(.2, S * 8 + 3.2, -.3, 'VSS')
cap = ['Clock inverters', None, 'Master input', 'Master inverter', 'Master hold', 'Slave input', 'Slave inverter', 'Slave hold', 'Feedback inverter']
for i, c in enumerate(cols):
    x = 1.8 + S * i; o = c[2]
    if c[0] == 'inv':
        d.fet(x, 6.25, 'P', '', 9, .8, (c[1], 'VDD', o)); d.fet(x, 3.75, 'N', '', 4.5, .8, (c[1], o, 'VSS')); d.w((x, 7.25), (x, 10.3)); d.w((x, 2.75), (x, -.3)); d.w((x - 1, 6.25), (x - 1, 3.75)); d.dot((x - 1, 5)); d.w((x - 1, 5), (x - 1.25, 5)); d.t(x - 1.32, 5, c[1], 'right')
    else:
        g = c[1]; pi, ni = c[3]
        for yy, t, gg, a, b in ((8.75, 'P', g[0], 'VDD', pi), (6.25, 'P', g[1], pi, o), (3.75, 'N', g[2], o, ni), (1.25, 'N', g[3], ni, 'VSS')): d.fet(x, yy, t, '', 9 if t == 'P' else 4.5, .8, (gg, a, b)); d.t(x - 1.08, yy, gg, 'right')
        d.w((x, 9.75), (x, 10.3)); d.w((x, .25), (x, -.3)); [d.w((x, a - 1), (x, a - 1.5)) for a in (8.75, 6.25, 3.75)]
    d.w((x, 5.25), (x, 4.75)); d.dot((x, 5), (x, 10.3), (x, -.3)); d.w((x, 5), (x + .45, 5)); d.t(x + .52, 5, o, 'left')
    if cap[i]: d.t(x + (S / 2 if i == 0 else 0), -.9, cap[i], c=SZ, fs=9.5, b=False)
d.t(14, -1.7, 'Nets with the same name are connected.  CK: clock in,  Q: output,  PMOS 9/0.8 µm, NMOS 4.5/0.8 µm', c=SZ, fs=10, b=False); d.save('toggle_flip_flop', ['tff'])

# ---------------------------------------------------------------- NAND gates
d = D(30, 13, 'NAND gates used in the phase-frequency detector'); x0 = 0
for n, W, cname in ((2, 7, 'nand2'), (3, 10, 'nand3'), (4, 12, 'nand4')):
    H = 2.3; top = 2.3 * n + 1.6; px = [x0 + 1.6 + 2.5 * i for i in range(n)]; L = 'ABCD'; yo = top - .3
    for i, x in enumerate(px): d.fet(x, top + 1, 'P', '', 9, .8, (L[i], 'VDD', 'Y')); d.t(x - 1.08, top + 1, L[i], 'right'); d.w((x, top), (x, yo)); d.dot((x, top + 2.0), (x, yo))
    d.rail(x0 + .9, px[-1] + .6, top + 2.0, 'VDD'); d.w((px[0], yo), (px[-1] + 1.1, yo)); d.pin(px[-1] + 1.2, yo, 'Y', 'r')
    nn = ['Y'] + [f'Y_n{i}' for i in range(1, n)] + ['VSS']; x = px[0]
    for i in range(n): yy = yo - 1.3 - H * i; d.fet(x, yy, 'N', '', W, .8, (L[i], nn[i], nn[i+1])); d.t(x - 1.08, yy, L[i], 'right'); d.w((x, yy + 1), (x, yy + 1.3))
    d.w((x, yy - 1), (x, yy - 1.3)); d.rail(x - .7, x + .9, yy - 1.3, 'VSS'); d.dot((x, yy - 1.3)); d.t((px[0] + px[-1]) / 2, top + 2.7, f'NAND{n}', c=K, fs=12); x0 = px[-1] + 4.2
d.save('nand_gates', ['nand2', 'nand3', 'nand4'])

# ---------------------------------------------------------------- PFD, gate level
d = D(27, 17, 'Phase-frequency detector (falling-edge triggered)'); C = Counter()
def half(y, k, ref, out, n):          # k=+1 upper half, -1 lower half
    a, s, sb = f'a{n}', f's{n}', f's{n}b'
    i1, o1 = d.nand(2, y, 2, 'NAND2'); i2, o2 = d.nand(7, y - k * 2.2, 2, 'NAND2'); i3, o3 = d.nand(7, y - k * 4.6, 2, 'NAND2'); i4, o4 = d.nand(12, y, 3, 'NAND3')
    r, f = (i1[0], i1[1]) if k > 0 else (i1[1], i1[0]); d.w((.4, r[1]), r); d.pin(.3, r[1], ref); d.w((1.4, f[1]), f); d.t(1.3, f[1], out, 'right')
    A = i4[0] if k > 0 else i4[2]; d.w(o1, (4.6, y), (4.6, A[1]), A); d.dot((5.3, A[1])); d.t(4.9, A[1] + .28, a)
    p, q = (i2[0], i2[1]) if k > 0 else (i2[1], i2[0]); d.w((5.3, A[1]), (5.3, p[1]), p)
    d.w(o2, (9.8, o2[1]), (9.8, i4[1][1]), i4[1]); d.t(10.1, i4[1][1] + .28, s); d.dot((9.3, o2[1]))
    m = y - k * 3.25; m2 = y - k * 3.6; u, v = (i3[0], i3[1]) if k > 0 else (i3[1], i3[0])
    d.w((9.3, o2[1]), (9.3, m), (6.2, m2), (6.2, u[1]), u); d.w(o3, (9.0, o3[1]), (9.0, m2), (6.5, m), (6.5, q[1]), q); d.t(9.2, o3[1], sb, 'left')
    d.w((6.0, v[1]), v); d.t(5.9, v[1], 'rst', 'right'); R = i4[2] if k > 0 else i4[0]; d.w((11.4, R[1]), R); d.t(11.3, R[1], 'rst', 'right')
    return o4
u = half(8, 1, 'REF', 'UPB', 1); l = half(-8, -1, 'FB', 'DNB', 2)
d.w(u, (16.2, u[1])); d.pin(16.3, u[1], 'UPB', 'r'); a, b = d.inv(15.2, l[1], 'x1'); d.w(l, a); d.t(14.3, l[1] + .28, 'DNB'); d.w(b, (17, l[1])); d.pin(17.1, l[1], 'DN', 'r')
i5, o5 = d.nand(12, 0, 4, 'NAND4'); [(d.w((11.4, q[1]), q), d.t(11.3, q[1], n, 'right')) for q, n in zip(i5, ('a1', 's1', 's2', 'a2'))]
a, b = d.inv(15.2, 0, 'x1'); d.w(o5, a); a2, b2 = d.inv(17, 0, 'x1'); d.w(b, a2); d.w(b2, (18.8, 0)); d.t(18.9, 0, 'rst', 'left'); d.t(16.6, -.95, 'reset delay', c=SZ, fs=10, b=False)
d.t(9.5, -10, 'Nets with the same name are connected.', c=SZ, fs=10, b=False)
want = Counter(v[1] for v in CELLS['pfd']['insts']); assert want == Counter(nand2=6, nand3=2, nand4=1, inv1=3); d.save('pfd')

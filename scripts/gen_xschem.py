"""Write Xschem .sch/.sym files from circuits.py, using the SCL PDK symbols."""
import os
from circuits import CELLS
OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'xschem')
HDR = 'v {xschem version=3.4.4 file_version=1.2\n}\nG {}\nK {}\nV {}\nS {}\nE {}\n'
fmt = lambda x: f'{x:g}u'
MOS = '''W=%s
L=%s
nf=1
mult=%d
ad=%s
pd=%s
as=%s
ps=%s
nrd=%s nrs=%s
sa=0 sb=0 sd=0
model=%s
spiceprefix=M'''

def geo(W):
    # PDK symbol formulas for nf=1 (drain/source length 3.1 um), evaluated numerically
    a, p, r = f'{3.1*W:g}p', f'{2*(W+3.1):g}u', f'{1.8/W:.4g}'
    return a, p, a, p, r, r

class Sch:
    def __init__(s): s.c, s.w, s.n = [], [], 0
    def lab(s, x, y, net, right=True):
        s.n += 1
        s.c.append(f'C {{lab_pin.sym}} {x} {y} {0 if not right else 2} 0 {{name=l{s.n} sig_type=std_logic lab={net}}}')
    def wire(s, x1, y1, x2, y2, net): s.w.append(f'N {x1} {y1} {x2} {y2} {{lab={net}}}')

def sym(cell):
    L = [p for p in cell['pins'] if p[2] == 'L']; R = [p for p in cell['pins'] if p[2] == 'R']
    h = max(len(L), len(R), 1) * 20 + 10; w = 80
    pos = {}
    for lst, x in ((L, -w - 20), (R, w + 20)):
        for i, p in enumerate(lst): pos[p[0]] = (x, int((i - (len(lst) - 1) / 2) * 40))
    pos['VDD'] = (0, -h - 20); pos['VSS'] = (0, h + 20)
    out = ['v {xschem version=3.4.4 file_version=1.2\n}', 'G {}', 'K {type=subcircuit\nformat="@name @pinlist @symname"\ntemplate="name=x1"\n}', 'V {}', 'S {}', 'E {}']
    for a in ((-w, -h, w, -h), (-w, h, w, h), (-w, -h, -w, h), (w, -h, w, h)): out.append('L 4 %d %d %d %d {}' % a)
    dirs = {'i': 'in', 'o': 'out', 'io': 'inout'}
    for n, d, side in cell['pins']:
        x, y = pos[n]
        out.append(f'B 5 {x-2.5} {y-2.5} {x+2.5} {y+2.5} {{name={n} dir={dirs[d]}}}')
        if side == 'L': out += [f'L 4 {x} {y} {-w} {y} {{}}', f'T {{{n}}} {-w+5} {y-6} 0 0 0.2 0.2 {{}}']
        elif side == 'R': out += [f'L 4 {w} {y} {x} {y} {{}}', f'T {{{n}}} {w-5} {y-6} 0 1 0.2 0.2 {{}}']
        else:
            e = -h if side == 'T' else h
            out += [f'L 4 {x} {y} {x} {e} {{}}', f'T {{{n}}} 5 {e+4 if side=="T" else e-14} 0 0 0.15 0.15 {{}}']
    out += [f'T {{@symname}} 0 -8 0 0 0.22 0.22 {{hcenter=true}}', f'T {{@name}} {-w} {-h-14} 0 0 0.2 0.2 {{}}']
    return '\n'.join(out) + '\n', pos, h

def gen(cell):
    s = Sch(); k = {'P': 0, 'N': 0}
    for i, (n, d, side) in enumerate(cell['pins']):
        s.c.append(f'C {{{ {"i":"ipin","o":"opin","io":"iopin"}[d]}.sym}} -200 {-300 + 30*i} 0 0 {{name=p{i} lab={n}}}')
    for ci, col in enumerate(cell['cols']):
        x0 = ci * 260; y = -300
        for st in col:
            for gi, g in enumerate(st['gates']):
                a, b = st['nets'][gi], st['nets'][gi + 1]
                k[st['t']] += 1; nm = f"M{st['t']}{k[st['t']]}"
                s.c.append(f"C {{{'pmos4_p_cp8d' if st['t']=='P' else 'nmos4_n_cp8d'}.sym}} {x0} {y} 0 0 {{name={nm}\n" + MOS % ((fmt(st['W']), fmt(st['L']), st['m']) + geo(st['W']) + (st['t'].lower(),)) + '\n}')
                s.wire(x0 - 50, y, x0 - 20, y, g); s.lab(x0 - 50, y, g, False)
                bulk = 'VDD' if st['t'] == 'P' else 'VSS'
                s.wire(x0 + 20, y, x0 + 110, y, bulk); s.lab(x0 + 110, y, bulk)
                s.wire(x0 + 20, y - 50, x0 + 20, y - 30, a); s.wire(x0 + 20, y + 30, x0 + 20, y + 50, b)
                s.lab(x0 + 20, y - 50, a)
                last = (x0 + 20, y + 50, b)
                y += 100
        s.lab(*last)
    x0 = len(cell['cols']) * 260
    for i, (a, b, w, l) in enumerate(cell['res']):
        y = -300 + i * 100
        s.c.append(f'C {{res2_rnw_cp8d.sym}} {x0} {y} 0 0 {{name=R{i+1}\nW={fmt(w)}\nL={fmt(l)}\nmodel=RNW\nmult=1\nspiceprefix=X}}')
        s.wire(x0, y - 50, x0, y - 30, a); s.wire(x0, y + 30, x0, y + 50, b); s.lab(x0, y - 50, a)
        if i == len(cell['res']) - 1: s.lab(x0, y + 50, b)
    for i, (nm, ref, con) in enumerate(cell['insts']):
        _, pos, h = sym(CELLS[ref]); x = x0 + 60 + (i % 4) * 420; y = -200 + (i // 4) * 300
        s.c.append(f'C {{{ref}.sym}} {x} {y} 0 0 {{name={nm}}}')
        for n, d, side in CELLS[ref]['pins']:
            px, py = pos[n]; net = con.get(n, n)
            dx, dy = {'L': (-30, 0), 'R': (30, 0), 'T': (0, -20), 'B': (0, 20)}[side]
            s.wire(x + px, y + py, x + px + dx, y + py + dy, net); s.lab(x + px + dx, y + py + dy, net, side != 'L')
    s.c.append(f'T {{{cell["doc"]}}} -200 -480 0 0 0.4 0.4 {{}}')
    return HDR + '\n'.join(s.w + s.c) + '\n'

if __name__ == '__main__':
    os.makedirs(OUT, exist_ok=True)
    for n, c in CELLS.items():
        open(f'{OUT}/{n}.sch', 'w').write(gen(c)); open(f'{OUT}/{n}.sym', 'w').write(sym(c)[0])
    open(f'{OUT}/xschemrc', 'w').write('''# start xschem from this folder with PDK_ROOT and PDK set
set PDK_ROOT $env(PDK_ROOT)
set PDK $env(PDK)
set XSCHEM_LIBRARY_PATH {}
append XSCHEM_LIBRARY_PATH :${XSCHEM_SHAREDIR}/xschem_library/devices
append XSCHEM_LIBRARY_PATH :${PDK_ROOT}/${PDK}/libs.tech/xschem/scl_pcell
append XSCHEM_LIBRARY_PATH :[file dirname [file normalize [info script]]]
set netlist_dir [file dirname [file normalize [info script]]]/../sim
''')

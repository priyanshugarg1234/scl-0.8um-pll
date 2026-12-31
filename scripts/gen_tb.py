"""Xschem testbench schematics: open, press Netlist, then Simulate (interactive ngspice, no Python needed)."""
import os
X = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'xschem')
H = 'v {xschem version=3.4.4 file_version=1.2\n}\nG {}\nK {}\nV {}\nS {}\nE {}\n'
class S:
    def __init__(s): s.w, s.c, s.n = [], [], 0
    def lab(s, x, y, t, r=0): s.n += 1; s.c.append(f'C {{lab_pin.sym}} {x} {y} {r} 0 {{name=l{s.n} sig_type=std_logic lab={t}}}')
    def wire(s, a, b, c, d, t): s.w.append(f'N {a} {b} {c} {d} {{lab={t}}}')
    def src(s, kind, name, x, val, top, bot):
        s.c.append(f'C {{{kind}.sym}} {x} 0 0 0 {{name={name} value="{val}"}}')
        s.wire(x, -60, x, -30, top); s.wire(x, 30, x, 60, bot); s.lab(x, -60, top)
        if bot == 'GND': s.c.append(f'C {{gnd.sym}} {x} 60 0 0 {{name=g{x} lab=GND}}')
        else: s.lab(x, 60, bot)
    def code(s, x, y, t): s.c.append(f'C {{code_shown.sym}} {x} {y} 0 0 {{name=SIM only_toplevel=false value="{t}"}}')
    def title(s, t): s.c.append(f'T {{{t}}} -100 -420 0 0 0.5 0.5 {{}}')
    def save(s, f): open(f'{X}/{f}.sch', 'w').write(H + '\n'.join(s.w + s.c) + '\n')
def dut(s, sym, x, y, pins):
    s.c.append(f'C {{{sym}.sym}} {x} {y} 0 0 {{name=x1}}')
    for (px, py), (dx, dy), net in pins: s.wire(x+px, y+py, x+px+dx, y+py+dy, net); s.lab(x+px+dx, y+py+dy, net, 2 if dx > 0 or dy else 0)
from gen_xschem import sym
from circuits import CELLS
def pins(cell, con):
    pos = sym(CELLS[cell])[1]; d = dict(L=(-30, 0), R=(30, 0), T=(0, -20), B=(0, 20))
    return [(pos[n], d[side], con.get(n, n)) for n, _, side in CELLS[cell]['pins']]
s = S(); s.title('PLL closed-loop testbench: 5 MHz REF, 40 MHz CLKOUT')
s.src('vsource', 'Vdd', 0, 'pwl 0 0 100n 5', 'VDD', 'GND'); s.src('vsource', 'Vss', 160, '0', 'VSS', 'GND')
s.src('vsource', 'Vref', 320, 'pulse(0 5 300n 2n 2n 98n 200n)', 'REF', 'GND'); s.src('isource', 'Ib', 480, 'pwl 0 0 200n 10u', 'VDD', 'IBIAS'); s.src('capa', 'CL', 640, '200f', 'CLKOUT', 'GND')
dut(s, 'pll_top', 320, -240, pins('pll_top', {}))
s.code(820, -380, '''.lib work/models.lib NOM
.options reltol=2e-3
.save v(ref) v(fb) v(vctrl) v(clkout) i(vdd)
.tran 0.5n 30u uic
.control
run
meas tran vctrl_lock avg v(vctrl) from=28u to=30u
meas tran idd avg i(vdd) from=28u to=30u
meas tran tfb trig v(fb) val=2.5 rise=1 td=25u targ v(fb) val=2.5 rise=11 td=25u
let fout_MHz = 80/tfb/1e6
print fout_MHz
plot v(vctrl)
plot v(ref) v(fb)+6 v(clkout)+12 xlimit 29u 30u
.endc'''); s.save('tb_pll')
s = S(); s.title('VCO testbench'); s.src('vsource', 'Vdd', 0, 'pwl 0 0 5n 5', 'VDD', 'GND'); s.src('vsource', 'Vss', 160, '0', 'VSS', 'GND'); s.src('vsource', 'Vc', 320, '2.5', 'VCTRL', 'GND'); s.src('capa', 'CL', 480, '100f', 'CLK', 'GND')
dut(s, 'vco', 240, -220, pins('vco', {}))
s.code(700, -380, '''.lib work/models.lib NOM
.options reltol=2e-3
.ic v(x1.o1)=0 v(x1.o3)=0
.tran 0.2n 300n uic
.control
run
meas tran t1 when v(clk)=2.5 rise=2
meas tran t2 when v(clk)=2.5 rise=5
let f_MHz = 3/(t2-t1)/1e6
print f_MHz
plot v(clk) v(x1.o1)+6
.endc'''); s.save('tb_vco')

"""Transistor-level description of the PLL. Single source for the Xschem schematics and the layout generator.

A cell is a list of columns. A column is a list of stacks drawn top to bottom.
Stack = dict(t='P'|'N', W, L, gates, nets) : series transistors; nets are the nodes from top to bottom (len(gates)+1).
"""
VDD, VSS = 'VDD', 'VSS'
_LP = 0.8

def P(W, gates, top, bot, L=_LP, mid=None):
    g = gates.split()
    mid = mid or [f'{bot}_p{i}' for i in range(1, len(g))]
    return dict(t='P', W=W, L=L, gates=g, nets=[top] + mid + [bot], m=1)

def N(W, gates, top, bot, L=_LP, mid=None, m=1):
    g = gates.split()
    mid = mid or [f'{top}_n{i}' for i in range(1, len(g))]
    return dict(t='N', W=W, L=L, gates=g, nets=[top] + mid + [bot], m=m)

CELLS = {}
def cell(name, pins, cols=(), insts=(), res=(), doc=''):
    CELLS[name] = dict(name=name, pins=pins, cols=list(cols), insts=list(insts), res=list(res), doc=doc)

# pins: (name, dir, side)
PW = [('VDD', 'io', 'T'), ('VSS', 'io', 'B')]
def I(*n): return [(x, 'i', 'L') for x in n]
def O(*n): return [(x, 'o', 'R') for x in n]

def inv(name, wp, wn, doc='Inverter'):
    cell(name, I('A') + O('Y') + PW, [[P(wp, 'A', VDD, 'Y'), N(wn, 'A', 'Y', VSS)]], doc=doc)
inv('inv1', 9, 4.5, 'Inverter x1'); inv('inv4', 24, 12, 'Inverter x4')

cell('nand2', I('A', 'B') + O('Y') + PW,
     [[P(9, 'A', VDD, 'Y'), N(7, 'A B', 'Y', VSS)], [P(9, 'B', VDD, 'Y')]], doc='2-input NAND')
cell('nand3', I('A', 'B', 'C') + O('Y') + PW,
     [[P(9, 'A', VDD, 'Y'), N(10, 'A B C', 'Y', VSS)], [P(9, 'B', VDD, 'Y')], [P(9, 'C', VDD, 'Y')]], doc='3-input NAND')
cell('nand4', I('A', 'B', 'C', 'D') + O('Y') + PW,
     [[P(9, 'A', VDD, 'Y'), N(12, 'A B C D', 'Y', VSS)], [P(9, 'B', VDD, 'Y')], [P(9, 'C', VDD, 'Y')], [P(9, 'D', VDD, 'Y')]],
     doc='4-input NAND')

cell('pfd', I('REF', 'FB') + O('UPB', 'DN') + PW, insts=[
    ('xa1', 'nand2', dict(A='REF', B='UPB', Y='a1')),
    ('xs1', 'nand2', dict(A='a1', B='s1b', Y='s1')),
    ('xr1', 'nand2', dict(A='s1', B='rst', Y='s1b')),
    ('xu', 'nand3', dict(A='a1', B='s1', C='rst', Y='UPB')),
    ('xrst', 'nand4', dict(A='a1', B='s1', C='s2', D='a2', Y='rst0')),
    ('xd1', 'inv1', dict(A='rst0', Y='rst1')),
    ('xd2', 'inv1', dict(A='rst1', Y='rst')),
    ('xa2', 'nand2', dict(A='FB', B='DNB', Y='a2')),
    ('xs2', 'nand2', dict(A='a2', B='s2b', Y='s2')),
    ('xr2', 'nand2', dict(A='s2', B='rst', Y='s2b')),
    ('xdn', 'nand3', dict(A='a2', B='s2', C='rst', Y='DNB')),
    ('xinv', 'inv1', dict(A='DNB', Y='DN')),
], doc='Phase-frequency detector (falling-edge, 9-gate NAND type). UPB active low, DN active high.')

LC = 2.0
cell('charge_pump', I('UPB', 'DN', 'IBIAS') + O('CPOUT') + PW, [
    [N(6, 'IBIAS', 'IBIAS', 'nr', L=LC), N(6, 'VDD', 'nr', VSS)],
    [P(12, 'VSS', VDD, 'pr1'), P(18, 'pbias', 'pr1', 'pbias', L=LC), N(6, 'IBIAS', 'pbias', 'nr2', L=LC), N(6, 'VDD', 'nr2', VSS)],
    [P(12, 'UPB', VDD, 'psw'), P(18, 'pbias', 'psw', 'CPOUT', L=LC), N(6, 'IBIAS', 'CPOUT', 'nsw', L=LC), N(6, 'DN', 'nsw', VSS)],
], doc='Source-switched charge pump. Icp = I(IBIAS) = 10 uA, 1:1 mirrors with dummy switches.')

RSEG, RSEGS = 80.0, 4
def loop_filter(mc1, mc2):
    n = ['VCTRL'] + [f'r{i}' for i in range(1, RSEGS)] + ['vz']
    cell('loop_filter', [('VCTRL', 'io', 'L'), ('VSS', 'io', 'B')],
         [[N(27, 'vz', VSS, VSS, L=27, m=mc1)], [N(27, 'VCTRL', VSS, VSS, L=27, m=mc2)]],
         res=[(n[i], n[i + 1], 10.0, RSEG) for i in range(RSEGS)],
         doc='Second-order loop filter. RNW n-well resistor in series with NMOS-gate capacitor C1; C2 in parallel.')
loop_filter(48, 3)

WSN, WSP, LS = 4.0, 10.0, 3.0
cell('vco_stage', I('A', 'VCTRL', 'VBP') + O('Y') + PW, [
    [P(WSP, 'VBP', VDD, 'sp', L=LS), P(12, 'A', 'sp', 'Y'), N(6, 'A', 'Y', 'sn'), N(WSN, 'VCTRL', 'sn', VSS, L=LS)]],
    doc='Current-starved inverter')
cell('vco', I('VCTRL') + O('CLK') + PW,
     [[P(WSP, 'vbp', VDD, 'vbp', L=LS), N(WSN, 'VCTRL', 'vbp', VSS, L=LS)]],
     insts=[(f'x{i}', 'vco_stage', dict(A=f'o{(i - 2) % 5 + 1}', Y=f'o{i}', VCTRL='VCTRL', VBP='vbp')) for i in range(1, 6)]
     + [('xb1', 'inv1', dict(A='o5', Y='b1')), ('xb2', 'inv4', dict(A='b1', Y='CLK'))],
     doc='5-stage current-starved ring oscillator with buffer')

def c2(d, y, pg, ng, wp=9, wn=4.5): return [P(wp, f'{d} {pg}', VDD, y), N(wn, f'{ng} {d}', y, VSS)]
def iv(a, y, wp=9, wn=4.5): return [P(wp, a, VDD, y), N(wn, a, y, VSS)]
cell('tff', I('CK') + O('Q', 'QB') + PW, [
    iv('CK', 'cb'), iv('cb', 'c'),
    c2('QB', 'm', 'c', 'cb'), iv('m', 'mb'), 
    [P(9, 'mb cb', VDD, 'm', mid=['mfp']), N(4.5, 'c mb', 'm', VSS, mid=['mfn'])],
    [P(9, 'mb cb', VDD, 's'), N(4.5, 'c mb', 's', VSS)], iv('s', 'Q'),
    [P(9, 'Q c', VDD, 's', mid=['sfp']), N(4.5, 'cb Q', 's', VSS, mid=['sfn'])], iv('Q', 'QB'),
], doc='Static C2MOS master-slave toggle flip-flop (divide by 2)')
cell('div8', I('CLK') + O('FB') + PW, insts=[
    ('x1', 'tff', dict(CK='CLK', Q='q1', QB='q1b')),
    ('x2', 'tff', dict(CK='q1', Q='q2', QB='q2b')),
    ('x3', 'tff', dict(CK='q2', Q='FB', QB='q3b'))], doc='Divide-by-8 ripple counter')

cell('pll_top', I('REF', 'IBIAS') + O('CLKOUT') + [('VCTRL', 'io', 'R'), ('FB', 'o', 'R')] + PW, insts=[
    ('xpfd', 'pfd', dict(REF='REF', FB='FB', UPB='upb', DN='dn')),
    ('xcp', 'charge_pump', dict(UPB='upb', DN='dn', IBIAS='IBIAS', CPOUT='VCTRL')),
    ('xlf', 'loop_filter', dict(VCTRL='VCTRL')),
    ('xvco', 'vco', dict(VCTRL='VCTRL', CLK='clk')),
    ('xdiv', 'div8', dict(CLK='clk', FB='FB')),
    ('xbuf1', 'inv4', dict(A='clk', Y='ckb')),
    ('xbuf2', 'inv4', dict(A='ckb', Y='CLKOUT'))],
     doc='Integer-N charge-pump PLL, SCL 0.8um CP8D, 5 V. 5 MHz REF -> 40 MHz CLKOUT')

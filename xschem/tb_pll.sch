v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N 0 -60 0 -30 {lab=VDD}
N 0 30 0 60 {lab=GND}
N 160 -60 160 -30 {lab=VSS}
N 160 30 160 60 {lab=GND}
N 320 -60 320 -30 {lab=REF}
N 320 30 320 60 {lab=GND}
N 480 -60 480 -30 {lab=VDD}
N 480 30 480 60 {lab=IBIAS}
N 640 -60 640 -30 {lab=CLKOUT}
N 640 30 640 60 {lab=GND}
N 220 -260 190 -260 {lab=REF}
N 220 -220 190 -220 {lab=IBIAS}
N 420 -280 450 -280 {lab=CLKOUT}
N 420 -240 450 -240 {lab=VCTRL}
N 420 -200 450 -200 {lab=FB}
N 320 -330 320 -350 {lab=VDD}
N 320 -150 320 -130 {lab=VSS}
T {PLL closed-loop testbench: 5 MHz REF, 40 MHz CLKOUT} -100 -420 0 0 0.5 0.5 {}
C {vsource.sym} 0 0 0 0 {name=Vdd value="pwl 0 0 100n 5"}
C {lab_pin.sym} 0 -60 0 0 {name=l1 sig_type=std_logic lab=VDD}
C {gnd.sym} 0 60 0 0 {name=g0 lab=GND}
C {vsource.sym} 160 0 0 0 {name=Vss value="0"}
C {lab_pin.sym} 160 -60 0 0 {name=l2 sig_type=std_logic lab=VSS}
C {gnd.sym} 160 60 0 0 {name=g160 lab=GND}
C {vsource.sym} 320 0 0 0 {name=Vref value="pulse(0 5 300n 2n 2n 98n 200n)"}
C {lab_pin.sym} 320 -60 0 0 {name=l3 sig_type=std_logic lab=REF}
C {gnd.sym} 320 60 0 0 {name=g320 lab=GND}
C {isource.sym} 480 0 0 0 {name=Ib value="pwl 0 0 200n 10u"}
C {lab_pin.sym} 480 -60 0 0 {name=l4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 480 60 0 0 {name=l5 sig_type=std_logic lab=IBIAS}
C {capa.sym} 640 0 0 0 {name=CL value="200f"}
C {lab_pin.sym} 640 -60 0 0 {name=l6 sig_type=std_logic lab=CLKOUT}
C {gnd.sym} 640 60 0 0 {name=g640 lab=GND}
C {pll_top.sym} 320 -240 0 0 {name=x1}
C {lab_pin.sym} 190 -260 0 0 {name=l7 sig_type=std_logic lab=REF}
C {lab_pin.sym} 190 -220 0 0 {name=l8 sig_type=std_logic lab=IBIAS}
C {lab_pin.sym} 450 -280 2 0 {name=l9 sig_type=std_logic lab=CLKOUT}
C {lab_pin.sym} 450 -240 2 0 {name=l10 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 450 -200 2 0 {name=l11 sig_type=std_logic lab=FB}
C {lab_pin.sym} 320 -350 2 0 {name=l12 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 320 -130 2 0 {name=l13 sig_type=std_logic lab=VSS}
C {code_shown.sym} 820 -380 0 0 {name=SIM only_toplevel=false value=".lib work/models.lib NOM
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
.endc"}

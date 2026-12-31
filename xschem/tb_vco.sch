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
N 320 -60 320 -30 {lab=VCTRL}
N 320 30 320 60 {lab=GND}
N 480 -60 480 -30 {lab=CLK}
N 480 30 480 60 {lab=GND}
N 140 -220 110 -220 {lab=VCTRL}
N 340 -220 370 -220 {lab=CLK}
N 240 -270 240 -290 {lab=VDD}
N 240 -170 240 -150 {lab=VSS}
T {VCO testbench} -100 -420 0 0 0.5 0.5 {}
C {vsource.sym} 0 0 0 0 {name=Vdd value="pwl 0 0 5n 5"}
C {lab_pin.sym} 0 -60 0 0 {name=l1 sig_type=std_logic lab=VDD}
C {gnd.sym} 0 60 0 0 {name=g0 lab=GND}
C {vsource.sym} 160 0 0 0 {name=Vss value="0"}
C {lab_pin.sym} 160 -60 0 0 {name=l2 sig_type=std_logic lab=VSS}
C {gnd.sym} 160 60 0 0 {name=g160 lab=GND}
C {vsource.sym} 320 0 0 0 {name=Vc value="2.5"}
C {lab_pin.sym} 320 -60 0 0 {name=l3 sig_type=std_logic lab=VCTRL}
C {gnd.sym} 320 60 0 0 {name=g320 lab=GND}
C {capa.sym} 480 0 0 0 {name=CL value="100f"}
C {lab_pin.sym} 480 -60 0 0 {name=l4 sig_type=std_logic lab=CLK}
C {gnd.sym} 480 60 0 0 {name=g480 lab=GND}
C {vco.sym} 240 -220 0 0 {name=x1}
C {lab_pin.sym} 110 -220 0 0 {name=l5 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 370 -220 2 0 {name=l6 sig_type=std_logic lab=CLK}
C {lab_pin.sym} 240 -290 2 0 {name=l7 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 240 -150 2 0 {name=l8 sig_type=std_logic lab=VSS}
C {code_shown.sym} 700 -380 0 0 {name=SIM only_toplevel=false value=".lib work/models.lib NOM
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
.endc"}

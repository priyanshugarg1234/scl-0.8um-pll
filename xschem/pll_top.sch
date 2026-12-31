v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -40 -220 -70 -220 {lab=REF}
N -40 -180 -70 -180 {lab=FB}
N 160 -220 190 -220 {lab=upb}
N 160 -180 190 -180 {lab=dn}
N 60 -270 60 -290 {lab=VDD}
N 60 -130 60 -110 {lab=VSS}
N 380 -240 350 -240 {lab=upb}
N 380 -200 350 -200 {lab=dn}
N 380 -160 350 -160 {lab=IBIAS}
N 580 -200 610 -200 {lab=VCTRL}
N 480 -290 480 -310 {lab=VDD}
N 480 -110 480 -90 {lab=VSS}
N 800 -200 770 -200 {lab=VCTRL}
N 900 -150 900 -130 {lab=VSS}
N 1220 -200 1190 -200 {lab=VCTRL}
N 1420 -200 1450 -200 {lab=clk}
N 1320 -250 1320 -270 {lab=VDD}
N 1320 -150 1320 -130 {lab=VSS}
N -40 100 -70 100 {lab=clk}
N 160 100 190 100 {lab=FB}
N 60 50 60 30 {lab=VDD}
N 60 150 60 170 {lab=VSS}
N 380 100 350 100 {lab=clk}
N 580 100 610 100 {lab=ckb}
N 480 50 480 30 {lab=VDD}
N 480 150 480 170 {lab=VSS}
N 800 100 770 100 {lab=ckb}
N 1000 100 1030 100 {lab=CLKOUT}
N 900 50 900 30 {lab=VDD}
N 900 150 900 170 {lab=VSS}
C {ipin.sym} -200 -300 0 0 {name=p0 lab=REF}
C {ipin.sym} -200 -270 0 0 {name=p1 lab=IBIAS}
C {opin.sym} -200 -240 0 0 {name=p2 lab=CLKOUT}
C {iopin.sym} -200 -210 0 0 {name=p3 lab=VCTRL}
C {opin.sym} -200 -180 0 0 {name=p4 lab=FB}
C {iopin.sym} -200 -150 0 0 {name=p5 lab=VDD}
C {iopin.sym} -200 -120 0 0 {name=p6 lab=VSS}
C {pfd.sym} 60 -200 0 0 {name=xpfd}
C {lab_pin.sym} -70 -220 0 0 {name=l1 sig_type=std_logic lab=REF}
C {lab_pin.sym} -70 -180 0 0 {name=l2 sig_type=std_logic lab=FB}
C {lab_pin.sym} 190 -220 2 0 {name=l3 sig_type=std_logic lab=upb}
C {lab_pin.sym} 190 -180 2 0 {name=l4 sig_type=std_logic lab=dn}
C {lab_pin.sym} 60 -290 2 0 {name=l5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 60 -110 2 0 {name=l6 sig_type=std_logic lab=VSS}
C {charge_pump.sym} 480 -200 0 0 {name=xcp}
C {lab_pin.sym} 350 -240 0 0 {name=l7 sig_type=std_logic lab=upb}
C {lab_pin.sym} 350 -200 0 0 {name=l8 sig_type=std_logic lab=dn}
C {lab_pin.sym} 350 -160 0 0 {name=l9 sig_type=std_logic lab=IBIAS}
C {lab_pin.sym} 610 -200 2 0 {name=l10 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 480 -310 2 0 {name=l11 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 480 -90 2 0 {name=l12 sig_type=std_logic lab=VSS}
C {loop_filter.sym} 900 -200 0 0 {name=xlf}
C {lab_pin.sym} 770 -200 0 0 {name=l13 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 900 -130 2 0 {name=l14 sig_type=std_logic lab=VSS}
C {vco.sym} 1320 -200 0 0 {name=xvco}
C {lab_pin.sym} 1190 -200 0 0 {name=l15 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 1450 -200 2 0 {name=l16 sig_type=std_logic lab=clk}
C {lab_pin.sym} 1320 -270 2 0 {name=l17 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1320 -130 2 0 {name=l18 sig_type=std_logic lab=VSS}
C {div8.sym} 60 100 0 0 {name=xdiv}
C {lab_pin.sym} -70 100 0 0 {name=l19 sig_type=std_logic lab=clk}
C {lab_pin.sym} 190 100 2 0 {name=l20 sig_type=std_logic lab=FB}
C {lab_pin.sym} 60 30 2 0 {name=l21 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 60 170 2 0 {name=l22 sig_type=std_logic lab=VSS}
C {inv4.sym} 480 100 0 0 {name=xbuf1}
C {lab_pin.sym} 350 100 0 0 {name=l23 sig_type=std_logic lab=clk}
C {lab_pin.sym} 610 100 2 0 {name=l24 sig_type=std_logic lab=ckb}
C {lab_pin.sym} 480 30 2 0 {name=l25 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 480 170 2 0 {name=l26 sig_type=std_logic lab=VSS}
C {inv4.sym} 900 100 0 0 {name=xbuf2}
C {lab_pin.sym} 770 100 0 0 {name=l27 sig_type=std_logic lab=ckb}
C {lab_pin.sym} 1030 100 2 0 {name=l28 sig_type=std_logic lab=CLKOUT}
C {lab_pin.sym} 900 30 2 0 {name=l29 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 900 170 2 0 {name=l30 sig_type=std_logic lab=VSS}
T {Integer-N charge-pump PLL, SCL 0.8um CP8D, 5 V. 5 MHz REF -> 40 MHz CLKOUT} -200 -480 0 0 0.4 0.4 {}

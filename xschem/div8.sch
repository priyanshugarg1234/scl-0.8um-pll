v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -40 -200 -70 -200 {lab=CLK}
N 160 -220 190 -220 {lab=q1}
N 160 -180 190 -180 {lab=q1b}
N 60 -270 60 -290 {lab=VDD}
N 60 -130 60 -110 {lab=VSS}
N 380 -200 350 -200 {lab=q1}
N 580 -220 610 -220 {lab=q2}
N 580 -180 610 -180 {lab=q2b}
N 480 -270 480 -290 {lab=VDD}
N 480 -130 480 -110 {lab=VSS}
N 800 -200 770 -200 {lab=q2}
N 1000 -220 1030 -220 {lab=FB}
N 1000 -180 1030 -180 {lab=q3b}
N 900 -270 900 -290 {lab=VDD}
N 900 -130 900 -110 {lab=VSS}
C {ipin.sym} -200 -300 0 0 {name=p0 lab=CLK}
C {opin.sym} -200 -270 0 0 {name=p1 lab=FB}
C {iopin.sym} -200 -240 0 0 {name=p2 lab=VDD}
C {iopin.sym} -200 -210 0 0 {name=p3 lab=VSS}
C {tff.sym} 60 -200 0 0 {name=x1}
C {lab_pin.sym} -70 -200 0 0 {name=l1 sig_type=std_logic lab=CLK}
C {lab_pin.sym} 190 -220 2 0 {name=l2 sig_type=std_logic lab=q1}
C {lab_pin.sym} 190 -180 2 0 {name=l3 sig_type=std_logic lab=q1b}
C {lab_pin.sym} 60 -290 2 0 {name=l4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 60 -110 2 0 {name=l5 sig_type=std_logic lab=VSS}
C {tff.sym} 480 -200 0 0 {name=x2}
C {lab_pin.sym} 350 -200 0 0 {name=l6 sig_type=std_logic lab=q1}
C {lab_pin.sym} 610 -220 2 0 {name=l7 sig_type=std_logic lab=q2}
C {lab_pin.sym} 610 -180 2 0 {name=l8 sig_type=std_logic lab=q2b}
C {lab_pin.sym} 480 -290 2 0 {name=l9 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 480 -110 2 0 {name=l10 sig_type=std_logic lab=VSS}
C {tff.sym} 900 -200 0 0 {name=x3}
C {lab_pin.sym} 770 -200 0 0 {name=l11 sig_type=std_logic lab=q2}
C {lab_pin.sym} 1030 -220 2 0 {name=l12 sig_type=std_logic lab=FB}
C {lab_pin.sym} 1030 -180 2 0 {name=l13 sig_type=std_logic lab=q3b}
C {lab_pin.sym} 900 -290 2 0 {name=l14 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 900 -110 2 0 {name=l15 sig_type=std_logic lab=VSS}
T {Divide-by-8 ripple counter} -200 -480 0 0 0.4 0.4 {}

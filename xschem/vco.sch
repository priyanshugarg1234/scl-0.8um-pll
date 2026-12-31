v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -50 -300 -20 -300 {lab=vbp}
N 20 -300 110 -300 {lab=VDD}
N 20 -350 20 -330 {lab=VDD}
N 20 -270 20 -250 {lab=vbp}
N -50 -200 -20 -200 {lab=VCTRL}
N 20 -200 110 -200 {lab=VSS}
N 20 -250 20 -230 {lab=vbp}
N 20 -170 20 -150 {lab=VSS}
N 220 -240 190 -240 {lab=o5}
N 220 -200 190 -200 {lab=VCTRL}
N 220 -160 190 -160 {lab=vbp}
N 420 -200 450 -200 {lab=o1}
N 320 -290 320 -310 {lab=VDD}
N 320 -110 320 -90 {lab=VSS}
N 640 -240 610 -240 {lab=o1}
N 640 -200 610 -200 {lab=VCTRL}
N 640 -160 610 -160 {lab=vbp}
N 840 -200 870 -200 {lab=o2}
N 740 -290 740 -310 {lab=VDD}
N 740 -110 740 -90 {lab=VSS}
N 1060 -240 1030 -240 {lab=o2}
N 1060 -200 1030 -200 {lab=VCTRL}
N 1060 -160 1030 -160 {lab=vbp}
N 1260 -200 1290 -200 {lab=o3}
N 1160 -290 1160 -310 {lab=VDD}
N 1160 -110 1160 -90 {lab=VSS}
N 1480 -240 1450 -240 {lab=o3}
N 1480 -200 1450 -200 {lab=VCTRL}
N 1480 -160 1450 -160 {lab=vbp}
N 1680 -200 1710 -200 {lab=o4}
N 1580 -290 1580 -310 {lab=VDD}
N 1580 -110 1580 -90 {lab=VSS}
N 220 60 190 60 {lab=o4}
N 220 100 190 100 {lab=VCTRL}
N 220 140 190 140 {lab=vbp}
N 420 100 450 100 {lab=o5}
N 320 10 320 -10 {lab=VDD}
N 320 190 320 210 {lab=VSS}
N 640 100 610 100 {lab=o5}
N 840 100 870 100 {lab=b1}
N 740 50 740 30 {lab=VDD}
N 740 150 740 170 {lab=VSS}
N 1060 100 1030 100 {lab=b1}
N 1260 100 1290 100 {lab=CLK}
N 1160 50 1160 30 {lab=VDD}
N 1160 150 1160 170 {lab=VSS}
C {ipin.sym} -200 -300 0 0 {name=p0 lab=VCTRL}
C {opin.sym} -200 -270 0 0 {name=p1 lab=CLK}
C {iopin.sym} -200 -240 0 0 {name=p2 lab=VDD}
C {iopin.sym} -200 -210 0 0 {name=p3 lab=VSS}
C {pmos4_p_cp8d.sym} 0 -300 0 0 {name=MP1
W=10u
L=3u
nf=1
mult=1
ad=31p
pd=26.2u
as=31p
ps=26.2u
nrd=0.18 nrs=0.18
sa=0 sb=0 sd=0
model=p
spiceprefix=M
}
C {lab_pin.sym} -50 -300 0 0 {name=l1 sig_type=std_logic lab=vbp}
C {lab_pin.sym} 110 -300 2 0 {name=l2 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 20 -350 2 0 {name=l3 sig_type=std_logic lab=VDD}
C {nmos4_n_cp8d.sym} 0 -200 0 0 {name=MN1
W=4u
L=3u
nf=1
mult=1
ad=12.4p
pd=14.2u
as=12.4p
ps=14.2u
nrd=0.45 nrs=0.45
sa=0 sb=0 sd=0
model=n
spiceprefix=M
}
C {lab_pin.sym} -50 -200 0 0 {name=l4 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 110 -200 2 0 {name=l5 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -250 2 0 {name=l6 sig_type=std_logic lab=vbp}
C {lab_pin.sym} 20 -150 2 0 {name=l7 sig_type=std_logic lab=VSS}
C {vco_stage.sym} 320 -200 0 0 {name=x1}
C {lab_pin.sym} 190 -240 0 0 {name=l8 sig_type=std_logic lab=o5}
C {lab_pin.sym} 190 -200 0 0 {name=l9 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 190 -160 0 0 {name=l10 sig_type=std_logic lab=vbp}
C {lab_pin.sym} 450 -200 2 0 {name=l11 sig_type=std_logic lab=o1}
C {lab_pin.sym} 320 -310 2 0 {name=l12 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 320 -90 2 0 {name=l13 sig_type=std_logic lab=VSS}
C {vco_stage.sym} 740 -200 0 0 {name=x2}
C {lab_pin.sym} 610 -240 0 0 {name=l14 sig_type=std_logic lab=o1}
C {lab_pin.sym} 610 -200 0 0 {name=l15 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 610 -160 0 0 {name=l16 sig_type=std_logic lab=vbp}
C {lab_pin.sym} 870 -200 2 0 {name=l17 sig_type=std_logic lab=o2}
C {lab_pin.sym} 740 -310 2 0 {name=l18 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 740 -90 2 0 {name=l19 sig_type=std_logic lab=VSS}
C {vco_stage.sym} 1160 -200 0 0 {name=x3}
C {lab_pin.sym} 1030 -240 0 0 {name=l20 sig_type=std_logic lab=o2}
C {lab_pin.sym} 1030 -200 0 0 {name=l21 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 1030 -160 0 0 {name=l22 sig_type=std_logic lab=vbp}
C {lab_pin.sym} 1290 -200 2 0 {name=l23 sig_type=std_logic lab=o3}
C {lab_pin.sym} 1160 -310 2 0 {name=l24 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1160 -90 2 0 {name=l25 sig_type=std_logic lab=VSS}
C {vco_stage.sym} 1580 -200 0 0 {name=x4}
C {lab_pin.sym} 1450 -240 0 0 {name=l26 sig_type=std_logic lab=o3}
C {lab_pin.sym} 1450 -200 0 0 {name=l27 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 1450 -160 0 0 {name=l28 sig_type=std_logic lab=vbp}
C {lab_pin.sym} 1710 -200 2 0 {name=l29 sig_type=std_logic lab=o4}
C {lab_pin.sym} 1580 -310 2 0 {name=l30 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1580 -90 2 0 {name=l31 sig_type=std_logic lab=VSS}
C {vco_stage.sym} 320 100 0 0 {name=x5}
C {lab_pin.sym} 190 60 0 0 {name=l32 sig_type=std_logic lab=o4}
C {lab_pin.sym} 190 100 0 0 {name=l33 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 190 140 0 0 {name=l34 sig_type=std_logic lab=vbp}
C {lab_pin.sym} 450 100 2 0 {name=l35 sig_type=std_logic lab=o5}
C {lab_pin.sym} 320 -10 2 0 {name=l36 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 320 210 2 0 {name=l37 sig_type=std_logic lab=VSS}
C {inv1.sym} 740 100 0 0 {name=xb1}
C {lab_pin.sym} 610 100 0 0 {name=l38 sig_type=std_logic lab=o5}
C {lab_pin.sym} 870 100 2 0 {name=l39 sig_type=std_logic lab=b1}
C {lab_pin.sym} 740 30 2 0 {name=l40 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 740 170 2 0 {name=l41 sig_type=std_logic lab=VSS}
C {inv4.sym} 1160 100 0 0 {name=xb2}
C {lab_pin.sym} 1030 100 0 0 {name=l42 sig_type=std_logic lab=b1}
C {lab_pin.sym} 1290 100 2 0 {name=l43 sig_type=std_logic lab=CLK}
C {lab_pin.sym} 1160 30 2 0 {name=l44 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1160 170 2 0 {name=l45 sig_type=std_logic lab=VSS}
T {5-stage current-starved ring oscillator with buffer} -200 -480 0 0 0.4 0.4 {}

v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -40 -220 -70 -220 {lab=REF}
N -40 -180 -70 -180 {lab=UPB}
N 160 -200 190 -200 {lab=a1}
N 60 -270 60 -290 {lab=VDD}
N 60 -130 60 -110 {lab=VSS}
N 380 -220 350 -220 {lab=a1}
N 380 -180 350 -180 {lab=s1b}
N 580 -200 610 -200 {lab=s1}
N 480 -270 480 -290 {lab=VDD}
N 480 -130 480 -110 {lab=VSS}
N 800 -220 770 -220 {lab=s1}
N 800 -180 770 -180 {lab=rst}
N 1000 -200 1030 -200 {lab=s1b}
N 900 -270 900 -290 {lab=VDD}
N 900 -130 900 -110 {lab=VSS}
N 1220 -240 1190 -240 {lab=a1}
N 1220 -200 1190 -200 {lab=s1}
N 1220 -160 1190 -160 {lab=rst}
N 1420 -200 1450 -200 {lab=UPB}
N 1320 -290 1320 -310 {lab=VDD}
N 1320 -110 1320 -90 {lab=VSS}
N -40 40 -70 40 {lab=a1}
N -40 80 -70 80 {lab=s1}
N -40 120 -70 120 {lab=s2}
N -40 160 -70 160 {lab=a2}
N 160 100 190 100 {lab=rst0}
N 60 -10 60 -30 {lab=VDD}
N 60 210 60 230 {lab=VSS}
N 380 100 350 100 {lab=rst0}
N 580 100 610 100 {lab=rst1}
N 480 50 480 30 {lab=VDD}
N 480 150 480 170 {lab=VSS}
N 800 100 770 100 {lab=rst1}
N 1000 100 1030 100 {lab=rst}
N 900 50 900 30 {lab=VDD}
N 900 150 900 170 {lab=VSS}
N 1220 80 1190 80 {lab=FB}
N 1220 120 1190 120 {lab=DNB}
N 1420 100 1450 100 {lab=a2}
N 1320 30 1320 10 {lab=VDD}
N 1320 170 1320 190 {lab=VSS}
N -40 380 -70 380 {lab=a2}
N -40 420 -70 420 {lab=s2b}
N 160 400 190 400 {lab=s2}
N 60 330 60 310 {lab=VDD}
N 60 470 60 490 {lab=VSS}
N 380 380 350 380 {lab=s2}
N 380 420 350 420 {lab=rst}
N 580 400 610 400 {lab=s2b}
N 480 330 480 310 {lab=VDD}
N 480 470 480 490 {lab=VSS}
N 800 360 770 360 {lab=a2}
N 800 400 770 400 {lab=s2}
N 800 440 770 440 {lab=rst}
N 1000 400 1030 400 {lab=DNB}
N 900 310 900 290 {lab=VDD}
N 900 490 900 510 {lab=VSS}
N 1220 400 1190 400 {lab=DNB}
N 1420 400 1450 400 {lab=DN}
N 1320 350 1320 330 {lab=VDD}
N 1320 450 1320 470 {lab=VSS}
C {ipin.sym} -200 -300 0 0 {name=p0 lab=REF}
C {ipin.sym} -200 -270 0 0 {name=p1 lab=FB}
C {opin.sym} -200 -240 0 0 {name=p2 lab=UPB}
C {opin.sym} -200 -210 0 0 {name=p3 lab=DN}
C {iopin.sym} -200 -180 0 0 {name=p4 lab=VDD}
C {iopin.sym} -200 -150 0 0 {name=p5 lab=VSS}
C {nand2.sym} 60 -200 0 0 {name=xa1}
C {lab_pin.sym} -70 -220 0 0 {name=l1 sig_type=std_logic lab=REF}
C {lab_pin.sym} -70 -180 0 0 {name=l2 sig_type=std_logic lab=UPB}
C {lab_pin.sym} 190 -200 2 0 {name=l3 sig_type=std_logic lab=a1}
C {lab_pin.sym} 60 -290 2 0 {name=l4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 60 -110 2 0 {name=l5 sig_type=std_logic lab=VSS}
C {nand2.sym} 480 -200 0 0 {name=xs1}
C {lab_pin.sym} 350 -220 0 0 {name=l6 sig_type=std_logic lab=a1}
C {lab_pin.sym} 350 -180 0 0 {name=l7 sig_type=std_logic lab=s1b}
C {lab_pin.sym} 610 -200 2 0 {name=l8 sig_type=std_logic lab=s1}
C {lab_pin.sym} 480 -290 2 0 {name=l9 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 480 -110 2 0 {name=l10 sig_type=std_logic lab=VSS}
C {nand2.sym} 900 -200 0 0 {name=xr1}
C {lab_pin.sym} 770 -220 0 0 {name=l11 sig_type=std_logic lab=s1}
C {lab_pin.sym} 770 -180 0 0 {name=l12 sig_type=std_logic lab=rst}
C {lab_pin.sym} 1030 -200 2 0 {name=l13 sig_type=std_logic lab=s1b}
C {lab_pin.sym} 900 -290 2 0 {name=l14 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 900 -110 2 0 {name=l15 sig_type=std_logic lab=VSS}
C {nand3.sym} 1320 -200 0 0 {name=xu}
C {lab_pin.sym} 1190 -240 0 0 {name=l16 sig_type=std_logic lab=a1}
C {lab_pin.sym} 1190 -200 0 0 {name=l17 sig_type=std_logic lab=s1}
C {lab_pin.sym} 1190 -160 0 0 {name=l18 sig_type=std_logic lab=rst}
C {lab_pin.sym} 1450 -200 2 0 {name=l19 sig_type=std_logic lab=UPB}
C {lab_pin.sym} 1320 -310 2 0 {name=l20 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1320 -90 2 0 {name=l21 sig_type=std_logic lab=VSS}
C {nand4.sym} 60 100 0 0 {name=xrst}
C {lab_pin.sym} -70 40 0 0 {name=l22 sig_type=std_logic lab=a1}
C {lab_pin.sym} -70 80 0 0 {name=l23 sig_type=std_logic lab=s1}
C {lab_pin.sym} -70 120 0 0 {name=l24 sig_type=std_logic lab=s2}
C {lab_pin.sym} -70 160 0 0 {name=l25 sig_type=std_logic lab=a2}
C {lab_pin.sym} 190 100 2 0 {name=l26 sig_type=std_logic lab=rst0}
C {lab_pin.sym} 60 -30 2 0 {name=l27 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 60 230 2 0 {name=l28 sig_type=std_logic lab=VSS}
C {inv1.sym} 480 100 0 0 {name=xd1}
C {lab_pin.sym} 350 100 0 0 {name=l29 sig_type=std_logic lab=rst0}
C {lab_pin.sym} 610 100 2 0 {name=l30 sig_type=std_logic lab=rst1}
C {lab_pin.sym} 480 30 2 0 {name=l31 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 480 170 2 0 {name=l32 sig_type=std_logic lab=VSS}
C {inv1.sym} 900 100 0 0 {name=xd2}
C {lab_pin.sym} 770 100 0 0 {name=l33 sig_type=std_logic lab=rst1}
C {lab_pin.sym} 1030 100 2 0 {name=l34 sig_type=std_logic lab=rst}
C {lab_pin.sym} 900 30 2 0 {name=l35 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 900 170 2 0 {name=l36 sig_type=std_logic lab=VSS}
C {nand2.sym} 1320 100 0 0 {name=xa2}
C {lab_pin.sym} 1190 80 0 0 {name=l37 sig_type=std_logic lab=FB}
C {lab_pin.sym} 1190 120 0 0 {name=l38 sig_type=std_logic lab=DNB}
C {lab_pin.sym} 1450 100 2 0 {name=l39 sig_type=std_logic lab=a2}
C {lab_pin.sym} 1320 10 2 0 {name=l40 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1320 190 2 0 {name=l41 sig_type=std_logic lab=VSS}
C {nand2.sym} 60 400 0 0 {name=xs2}
C {lab_pin.sym} -70 380 0 0 {name=l42 sig_type=std_logic lab=a2}
C {lab_pin.sym} -70 420 0 0 {name=l43 sig_type=std_logic lab=s2b}
C {lab_pin.sym} 190 400 2 0 {name=l44 sig_type=std_logic lab=s2}
C {lab_pin.sym} 60 310 2 0 {name=l45 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 60 490 2 0 {name=l46 sig_type=std_logic lab=VSS}
C {nand2.sym} 480 400 0 0 {name=xr2}
C {lab_pin.sym} 350 380 0 0 {name=l47 sig_type=std_logic lab=s2}
C {lab_pin.sym} 350 420 0 0 {name=l48 sig_type=std_logic lab=rst}
C {lab_pin.sym} 610 400 2 0 {name=l49 sig_type=std_logic lab=s2b}
C {lab_pin.sym} 480 310 2 0 {name=l50 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 480 490 2 0 {name=l51 sig_type=std_logic lab=VSS}
C {nand3.sym} 900 400 0 0 {name=xdn}
C {lab_pin.sym} 770 360 0 0 {name=l52 sig_type=std_logic lab=a2}
C {lab_pin.sym} 770 400 0 0 {name=l53 sig_type=std_logic lab=s2}
C {lab_pin.sym} 770 440 0 0 {name=l54 sig_type=std_logic lab=rst}
C {lab_pin.sym} 1030 400 2 0 {name=l55 sig_type=std_logic lab=DNB}
C {lab_pin.sym} 900 290 2 0 {name=l56 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 900 510 2 0 {name=l57 sig_type=std_logic lab=VSS}
C {inv1.sym} 1320 400 0 0 {name=xinv}
C {lab_pin.sym} 1190 400 0 0 {name=l58 sig_type=std_logic lab=DNB}
C {lab_pin.sym} 1450 400 2 0 {name=l59 sig_type=std_logic lab=DN}
C {lab_pin.sym} 1320 330 2 0 {name=l60 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 1320 470 2 0 {name=l61 sig_type=std_logic lab=VSS}
T {Phase-frequency detector (falling-edge, 9-gate NAND type). UPB active low, DN active high.} -200 -480 0 0 0.4 0.4 {}

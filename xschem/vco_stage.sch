v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -50 -300 -20 -300 {lab=VBP}
N 20 -300 110 -300 {lab=VDD}
N 20 -350 20 -330 {lab=VDD}
N 20 -270 20 -250 {lab=sp}
N -50 -200 -20 -200 {lab=A}
N 20 -200 110 -200 {lab=VDD}
N 20 -250 20 -230 {lab=sp}
N 20 -170 20 -150 {lab=Y}
N -50 -100 -20 -100 {lab=A}
N 20 -100 110 -100 {lab=VSS}
N 20 -150 20 -130 {lab=Y}
N 20 -70 20 -50 {lab=sn}
N -50 0 -20 0 {lab=VCTRL}
N 20 0 110 0 {lab=VSS}
N 20 -50 20 -30 {lab=sn}
N 20 30 20 50 {lab=VSS}
C {ipin.sym} -200 -300 0 0 {name=p0 lab=A}
C {ipin.sym} -200 -270 0 0 {name=p1 lab=VCTRL}
C {ipin.sym} -200 -240 0 0 {name=p2 lab=VBP}
C {opin.sym} -200 -210 0 0 {name=p3 lab=Y}
C {iopin.sym} -200 -180 0 0 {name=p4 lab=VDD}
C {iopin.sym} -200 -150 0 0 {name=p5 lab=VSS}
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
C {lab_pin.sym} -50 -300 0 0 {name=l1 sig_type=std_logic lab=VBP}
C {lab_pin.sym} 110 -300 2 0 {name=l2 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 20 -350 2 0 {name=l3 sig_type=std_logic lab=VDD}
C {pmos4_p_cp8d.sym} 0 -200 0 0 {name=MP2
W=12u
L=0.8u
nf=1
mult=1
ad=37.2p
pd=30.2u
as=37.2p
ps=30.2u
nrd=0.15 nrs=0.15
sa=0 sb=0 sd=0
model=p
spiceprefix=M
}
C {lab_pin.sym} -50 -200 0 0 {name=l4 sig_type=std_logic lab=A}
C {lab_pin.sym} 110 -200 2 0 {name=l5 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 20 -250 2 0 {name=l6 sig_type=std_logic lab=sp}
C {nmos4_n_cp8d.sym} 0 -100 0 0 {name=MN1
W=6u
L=0.8u
nf=1
mult=1
ad=18.6p
pd=18.2u
as=18.6p
ps=18.2u
nrd=0.3 nrs=0.3
sa=0 sb=0 sd=0
model=n
spiceprefix=M
}
C {lab_pin.sym} -50 -100 0 0 {name=l7 sig_type=std_logic lab=A}
C {lab_pin.sym} 110 -100 2 0 {name=l8 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -150 2 0 {name=l9 sig_type=std_logic lab=Y}
C {nmos4_n_cp8d.sym} 0 0 0 0 {name=MN2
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
C {lab_pin.sym} -50 0 0 0 {name=l10 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 110 0 2 0 {name=l11 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -50 2 0 {name=l12 sig_type=std_logic lab=sn}
C {lab_pin.sym} 20 50 2 0 {name=l13 sig_type=std_logic lab=VSS}
T {Current-starved inverter} -200 -480 0 0 0.4 0.4 {}

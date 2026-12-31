v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -50 -300 -20 -300 {lab=A}
N 20 -300 110 -300 {lab=VDD}
N 20 -350 20 -330 {lab=VDD}
N 20 -270 20 -250 {lab=Y}
N -50 -200 -20 -200 {lab=A}
N 20 -200 110 -200 {lab=VSS}
N 20 -250 20 -230 {lab=Y}
N 20 -170 20 -150 {lab=Y_n1}
N -50 -100 -20 -100 {lab=B}
N 20 -100 110 -100 {lab=VSS}
N 20 -150 20 -130 {lab=Y_n1}
N 20 -70 20 -50 {lab=VSS}
N 210 -300 240 -300 {lab=B}
N 280 -300 370 -300 {lab=VDD}
N 280 -350 280 -330 {lab=VDD}
N 280 -270 280 -250 {lab=Y}
C {ipin.sym} -200 -300 0 0 {name=p0 lab=A}
C {ipin.sym} -200 -270 0 0 {name=p1 lab=B}
C {opin.sym} -200 -240 0 0 {name=p2 lab=Y}
C {iopin.sym} -200 -210 0 0 {name=p3 lab=VDD}
C {iopin.sym} -200 -180 0 0 {name=p4 lab=VSS}
C {pmos4_p_cp8d.sym} 0 -300 0 0 {name=MP1
W=9u
L=0.8u
nf=1
mult=1
ad=27.9p
pd=24.2u
as=27.9p
ps=24.2u
nrd=0.2 nrs=0.2
sa=0 sb=0 sd=0
model=p
spiceprefix=M
}
C {lab_pin.sym} -50 -300 0 0 {name=l1 sig_type=std_logic lab=A}
C {lab_pin.sym} 110 -300 2 0 {name=l2 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 20 -350 2 0 {name=l3 sig_type=std_logic lab=VDD}
C {nmos4_n_cp8d.sym} 0 -200 0 0 {name=MN1
W=7u
L=0.8u
nf=1
mult=1
ad=21.7p
pd=20.2u
as=21.7p
ps=20.2u
nrd=0.2571 nrs=0.2571
sa=0 sb=0 sd=0
model=n
spiceprefix=M
}
C {lab_pin.sym} -50 -200 0 0 {name=l4 sig_type=std_logic lab=A}
C {lab_pin.sym} 110 -200 2 0 {name=l5 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -250 2 0 {name=l6 sig_type=std_logic lab=Y}
C {nmos4_n_cp8d.sym} 0 -100 0 0 {name=MN2
W=7u
L=0.8u
nf=1
mult=1
ad=21.7p
pd=20.2u
as=21.7p
ps=20.2u
nrd=0.2571 nrs=0.2571
sa=0 sb=0 sd=0
model=n
spiceprefix=M
}
C {lab_pin.sym} -50 -100 0 0 {name=l7 sig_type=std_logic lab=B}
C {lab_pin.sym} 110 -100 2 0 {name=l8 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -150 2 0 {name=l9 sig_type=std_logic lab=Y_n1}
C {lab_pin.sym} 20 -50 2 0 {name=l10 sig_type=std_logic lab=VSS}
C {pmos4_p_cp8d.sym} 260 -300 0 0 {name=MP2
W=9u
L=0.8u
nf=1
mult=1
ad=27.9p
pd=24.2u
as=27.9p
ps=24.2u
nrd=0.2 nrs=0.2
sa=0 sb=0 sd=0
model=p
spiceprefix=M
}
C {lab_pin.sym} 210 -300 0 0 {name=l11 sig_type=std_logic lab=B}
C {lab_pin.sym} 370 -300 2 0 {name=l12 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 280 -350 2 0 {name=l13 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 280 -250 2 0 {name=l14 sig_type=std_logic lab=Y}
T {2-input NAND} -200 -480 0 0 0.4 0.4 {}

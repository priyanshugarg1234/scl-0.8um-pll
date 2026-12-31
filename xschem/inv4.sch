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
N 20 -170 20 -150 {lab=VSS}
C {ipin.sym} -200 -300 0 0 {name=p0 lab=A}
C {opin.sym} -200 -270 0 0 {name=p1 lab=Y}
C {iopin.sym} -200 -240 0 0 {name=p2 lab=VDD}
C {iopin.sym} -200 -210 0 0 {name=p3 lab=VSS}
C {pmos4_p_cp8d.sym} 0 -300 0 0 {name=MP1
W=24u
L=0.8u
nf=1
mult=1
ad=74.4p
pd=54.2u
as=74.4p
ps=54.2u
nrd=0.075 nrs=0.075
sa=0 sb=0 sd=0
model=p
spiceprefix=M
}
C {lab_pin.sym} -50 -300 0 0 {name=l1 sig_type=std_logic lab=A}
C {lab_pin.sym} 110 -300 2 0 {name=l2 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 20 -350 2 0 {name=l3 sig_type=std_logic lab=VDD}
C {nmos4_n_cp8d.sym} 0 -200 0 0 {name=MN1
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
model=n
spiceprefix=M
}
C {lab_pin.sym} -50 -200 0 0 {name=l4 sig_type=std_logic lab=A}
C {lab_pin.sym} 110 -200 2 0 {name=l5 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -250 2 0 {name=l6 sig_type=std_logic lab=Y}
C {lab_pin.sym} 20 -150 2 0 {name=l7 sig_type=std_logic lab=VSS}
T {Inverter x4} -200 -480 0 0 0.4 0.4 {}

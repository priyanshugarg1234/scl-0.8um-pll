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
N 20 -70 20 -50 {lab=Y_n2}
N -50 0 -20 0 {lab=C}
N 20 0 110 0 {lab=VSS}
N 20 -50 20 -30 {lab=Y_n2}
N 20 30 20 50 {lab=Y_n3}
N -50 100 -20 100 {lab=D}
N 20 100 110 100 {lab=VSS}
N 20 50 20 70 {lab=Y_n3}
N 20 130 20 150 {lab=VSS}
N 210 -300 240 -300 {lab=B}
N 280 -300 370 -300 {lab=VDD}
N 280 -350 280 -330 {lab=VDD}
N 280 -270 280 -250 {lab=Y}
N 470 -300 500 -300 {lab=C}
N 540 -300 630 -300 {lab=VDD}
N 540 -350 540 -330 {lab=VDD}
N 540 -270 540 -250 {lab=Y}
N 730 -300 760 -300 {lab=D}
N 800 -300 890 -300 {lab=VDD}
N 800 -350 800 -330 {lab=VDD}
N 800 -270 800 -250 {lab=Y}
C {ipin.sym} -200 -300 0 0 {name=p0 lab=A}
C {ipin.sym} -200 -270 0 0 {name=p1 lab=B}
C {ipin.sym} -200 -240 0 0 {name=p2 lab=C}
C {ipin.sym} -200 -210 0 0 {name=p3 lab=D}
C {opin.sym} -200 -180 0 0 {name=p4 lab=Y}
C {iopin.sym} -200 -150 0 0 {name=p5 lab=VDD}
C {iopin.sym} -200 -120 0 0 {name=p6 lab=VSS}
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
C {nmos4_n_cp8d.sym} 0 -100 0 0 {name=MN2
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
C {lab_pin.sym} -50 -100 0 0 {name=l7 sig_type=std_logic lab=B}
C {lab_pin.sym} 110 -100 2 0 {name=l8 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -150 2 0 {name=l9 sig_type=std_logic lab=Y_n1}
C {nmos4_n_cp8d.sym} 0 0 0 0 {name=MN3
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
C {lab_pin.sym} -50 0 0 0 {name=l10 sig_type=std_logic lab=C}
C {lab_pin.sym} 110 0 2 0 {name=l11 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -50 2 0 {name=l12 sig_type=std_logic lab=Y_n2}
C {nmos4_n_cp8d.sym} 0 100 0 0 {name=MN4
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
C {lab_pin.sym} -50 100 0 0 {name=l13 sig_type=std_logic lab=D}
C {lab_pin.sym} 110 100 2 0 {name=l14 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 50 2 0 {name=l15 sig_type=std_logic lab=Y_n3}
C {lab_pin.sym} 20 150 2 0 {name=l16 sig_type=std_logic lab=VSS}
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
C {lab_pin.sym} 210 -300 0 0 {name=l17 sig_type=std_logic lab=B}
C {lab_pin.sym} 370 -300 2 0 {name=l18 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 280 -350 2 0 {name=l19 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 280 -250 2 0 {name=l20 sig_type=std_logic lab=Y}
C {pmos4_p_cp8d.sym} 520 -300 0 0 {name=MP3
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
C {lab_pin.sym} 470 -300 0 0 {name=l21 sig_type=std_logic lab=C}
C {lab_pin.sym} 630 -300 2 0 {name=l22 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 540 -350 2 0 {name=l23 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 540 -250 2 0 {name=l24 sig_type=std_logic lab=Y}
C {pmos4_p_cp8d.sym} 780 -300 0 0 {name=MP4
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
C {lab_pin.sym} 730 -300 0 0 {name=l25 sig_type=std_logic lab=D}
C {lab_pin.sym} 890 -300 2 0 {name=l26 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 800 -350 2 0 {name=l27 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 800 -250 2 0 {name=l28 sig_type=std_logic lab=Y}
T {4-input NAND} -200 -480 0 0 0.4 0.4 {}

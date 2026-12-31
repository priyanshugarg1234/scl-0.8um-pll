v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -50 -300 -20 -300 {lab=IBIAS}
N 20 -300 110 -300 {lab=VSS}
N 20 -350 20 -330 {lab=IBIAS}
N 20 -270 20 -250 {lab=nr}
N -50 -200 -20 -200 {lab=VDD}
N 20 -200 110 -200 {lab=VSS}
N 20 -250 20 -230 {lab=nr}
N 20 -170 20 -150 {lab=VSS}
N 210 -300 240 -300 {lab=VSS}
N 280 -300 370 -300 {lab=VDD}
N 280 -350 280 -330 {lab=VDD}
N 280 -270 280 -250 {lab=pr1}
N 210 -200 240 -200 {lab=pbias}
N 280 -200 370 -200 {lab=VDD}
N 280 -250 280 -230 {lab=pr1}
N 280 -170 280 -150 {lab=pbias}
N 210 -100 240 -100 {lab=IBIAS}
N 280 -100 370 -100 {lab=VSS}
N 280 -150 280 -130 {lab=pbias}
N 280 -70 280 -50 {lab=nr2}
N 210 0 240 0 {lab=VDD}
N 280 0 370 0 {lab=VSS}
N 280 -50 280 -30 {lab=nr2}
N 280 30 280 50 {lab=VSS}
N 470 -300 500 -300 {lab=UPB}
N 540 -300 630 -300 {lab=VDD}
N 540 -350 540 -330 {lab=VDD}
N 540 -270 540 -250 {lab=psw}
N 470 -200 500 -200 {lab=pbias}
N 540 -200 630 -200 {lab=VDD}
N 540 -250 540 -230 {lab=psw}
N 540 -170 540 -150 {lab=CPOUT}
N 470 -100 500 -100 {lab=IBIAS}
N 540 -100 630 -100 {lab=VSS}
N 540 -150 540 -130 {lab=CPOUT}
N 540 -70 540 -50 {lab=nsw}
N 470 0 500 0 {lab=DN}
N 540 0 630 0 {lab=VSS}
N 540 -50 540 -30 {lab=nsw}
N 540 30 540 50 {lab=VSS}
C {ipin.sym} -200 -300 0 0 {name=p0 lab=UPB}
C {ipin.sym} -200 -270 0 0 {name=p1 lab=DN}
C {ipin.sym} -200 -240 0 0 {name=p2 lab=IBIAS}
C {opin.sym} -200 -210 0 0 {name=p3 lab=CPOUT}
C {iopin.sym} -200 -180 0 0 {name=p4 lab=VDD}
C {iopin.sym} -200 -150 0 0 {name=p5 lab=VSS}
C {nmos4_n_cp8d.sym} 0 -300 0 0 {name=MN1
W=6u
L=2u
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
C {lab_pin.sym} -50 -300 0 0 {name=l1 sig_type=std_logic lab=IBIAS}
C {lab_pin.sym} 110 -300 2 0 {name=l2 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -350 2 0 {name=l3 sig_type=std_logic lab=IBIAS}
C {nmos4_n_cp8d.sym} 0 -200 0 0 {name=MN2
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
C {lab_pin.sym} -50 -200 0 0 {name=l4 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 110 -200 2 0 {name=l5 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -250 2 0 {name=l6 sig_type=std_logic lab=nr}
C {lab_pin.sym} 20 -150 2 0 {name=l7 sig_type=std_logic lab=VSS}
C {pmos4_p_cp8d.sym} 260 -300 0 0 {name=MP1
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
C {lab_pin.sym} 210 -300 0 0 {name=l8 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 370 -300 2 0 {name=l9 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 280 -350 2 0 {name=l10 sig_type=std_logic lab=VDD}
C {pmos4_p_cp8d.sym} 260 -200 0 0 {name=MP2
W=18u
L=2u
nf=1
mult=1
ad=55.8p
pd=42.2u
as=55.8p
ps=42.2u
nrd=0.1 nrs=0.1
sa=0 sb=0 sd=0
model=p
spiceprefix=M
}
C {lab_pin.sym} 210 -200 0 0 {name=l11 sig_type=std_logic lab=pbias}
C {lab_pin.sym} 370 -200 2 0 {name=l12 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 280 -250 2 0 {name=l13 sig_type=std_logic lab=pr1}
C {nmos4_n_cp8d.sym} 260 -100 0 0 {name=MN3
W=6u
L=2u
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
C {lab_pin.sym} 210 -100 0 0 {name=l14 sig_type=std_logic lab=IBIAS}
C {lab_pin.sym} 370 -100 2 0 {name=l15 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 280 -150 2 0 {name=l16 sig_type=std_logic lab=pbias}
C {nmos4_n_cp8d.sym} 260 0 0 0 {name=MN4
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
C {lab_pin.sym} 210 0 0 0 {name=l17 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 370 0 2 0 {name=l18 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 280 -50 2 0 {name=l19 sig_type=std_logic lab=nr2}
C {lab_pin.sym} 280 50 2 0 {name=l20 sig_type=std_logic lab=VSS}
C {pmos4_p_cp8d.sym} 520 -300 0 0 {name=MP3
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
C {lab_pin.sym} 470 -300 0 0 {name=l21 sig_type=std_logic lab=UPB}
C {lab_pin.sym} 630 -300 2 0 {name=l22 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 540 -350 2 0 {name=l23 sig_type=std_logic lab=VDD}
C {pmos4_p_cp8d.sym} 520 -200 0 0 {name=MP4
W=18u
L=2u
nf=1
mult=1
ad=55.8p
pd=42.2u
as=55.8p
ps=42.2u
nrd=0.1 nrs=0.1
sa=0 sb=0 sd=0
model=p
spiceprefix=M
}
C {lab_pin.sym} 470 -200 0 0 {name=l24 sig_type=std_logic lab=pbias}
C {lab_pin.sym} 630 -200 2 0 {name=l25 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 540 -250 2 0 {name=l26 sig_type=std_logic lab=psw}
C {nmos4_n_cp8d.sym} 520 -100 0 0 {name=MN5
W=6u
L=2u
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
C {lab_pin.sym} 470 -100 0 0 {name=l27 sig_type=std_logic lab=IBIAS}
C {lab_pin.sym} 630 -100 2 0 {name=l28 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 540 -150 2 0 {name=l29 sig_type=std_logic lab=CPOUT}
C {nmos4_n_cp8d.sym} 520 0 0 0 {name=MN6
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
C {lab_pin.sym} 470 0 0 0 {name=l30 sig_type=std_logic lab=DN}
C {lab_pin.sym} 630 0 2 0 {name=l31 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 540 -50 2 0 {name=l32 sig_type=std_logic lab=nsw}
C {lab_pin.sym} 540 50 2 0 {name=l33 sig_type=std_logic lab=VSS}
T {Source-switched charge pump. Icp = I(IBIAS) = 10 uA, 1:1 mirrors with dummy switches.} -200 -480 0 0 0.4 0.4 {}

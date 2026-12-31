v {xschem version=3.4.4 file_version=1.2
}
G {}
K {}
V {}
S {}
E {}
N -50 -300 -20 -300 {lab=vz}
N 20 -300 110 -300 {lab=VSS}
N 20 -350 20 -330 {lab=VSS}
N 20 -270 20 -250 {lab=VSS}
N 210 -300 240 -300 {lab=VCTRL}
N 280 -300 370 -300 {lab=VSS}
N 280 -350 280 -330 {lab=VSS}
N 280 -270 280 -250 {lab=VSS}
N 520 -350 520 -330 {lab=VCTRL}
N 520 -270 520 -250 {lab=r1}
N 520 -250 520 -230 {lab=r1}
N 520 -170 520 -150 {lab=r2}
N 520 -150 520 -130 {lab=r2}
N 520 -70 520 -50 {lab=r3}
N 520 -50 520 -30 {lab=r3}
N 520 30 520 50 {lab=vz}
C {iopin.sym} -200 -300 0 0 {name=p0 lab=VCTRL}
C {iopin.sym} -200 -270 0 0 {name=p1 lab=VSS}
C {nmos4_n_cp8d.sym} 0 -300 0 0 {name=MN1
W=27u
L=27u
nf=1
mult=48
ad=83.7p
pd=60.2u
as=83.7p
ps=60.2u
nrd=0.06667 nrs=0.06667
sa=0 sb=0 sd=0
model=n
spiceprefix=M
}
C {lab_pin.sym} -50 -300 0 0 {name=l1 sig_type=std_logic lab=vz}
C {lab_pin.sym} 110 -300 2 0 {name=l2 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -350 2 0 {name=l3 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 20 -250 2 0 {name=l4 sig_type=std_logic lab=VSS}
C {nmos4_n_cp8d.sym} 260 -300 0 0 {name=MN2
W=27u
L=27u
nf=1
mult=3
ad=83.7p
pd=60.2u
as=83.7p
ps=60.2u
nrd=0.06667 nrs=0.06667
sa=0 sb=0 sd=0
model=n
spiceprefix=M
}
C {lab_pin.sym} 210 -300 0 0 {name=l5 sig_type=std_logic lab=VCTRL}
C {lab_pin.sym} 370 -300 2 0 {name=l6 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 280 -350 2 0 {name=l7 sig_type=std_logic lab=VSS}
C {lab_pin.sym} 280 -250 2 0 {name=l8 sig_type=std_logic lab=VSS}
C {res2_rnw_cp8d.sym} 520 -300 0 0 {name=R1
W=10u
L=80u
model=RNW
mult=1
spiceprefix=X}
C {lab_pin.sym} 520 -350 2 0 {name=l9 sig_type=std_logic lab=VCTRL}
C {res2_rnw_cp8d.sym} 520 -200 0 0 {name=R2
W=10u
L=80u
model=RNW
mult=1
spiceprefix=X}
C {lab_pin.sym} 520 -250 2 0 {name=l10 sig_type=std_logic lab=r1}
C {res2_rnw_cp8d.sym} 520 -100 0 0 {name=R3
W=10u
L=80u
model=RNW
mult=1
spiceprefix=X}
C {lab_pin.sym} 520 -150 2 0 {name=l11 sig_type=std_logic lab=r2}
C {res2_rnw_cp8d.sym} 520 0 0 0 {name=R4
W=10u
L=80u
model=RNW
mult=1
spiceprefix=X}
C {lab_pin.sym} 520 -50 2 0 {name=l12 sig_type=std_logic lab=r3}
C {lab_pin.sym} 520 50 2 0 {name=l13 sig_type=std_logic lab=vz}
T {Second-order loop filter. RNW n-well resistor in series with NMOS-gate capacitor C1; C2 in parallel.} -200 -480 0 0 0.4 0.4 {}

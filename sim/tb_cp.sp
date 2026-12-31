* charge pump UP / DOWN current vs output voltage (slow ramp, settled bias)
.lib work/models.lib NOM
.include pll_top.spice
.options reltol=1e-3
Vdd VDD 0 pwl 0 0 1u 5
Ib1 VDD ib1 pwl 0 0 1u 10u
Ib2 VDD ib2 pwl 0 0 1u 10u
Vu1 u1 0 0
Vd1 d1 0 0
X1 u1 d1 ib1 o1 VDD 0 charge_pump
Vo1 o1 0 pwl 0 0 5u 0 15u 5
Vu2 u2 0 pwl 0 0 1u 5
Vd2 d2 0 pwl 0 0 1u 5
X2 u2 d2 ib2 o2 VDD 0 charge_pump
Vo2 o2 0 pwl 0 0 5u 0 15u 5
.tran 20n 15u uic
.meas tran up_1V  find i(Vo1) at=7u
.meas tran up_2V  find i(Vo1) at=9u
.meas tran up_2V5 find i(Vo1) at=10u
.meas tran up_3V  find i(Vo1) at=11u
.meas tran up_4V  find i(Vo1) at=13u
.meas tran dn_1V  find i(Vo2) at=7u
.meas tran dn_2V  find i(Vo2) at=9u
.meas tran dn_2V5 find i(Vo2) at=10u
.meas tran dn_3V  find i(Vo2) at=11u
.meas tran dn_4V  find i(Vo2) at=13u
.meas tran vib find v(ib1) at=10u
.meas tran vpb find v(x1.pbias) at=10u
.end

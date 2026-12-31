* PLL closed-loop lock: 5 MHz reference, 40 MHz output. Everything inside pll_top is transistor level.
.lib work/models.lib NOM
.include pll_top.spice
.options reltol=2e-3
.temp 27
.param vdd=5
Vdd VDD 0 pwl 0 0 100n {vdd}
Vss VSS 0 0
Ib VDD IBIAS pwl 0 0 200n 10u
Vref REF 0 pulse(0 {vdd} 300n 2n 2n 98n 200n)
Xpll REF IBIAS CLKOUT VCTRL FB VDD VSS pll_top
CL CLKOUT 0 200f
.save v(ref) v(fb) v(vctrl) v(clkout) v(xpll.upb) v(xpll.dn) i(vdd)
.tran 0.5n 30u uic
.end

* VCO tuning curve
.lib work/models.lib NOM
.include pll_top.spice
.options reltol=2e-3
.param vctl=2.5
Vdd VDD 0 pwl 0 0 5n 5
Vc vctrl 0 {vctl}
X1 vctrl clk VDD 0 vco
C1 clk 0 100f
.ic v(x1.o1)=0 v(x1.o3)=0
.tran 0.2n 300n uic
.meas tran t1 when v(clk)=2.5 rise=2
.meas tran t2 when v(clk)=2.5 rise=5
.meas tran freq_MHz param='3/(t2-t1)/1e6'
.meas tran iavg avg i(Vdd) from=100n to=300n
.end

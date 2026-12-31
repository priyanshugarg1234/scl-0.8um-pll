import os, sys, numpy as np, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
os.chdir(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'sim')); from analyze import raw, edges
P, S = raw('work/pll_pex.raw'), raw('work/pll_nom.raw')
fig, a = plt.subplots(3, 1, figsize=(10, 9), constrained_layout=True)
for D, n, c in ((S, 'Schematic', '#8a8f98'), (P, 'Post-layout', '#1f5fbf')):
    t = D['time']; a[0].plot(t * 1e6, D['v(vctrl)'], color=c, label=n, lw=1.6)
    o = edges(t, D['v(clkout)'], 2.5); a[1].plot(o[8:] * 1e6, 8 / (o[8:] - o[:-8]) / 1e6, color=c, label=n, lw=1.2)
a[0].set(title='Control voltage while locking', ylabel='VCTRL (V)', xlabel='Time (µs)', xlim=(0, 30)); a[0].legend(frameon=False)
a[1].axhline(40, color='k', ls=':', lw=1); a[1].set(title='Output frequency (8-cycle average)', ylabel='MHz', xlabel='Time (µs)', xlim=(0, 30))
t = P['time']; m = (t > 29.3e-6) & (t < 29.8e-6)
for k, (v, n) in enumerate((('v(ref)', 'REF 5 MHz'), ('v(fb)', 'FB = CLKOUT/8'), ('v(clkout)', 'CLKOUT 40 MHz'))):
    a[2].plot(t[m] * 1e6, P[v][m] + 6.5 * (2 - k), lw=1.2); a[2].text(29.302, 6.5 * (2 - k) + 5.3, n, fontsize=9)
a[2].set(title='Locked waveforms, post-layout (each trace 0 to 5 V)', xlabel='Time (µs)', yticks=[], ylim=(-0.7, 19.5))
for x in a: x.spines[['top', 'right']].set_visible(False)
fig.savefig('../reports/pll_lock.png', dpi=130)

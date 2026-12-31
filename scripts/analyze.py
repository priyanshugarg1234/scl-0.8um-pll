"""Read an ngspice raw file and report lock behaviour."""
import sys, numpy as np
trapz = getattr(np, "trapezoid", None) or np.trapz   # NumPy 2.x or 1.x
def raw(fn):
    d = open(fn, 'rb').read(); i = d.index(b'Binary:\n'); h = d[:i].decode('latin1').splitlines()
    nv = int([l for l in h if l.startswith('No. Variables')][0].split(':')[1]); k = [n for n, l in enumerate(h) if l.startswith('Variables:')][0]
    names = [l.split()[1].lower() for l in h[k+1:k+1+nv]]
    a = np.frombuffer(d[i+8:], dtype='<f8'); a = a[:len(a)//nv*nv].reshape(-1, nv)
    return {n: a[:, j] for j, n in enumerate(names)}
def edges(t, v, th, rise=True):
    s = v > th; k = np.where((~s[:-1] & s[1:]) if rise else (s[:-1] & ~s[1:]))[0]
    return t[k] + (th - v[k]) * (t[k+1] - t[k]) / (v[k+1] - v[k])
def report(fn, vdd=5.0, tol=0.01):
    D = raw(fn); t = D['time']; th = vdd / 2; o = edges(t, D['v(clkout)'], th)
    r = {}
    N = 40; f = N / (o[N:] - o[:-N]); tm = o[N:]                      # frequency averaged over 40 output cycles
    good = np.abs(f / 40e6 - 1) < tol; bad = np.where(~good)[0]
    r['locked'] = bool(good[-1]); r['tlock_us'] = (tm[bad[-1] + 1] if len(bad) and bad[-1] + 1 < len(tm) else np.nan) * 1e6
    T = t[-1]; oo = o[o > T - 4e-6]; r['fout_MHz'] = (len(oo) - 1) / (oo[-1] - oo[0]) / 1e6
    m = t > T - 4e-6; vc = np.interp(np.arange(T - 4e-6, T, 1e-9), t, D['v(vctrl)']); r['vctrl'] = vc.mean(); r['ripple_mVpp'] = np.ptp(vc) * 1e3
    p = np.diff(oo) * 1e12; r['period_pkpk_ps'] = np.ptp(p); r['period_rms_ps'] = p.std()
    a = edges(t, D['v(ref)'], th, False); b = edges(t, D['v(fb)'], th, False); a = a[(a > T - 4e-6) & (a < T - 3e-7)]
    r['static_phase_ns'] = float(np.mean([b[np.argmin(abs(b - x))] - x for x in a]) * 1e9)
    i = -D['i(vdd)']; r['idd_mA'] = float(trapz(i[m], t[m]) / (t[m][-1] - t[m][0]) * 1e3); r['vctrl_max'] = float(D['v(vctrl)'].max())
    return r
if __name__ == '__main__':
    for f in sys.argv[1:]:
        print(f, {k: (round(float(v), 3) if not isinstance(v, bool) else v) for k, v in report(f, float(5)).items()})

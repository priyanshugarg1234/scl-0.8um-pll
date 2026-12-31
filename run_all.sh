#!/bin/bash
# Rebuild everything: schematics -> netlist -> layout -> DRC/LVS -> Magic extraction -> netgen -> simulations
# Usage:  export PDK_ROOT=/path/to/open_source_scl_cp8d/open_pdks ; bash run_all.sh
set -e; : "${PDK_ROOT:?set PDK_ROOT to .../open_source_scl_cp8d/open_pdks}"; export PDK_ROOT PDK=${PDK:-scl_cp8d} OMP_NUM_THREADS=1
cd "$(dirname "$0")"; mkdir -p sim/work reports layout; cp sim/spiceinit.txt sim/.spiceinit
bash scripts/mkmodels.sh; bash scripts/netlist.sh; python3 scripts/gen_layout.py
bash scripts/drc_lvs.sh | tee reports/drc_lvs_summary.txt
bash scripts/pex.sh > /dev/null; bash scripts/netgen_lvs.sh | tee -a reports/drc_lvs_summary.txt
cd sim; sed 's/fF /f /' work/ext/pexc.spice > pll_top_pex.spice
ngspice -b tb_cp.sp 2>&1 | grep -E '^(up|dn)_' | tee ../reports/charge_pump.txt
for v in 1.5 2.0 2.5 3.0 3.5 4.0; do sed "s/vctl=2.5/vctl=$v/; s/300n/1500n/g" tb_vco.sp > work/v.sp; echo "VCO $v V: $(ngspice -b work/v.sp 2>&1 | grep ^freq)"; done | tee ../reports/vco_tuning_schematic.txt
ngspice -b -r work/pll_nom.raw tb_pll.sp > work/nom.log 2>&1; ngspice -b -r work/pll_pex.raw tb_pll_pex.sp > work/pex.log 2>&1
python3 ../scripts/analyze.py work/pll_nom.raw work/pll_pex.raw | tee ../reports/pll_results.txt; python3 ../scripts/plots.py || echo "Plot skipped (optional: needs matplotlib)"

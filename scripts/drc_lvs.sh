#!/bin/bash
# SCL KLayout DRC and LVS decks, unmodified, on layout/pll_top.gds
: "${PDK_ROOT:?}"; PDK=${PDK:-scl_cp8d}; T=$PDK_ROOT/$PDK/libs.tech/klayout/tech
cd "$(dirname "$0")/../layout"; W=../sim/work; mkdir -p $W ../reports
G=$PWD/${1:-pll_top.gds}
klayout -b -rd input=$G -rd top_cell=pll_top -rd report1=$PWD/../reports/drc.lyrdb -r $T/drc/cp8d_drc.drc > ../reports/drc.log 2>&1
python3 - <<'P'
import klayout.rdb as r
d=r.ReportDatabase('x'); d.load('../reports/drc.lyrdb'); n=0
for c in d.each_category():
    if c.num_items(): print('DRC', c.num_items(), c.name()); n+=c.num_items()
print('DRC categories', sum(1 for _ in d.each_category()), 'violations', n)
P
{ cat ../sim/pll_top.spice; echo ".include $PDK_ROOT/$PDK/libs.ref/scl_tests/cs_amp/res_model.subckt"; echo .end; } > $W/pll_top.cdl
klayout -b -rd input=$G -rd top_cell=pll_top -rd schematic1=$PWD/$W/pll_top.cdl -rd report=$PWD/../reports/pll_top.lvsdb -rd target_netlist1=$PWD/../reports/pll_top_extracted.cir -r $T/lvs/lvs_os_scl_cp8d.lvs > ../reports/lvs.log 2>&1
grep -iE 'match|error|warn' ../reports/lvs.log | sort | uniq -c | head

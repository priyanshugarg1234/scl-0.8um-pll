#!/bin/bash
# Independent LVS: Magic-extracted layout vs Xschem netlist, using netgen
cd "$(dirname "$0")/../sim/work"
B=$'\n.subckt RNW 1 2 W=10u L=10u\n.ends\n'
{ cat ext/lvs.spice; echo "$B"; } > lay.spice; { cat ../pll_top.spice; echo "$B"; } > sch.spice
netgen-lvs -batch lvs "lay.spice pll_top" "sch.spice pll_top" ../../scripts/netgen_setup.tcl ../../reports/netgen_lvs.txt > ../../reports/netgen.log 2>&1
tail -4 ../../reports/netgen_lvs.txt

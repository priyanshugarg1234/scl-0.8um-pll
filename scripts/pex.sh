#!/bin/bash
# Magic parasitic extraction (SCL tech file), then a flat post-layout netlist: sim/pll_top_pex.spice ; also saves layout/pll_top.mag
: "${PDK_ROOT:?}"; PDK=${PDK:-scl_cp8d}; cd "$(dirname "$0")/../sim/work"; mkdir -p ext; cd ext
magic -dnull -noconsole -norcfile -T $PDK_ROOT/$PDK/libs.tech/magic/SCL_CP8D.tech > ../../../reports/magic.log 2>&1 <<M
crashbackups stop
drc off
gds read ../../../layout/pll_top.gds
load pll_top
save pll_top
select top cell
extract path .
extract halo 0
extract all
ext2spice scale off
ext2spice short none
ext2spice merge none
ext2spice subcircuits top on
ext2spice format ngspice
ext2spice cthresh infinite
ext2spice rthresh infinite
ext2spice -p . -o lvs.spice
ext2spice cthresh 0.01
ext2spice -p . -o pexc.spice
quit -noprompt
M
cp pll_top.mag ../../../layout/ ; ls -l

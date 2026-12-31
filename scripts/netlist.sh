#!/bin/bash
# circuits.py -> xschem schematics -> SPICE netlist (sim/pll_top.spice)
cd "$(dirname "$0")"; : "${PDK_ROOT:?}"; export PDK=${PDK:-scl_cp8d}
python3 gen_xschem.py && python3 gen_tb.py && cd ../xschem
xvfb-run -a xschem --rcfile xschemrc --tcl 'set top_is_subckt 1' -n -s -q -x pll_top.sch 2>&1 | grep -iE 'error|missing'
sed -i -e '/^\.end$/d' -e 's/^\*\*\.subckt/.subckt/; s/^\*\*\.ends/.ends/' ../sim/pll_top.spice; ls -l ../sim/pll_top.spice

#!/bin/bash
# Make a copy of the PDK header.lib with $PDK_ROOT/$PDK expanded (ngspice does not expand them inside .include)
: "${PDK_ROOT:?set PDK_ROOT to .../open_source_scl_cp8d/open_pdks}"; : "${PDK:=scl_cp8d}"
D="$(cd "$(dirname "$0")/.." && pwd)/sim/work"; mkdir -p "$D"
sed -e "s#\$PDK_ROOT#$PDK_ROOT#g; s#\$PDK#$PDK#g" "$PDK_ROOT/$PDK/libs.tech/ngpsice/model/hspice/models49/header.lib" > "$D/models.lib"

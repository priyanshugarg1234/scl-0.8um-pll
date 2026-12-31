# Minimal netgen setup for SCL CP8D (the PDK does not ship one). Compares connectivity and W/L.
permute default
foreach m {n p} {
  foreach c {1 2} {
    set d "-circuit$c $m"
    if {![catch {model $d}]} {}
    permute "$d" drain source
    permute "$d" 1 3
    property "$d" parallel enable
    property "$d" parallel {l critical} {w add}
    property "$d" remove as ad ps pd nrd nrs
    property "$d" tolerance {w 0.01} {l 0.01}
  }
}
foreach c {1 2} { catch {permute "-circuit$c RNW" 1 2}; catch {property "-circuit$c RNW" tolerance {w 0.01} {l 0.01}} ; catch {property "-circuit$c RNW" remove m} }

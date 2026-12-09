add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {^VDD$} -power
add_global_connection -net {VDD} -inst_pattern {.*} -pin_pattern {^VNW$} -power
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {^VSS$} -ground
add_global_connection -net {VSS} -inst_pattern {.*} -pin_pattern {^VPW$} -ground
global_connect
set_voltage_domain -name {CORE} -power {VDD} -ground {VSS}
define_pdn_grid -name {grid} -voltage_domains {CORE}
add_pdn_stripe -grid {grid} -layer {MET1} -width {0.18} -followpins
add_pdn_stripe -grid {grid} -layer {MET5} -width {0.40} -pitch {10.0} -offset {2.0}
add_pdn_stripe -grid {grid} -layer {T4M2} -width {0.80} -pitch {10.0} -offset {2.0}
add_pdn_connect -grid {grid} -layers {MET1 MET5}
add_pdn_connect -grid {grid} -layers {MET5 T4M2}
pdngen

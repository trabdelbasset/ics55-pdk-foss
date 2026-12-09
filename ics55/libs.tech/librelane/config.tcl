set ::env(PROCESS) 55
set ::env(DEF_UNITS_PER_MICRON) 1000

if { ![info exist ::env(STD_CELL_LIBRARY)] } {
    set ::env(STD_CELL_LIBRARY) ics55_stdcell
}

if { ![info exist ::env(PAD_CELL_LIBRARY)] } {
    set ::env(PAD_CELL_LIBRARY) ics55_io
}

set ::env(PRIMARY_GDSII_STREAMOUT_TOOL) "klayout"

set ::env(VDD_PIN) "VDD"
set ::env(GND_PIN) "VSS"
set ::env(VDD_PIN_VOLTAGE) "1.20"
set ::env(GND_PIN_VOLTAGE) "0.00"
set ::env(SCL_POWER_PINS) "VDD VNW"
set ::env(SCL_GROUND_PINS) "VSS VPW"

set ::env(TECH_LEF) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/parasitics/techLEF/N551P6M_ecos.lef"
set ::env(TECH_LEF_MIN) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/parasitics/techLEF/N551P6M_ecos.lef"
set ::env(TECH_LEF_MAX) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/parasitics/techLEF/N551P6M_ecos.lef"
set ::env(TECH_LEFS) [dict create \
    "nom_*" "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/parasitics/techLEF/N551P6M_ecos.lef" \
    "min_*" "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/parasitics/techLEF/N551P6M_ecos.lef" \
    "max_*" "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/parasitics/techLEF/N551P6M_ecos.lef" \
]

set ::env(CELL_LEFS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/lef/ICsprout55_9TSVT_basic.lef"
set ::env(CELL_GDS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/gds/ICsprout55_9TSVT_basic.gds"
set ::env(CELL_VERILOG_MODELS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/verilog/ICsprout55_9TSVT_basic.v"
set ::env(CELL_SPICE_MODELS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/cdl/ICsprout55_9TSVT_basic.cdl"
set ::env(CELL_CDLS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/cdl/ICsprout55_9TSVT_basic.cdl"

set ::env(MAGICRC) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/magic/ics55.magicrc"
set ::env(MAGIC_TECH) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/magic/ics55.tech"
set ::env(MAGIC_PDK_SETUP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/magic/ics55.tcl"
set ::env(NETGEN_SETUP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/netgen/ics55_setup.tcl"

set ::env(KLAYOUT_TECH) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/tech/ics55.lyt"
set ::env(KLAYOUT_PROPERTIES) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/tech/ics55.lyp"
set ::env(KLAYOUT_DEF_LAYER_MAP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/tech/ics55.map"
set ::env(KLAYOUT_DRC_RUNSET) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/tech/drc/ics55.drc"
set ::env(KLAYOUT_ANTENNA_RUNSET) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/tech/drc/ics55_ant.drc"
set ::env(KLAYOUT_LVS_SCRIPT) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/klayout/tech/lvs/ics55.lvs"

set ::env(FP_TAPCELL_DIST) 14
set ::env(FP_TRACKS_INFO) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/$::env(STD_CELL_LIBRARY)/tracks.info"
set ::env(SYNTH_EXCLUDED_CELL_FILE) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/$::env(STD_CELL_LIBRARY)/synth_exclude.cells"
set ::env(PNR_EXCLUDED_CELL_FILE) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/$::env(STD_CELL_LIBRARY)/pnr_exclude.cells"

set ::env(PDN_RAIL_LAYER) "MET1"
set ::env(PDN_RAIL_OFFSET) 0
set ::env(PDN_VERTICAL_LAYER) "MET4"
set ::env(PDN_HORIZONTAL_LAYER) "MET5"
set ::env(PDN_VWIDTH) 0.40
set ::env(PDN_HWIDTH) 0.40
set ::env(PDN_VSPACING) 1.0
set ::env(PDN_HSPACING) 1.0
set ::env(PDN_VPITCH) 10.0
set ::env(PDN_HPITCH) 10.0
set ::env(PDN_VOFFSET) 2.0
set ::env(PDN_HOFFSET) 2.0
set ::env(PDN_CORE_RING_VWIDTH) 0.80
set ::env(PDN_CORE_RING_HWIDTH) 0.80
set ::env(PDN_CORE_RING_VSPACING) 0.80
set ::env(PDN_CORE_RING_HSPACING) 0.80
set ::env(PDN_CORE_RING_VOFFSET) 1.0
set ::env(PDN_CORE_RING_HOFFSET) 1.0

set ::env(IO_PIN_H_LAYER) "MET3"
set ::env(IO_PIN_V_LAYER) "MET2"
set ::env(GRT_LAYER_ADJUSTMENTS) "0.00,0.00,0.00,0.00,0.00,0.00,0.00"
set ::env(RT_MIN_LAYER) "MET2"
set ::env(RT_MAX_LAYER) "T4M2"

set ::env(RCX_RULES) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/ics55_rcx_patterns.rules"
set ::env(RCX_RULES_MIN) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/openroad/rcx/ics55_rcx_patterns_cbest.rules"
set ::env(RCX_RULES_MAX) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/openroad/rcx/ics55_rcx_patterns_cworst.rules"
set ::env(RCX_RULESETS) [dict create \
    "nom_*" "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/openroad/rcx/ics55_rcx_patterns_typ.rules" \
    "min_*" "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/openroad/rcx/ics55_rcx_patterns_cbest.rules" \
    "max_*" "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/openroad/rcx/ics55_rcx_patterns_cworst.rules" \
]

set ::env(VIAS_R) [dict create]
dict set ::env(VIAS_R) "*" CT res 30.0E-3
dict set ::env(VIAS_R) "*" VIA1 res 2.0E-3
dict set ::env(VIAS_R) "*" VIA2 res 2.0E-3
dict set ::env(VIAS_R) "*" VIA3 res 2.0E-3
dict set ::env(VIAS_R) "*" VIA4 res 2.0E-3
dict set ::env(VIAS_R) "*" T4V2 res 0.25E-3
dict set ::env(VIAS_R) "*" RV res 0.08E-3

set ::env(CELL_LEFS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_lvt/lef/ICsprout55_9TLVT_basic.lef"
set ::env(CELL_GDS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_lvt/gds/ICsprout55_9TLVT_basic.gds"
set ::env(CELL_VERILOG_MODELS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_lvt/verilog/ICsprout55_9TLVT_basic.v"
set ::env(CELL_SPICE_MODELS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_lvt/cdl/ICsprout55_9TLVT_basic.cdl"
set ::env(CELL_CDLS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_lvt/cdl/ICsprout55_9TLVT_basic.cdl"

set ::env(CELL_LIBS) [dict create]
dict set ::env(CELL_LIBS) nom_tt_1p2V_25C "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_lvt/liberty/ICsprout55_9TLVT_tt_v1p2_25c_basic_nldm.lib"
dict set ::env(CELL_LIBS) max_ss_1p08V_125C "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_lvt/liberty/ICsprout55_9TLVT_ss_v1p08_125c_basic_nldm.lib"
dict set ::env(CELL_LIBS) min_ff_1p32V_m40C "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_lvt/liberty/ICsprout55_9TLVT_ff_v1p32_-40c_basic_nldm.lib"

set ::env(STA_CORNERS) "nom_tt_1p2V_25C max_ss_1p08V_125C min_ff_1p32V_m40C"
set ::env(DEFAULT_CORNER) "nom_tt_1p2V_25C"
set ::env(TIMING_VIOLATION_CORNERS) "*"

set ::env(SYNTH_LATCH_MAP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/ics55_stdcell_lvt/latch_map.v"
set ::env(SYNTH_MUX_MAP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/ics55_stdcell_lvt/mux2_map.v"
set ::env(SYNTH_MUX4_MAP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/ics55_stdcell_lvt/mux4_map.v"
set ::env(SYNTH_TRISTATE_MAP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/ics55_stdcell_lvt/tribuff_map.v"

set ::env(PLACE_SITE) "SC9T_site"
set ::env(PLACE_SITE_WIDTH) 0.20
set ::env(PLACE_SITE_HEIGHT) 1.80

set ::env(WELLTAP_CELL) "TAPX1_9TLVT"
set ::env(ENDCAP_CELL) "TAPX1_9TLVT"

set ::env(SYNTH_DRIVING_CELL) "BUFX4_9TLVT"
set ::env(SYNTH_DRIVING_CELL_PIN) "Y"
set ::env(OUTPUT_CAP_LOAD) "6.0"
set ::env(SYNTH_MIN_BUF_PORT) "BUFX1_9TLVT A Y"
set ::env(SYNTH_TIEHI_PORT) "TIEHIX1_9TLVT Y"
set ::env(SYNTH_TIELO_PORT) "TIELOX1_9TLVT Y"

set ::env(FILL_CELLS) "FILL32_9TLVT FILL16_9TLVT FILL8_9TLVT FILL4_9TLVT FILL2_9TLVT FILL1_9TLVT"
set ::env(DECAP_CELLS) "FILLCAP32_9TLVT FILLCAP16_9TLVT FILLCAP8_9TLVT FILLCAP4_9TLVT"
set ::env(DIODE_CELL) "ANTENNAX1_9TLVT/A"
set ::env(GPL_CELL_PADDING) 0
set ::env(DPL_CELL_PADDING) 0
set ::env(CELL_PAD_EXCLUDE) "FILL*_9TLVT FILLCAP*_9TLVT TAP*_9TLVT"

set ::env(PDN_RAIL_WIDTH) 0.30

set ::env(CTS_ROOT_BUFFER) "CLKBUFX4_9TLVT"
set ::env(CTS_CLK_BUFFERS) "CLKBUFX1_9TLVT CLKBUFX2_9TLVT CLKBUFX4_9TLVT CLKBUFX8_9TLVT"

set ::env(MAX_FANOUT_CONSTRAINT) 10
set ::env(CLOCK_UNCERTAINTY_CONSTRAINT) 0.25
set ::env(CLOCK_TRANSITION_CONSTRAINT) 0.15
set ::env(TIME_DERATING_CONSTRAINT) 5
set ::env(IO_DELAY_CONSTRAINT) 20

set ::env(TRISTATE_CELLS) "TBUFX*_9TLVT"
set ::env(HEURISTIC_ANTENNA_THRESHOLD) 90

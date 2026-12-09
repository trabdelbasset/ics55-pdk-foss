set ::env(CELL_LEFS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/lef/ICsprout55_9TSVT_basic.lef"
set ::env(CELL_GDS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/gds/ICsprout55_9TSVT_basic.gds"
set ::env(CELL_VERILOG_MODELS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/verilog/ICsprout55_9TSVT_basic.v"
set ::env(CELL_SPICE_MODELS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/cdl/ICsprout55_9TSVT_basic.cdl"
set ::env(CELL_CDLS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/cdl/ICsprout55_9TSVT_basic.cdl"

set ::env(CELL_LIBS) [dict create]
dict set ::env(CELL_LIBS) nom_tt_1p2V_25C "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/liberty/ICsprout55_9TSVT_tt_v1p2_25c_basic_nldm.lib"
dict set ::env(CELL_LIBS) max_ss_1p08V_125C "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/liberty/ICsprout55_9TSVT_ss_v1p08_125c_basic_nldm.lib"
dict set ::env(CELL_LIBS) min_ff_1p32V_m40C "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/ics55_stdcell_svt/liberty/ICsprout55_9TSVT_ff_v1p32_-40c_basic_nldm.lib"

set ::env(STA_CORNERS) "nom_tt_1p2V_25C max_ss_1p08V_125C min_ff_1p32V_m40C"
set ::env(DEFAULT_CORNER) "nom_tt_1p2V_25C"
set ::env(TIMING_VIOLATION_CORNERS) "*"

set ::env(SYNTH_LATCH_MAP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/ics55_stdcell/latch_map.v"
set ::env(SYNTH_MUX_MAP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/ics55_stdcell/mux2_map.v"
set ::env(SYNTH_MUX4_MAP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/ics55_stdcell/mux4_map.v"
set ::env(SYNTH_TRISTATE_MAP) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/ics55_stdcell/tribuff_map.v"

set ::env(PLACE_SITE) "SC9T_site"
set ::env(PLACE_SITE_WIDTH) 0.20
set ::env(PLACE_SITE_HEIGHT) 1.80

set ::env(WELLTAP_CELL) "TAPX1_9TSVT"
set ::env(ENDCAP_CELL) "TAPX1_9TSVT"

set ::env(SYNTH_DRIVING_CELL) "BUFX4_9TSVT"
set ::env(SYNTH_DRIVING_CELL_PIN) "Y"
set ::env(OUTPUT_CAP_LOAD) "6.0"
set ::env(SYNTH_MIN_BUF_PORT) "BUFX1_9TSVT A Y"
set ::env(SYNTH_TIEHI_PORT) "TIEHIX1_9TSVT Y"
set ::env(SYNTH_TIELO_PORT) "TIELOX1_9TSVT Y"

set ::env(FILL_CELLS) "FILL32_9TSVT FILL16_9TSVT FILL8_9TSVT FILL4_9TSVT FILL2_9TSVT FILL1_9TSVT"
set ::env(DECAP_CELLS) "FILLCAP32_9TSVT FILLCAP16_9TSVT FILLCAP8_9TSVT FILLCAP4_9TSVT"
set ::env(DIODE_CELL) "ANTENNAX1_9TSVT/A"
set ::env(GPL_CELL_PADDING) 0
set ::env(DPL_CELL_PADDING) 0
set ::env(CELL_PAD_EXCLUDE) "FILL*_9TSVT FILLCAP*_9TSVT TAP*_9TSVT"

set ::env(PDN_RAIL_WIDTH) 0.30

set ::env(CTS_ROOT_BUFFER) "CLKBUFX4_9TSVT"
set ::env(CTS_CLK_BUFFERS) "CLKBUFX1_9TSVT CLKBUFX2_9TSVT CLKBUFX4_9TSVT CLKBUFX8_9TSVT"

set ::env(MAX_FANOUT_CONSTRAINT) 10
set ::env(CLOCK_UNCERTAINTY_CONSTRAINT) 0.25
set ::env(CLOCK_TRANSITION_CONSTRAINT) 0.15
set ::env(TIME_DERATING_CONSTRAINT) 5
set ::env(IO_DELAY_CONSTRAINT) 20

set ::env(TRISTATE_CELLS) "TBUFX*_9TSVT"
set ::env(HEURISTIC_ANTENNA_THRESHOLD) 90

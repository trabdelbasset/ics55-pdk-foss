set ::env(PAD_LEFS) "\
    $::env(PDK_ROOT)/$::env(PDK)/libs.ref/$::env(PAD_CELL_LIBRARY)/lef/IC055L_GPIO3P3V_CDG_6M.lef \
    $::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/$::env(PAD_CELL_LIBRARY)/ics55_bondpad.lef \
"
set ::env(PAD_GDS) "\
    $::env(PDK_ROOT)/$::env(PDK)/libs.ref/$::env(PAD_CELL_LIBRARY)/gds/IC055L_GPIO3P3V_CDG_6M_0901.gds \
    $::env(PDK_ROOT)/$::env(PDK)/libs.ref/$::env(PAD_CELL_LIBRARY)/gds/IC055L_PAD_1P6M_5IM_T4M2.gds \
"
set ::env(PAD_VERILOG_MODELS) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/$::env(PAD_CELL_LIBRARY)/ics55_io_blackbox.v"
set ::env(PAD_SPICE_MODELS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/$::env(PAD_CELL_LIBRARY)/cdl/IC055L_GPIO3P3V_CDG.cdl"
set ::env(PAD_CDLS) "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/$::env(PAD_CELL_LIBRARY)/cdl/IC055L_GPIO3P3V_CDG.cdl"

set ::env(PAD_SITE_NAME) "IOSite"
set ::env(PAD_CORNER_SITE_NAME) "CornerSite"

set ::env(PAD_LIBS) [dict create]
dict set ::env(PAD_LIBS) nom_tt_1p2V_25C "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/$::env(PAD_CELL_LIBRARY)/liberty/ic055l_gpio3p3v_cdg_tt_v1p20_v3p30_25c_nldm.lib"
dict set ::env(PAD_LIBS) max_ss_1p08V_125C "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/$::env(PAD_CELL_LIBRARY)/liberty/ic055l_gpio3p3v_cdg_ss_v1p08_v2p97_125c_nldm.lib"
dict set ::env(PAD_LIBS) min_ff_1p32V_m40C "$::env(PDK_ROOT)/$::env(PDK)/libs.ref/$::env(PAD_CELL_LIBRARY)/liberty/ic055l_gpio3p3v_cdg_ff_v1p32_v3p63_m40c_nldm.lib"

set ::env(PAD_CORNER) "PCORNER"
set ::env(PAD_FILLERS) "PFILL10 PFILL5 PFILL2 PFILL1 PFILL01 PFILL001 PFILL0005 PFILL0001"

set ::env(PAD_BONDPAD_NAME) "PAD_P50_DUP_LINE_B"
set ::env(PAD_BONDPAD_WIDTH) "30"
set ::env(PAD_BONDPAD_HEIGHT) "119.5"
set ::env(PAD_BONDPAD_OFFSETS) [dict create]
dict set ::env(PAD_BONDPAD_OFFSETS) "^P(DBSDU|DISDU|VDD|VSS|ANA2)" "0.0, 0.0"

set ::env(PAD_EDGE_SPACING) "30"
set ::env(PAD_CFG) "$::env(PDK_ROOT)/$::env(PDK)/libs.tech/librelane/$::env(PAD_CELL_LIBRARY)/pad_cfg.tcl"

source $::env(SCRIPTS_DIR)/openroad/common/pad_cfg.tcl

set block [ord::get_db_block]
set term_masters [dict create \
    PDBSDU PAD \
    PDISDU PAD \
    PANA2 PAD \
    PANA2C PAD \
    PANA2I PAD \
]
foreach side {PAD_SOUTH PAD_EAST PAD_NORTH PAD_WEST} {
    if { ![info exists ::env($side)] } { continue }
    foreach inst_name $::env($side) {
        set inst [$block findInst $inst_name]
        if { $inst == "NULL" } { continue }
        set mname [[$inst getMaster] getName]
        if { [dict exists $term_masters $mname] } {
            set pname [dict get $term_masters $mname]
            place_io_terminals -allow_non_top_layer ${inst_name}/${pname}
        }
    }
}

set -euo pipefail
PDK_ROOT="${PDK_ROOT:-/pdk}"
WORK="/tmp/ics55_digital_qa"
rm -rf "$WORK" && mkdir -p "$WORK"
cd "$WORK"

cat > "$WORK/counter8.v" << "EOF"
module counter8(input clk, input rst_n, input en, output reg [7:0] q);
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) q <= 8'd0;
    else if (en) q <= q + 8'd1;
  end
endmodule
EOF

LIB="$PDK_ROOT/ics55/libs.ref/ics55_stdcell_svt/liberty/ICsprout55_9TSVT_ss_v1p08_125c_basic_nldm.lib"
TLEF="$PDK_ROOT/ics55/libs.tech/parasitics/techLEF/N551P6M_ecos.lef"
CLEF="$PDK_ROOT/ics55/libs.ref/ics55_stdcell_svt/lef/ICsprout55_9TSVT_basic.lef"

yosys -q -p "
read_verilog $WORK/counter8.v
synth -top counter8
dfflibmap -liberty $LIB
abc -liberty $LIB
clean
write_verilog -noattr $WORK/counter8_syn.v
"

openroad -exit << EOF > "$WORK/openroad.log" 2>&1
read_lef $TLEF
read_lef $CLEF
read_liberty $LIB
read_verilog $WORK/counter8_syn.v
link_design counter8
create_clock -name clk -period 5.0 [get_ports clk]
initialize_floorplan -utilization 45 -aspect_ratio 1.0 -core_space 4.0 -site SC9T_site
source $PDK_ROOT/ics55/libs.tech/openroad/make_tracks.tcl
source $PDK_ROOT/ics55/libs.tech/openroad/tapcell.tcl
source $PDK_ROOT/ics55/libs.tech/openroad/pdn.tcl
place_pins -hor_layers MET3 -ver_layers MET2
global_placement -density 0.65
detailed_placement
clock_tree_synthesis -buf_list {CLKBUFX1_9TSVT CLKBUFX2_9TSVT CLKBUFX4_9TSVT} -root_buf CLKBUFX2_9TSVT
detailed_placement
filler_placement {FILL32_9TSVT FILL16_9TSVT FILL8_9TSVT FILL4_9TSVT FILL2_9TSVT FILL1_9TSVT}
set_routing_layers -signal MET2-T4M2 -clock MET2-MET5
global_route
detailed_route -output_drc $WORK/counter8_dr.rpt
define_process_corner -ext_model_index 0 typ
extract_parasitics -ext_model_file $PDK_ROOT/ics55/libs.tech/openroad/rcx/ics55_rcx_patterns_typ.rules
write_spef $WORK/counter8_typ.spef
read_spef $WORK/counter8_typ.spef
report_wns
report_tns
report_power
extract_parasitics -ext_model_file $PDK_ROOT/ics55/libs.tech/openroad/rcx/ics55_rcx_patterns_cworst.rules
write_spef $WORK/counter8_cworst.spef
write_def $WORK/counter8.def
EOF

DR_VIOL=$(wc -l < "$WORK/counter8_dr.rpt")
test "$DR_VIOL" -eq 0
grep -q "wns max 0.00" "$WORK/openroad.log"
grep -q "^\*D_NET" "$WORK/counter8_typ.spef"
grep -q "^\*D_NET" "$WORK/counter8_cworst.spef"
echo "DIGITAL_QA: DR=0 WNS=0.00 SPEF(TYP+CWORST)=OK PASS"

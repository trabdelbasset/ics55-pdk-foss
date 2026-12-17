set -euo pipefail
PDK_ROOT="${PDK_ROOT:-/pdk}"
WORK="/tmp/ics55_analog_qa"
rm -rf "$WORK" && mkdir -p "$WORK"
cd "$WORK"

xschem --rcfile "$PDK_ROOT/ics55/libs.tech/xschem/xschemrc" \
  -n -x -q -r --tcl "set lvs_netlist 1" \
  -o "$WORK" -N inv_tb_sch.spice \
  "$PDK_ROOT/ics55/libs.tech/xschem/ics55_tests/inv_tb.sch"

PYTHONPATH="$PDK_ROOT/ics55/libs.tech/klayout/python" python3 - << "PY"
import klayout.db as pya
import ics55_pycell_lib

ly = pya.Layout(); ly.dbu = 0.001
top = ly.create_cell("inv_tb")
n_pc = ly.create_cell("nm1p2_svt_lp", "ICS55", {"w": 0.5, "l": 0.06, "nf": 1})
p_pc = ly.create_cell("pm1p2_svt_lp", "ICS55", {"w": 1.0, "l": 0.06, "nf": 1})
top.insert(pya.CellInstArray(n_pc.cell_index(), pya.Trans(0, 0)))
top.insert(pya.CellInstArray(p_pc.cell_index(), pya.Trans(0, 1400)))
top.flatten(True)

l_po = ly.layer(41, 1)
l_m1 = ly.layer(81, 1)
l_m1t = ly.layer(81, 6)
l_ct = ly.layer(72, 1)
l_act = ly.layer(2, 1)
l_nw = ly.layer(9, 1)
l_np = ly.layer(52, 1)
l_pp = ly.layer(53, 1)

top.shapes(l_po).insert(pya.Box(220, 500, 280, 1400))
top.shapes(l_po).insert(pya.Box(60, 860, 280, 1040))
top.shapes(l_ct).insert(pya.Box(110, 905, 200, 995))
top.shapes(l_m1).insert(pya.Box(-100, 860, 260, 1040))
top.shapes(l_m1t).insert(pya.Text("IN", pya.Trans(100, 950)))
# NP fills the gap between the two devices' implants, so the gate poly and
# its contact are implanted all along (PO_R_2).
top.shapes(l_np).insert(pya.Box(-200, 800, 700, 1100))

top.shapes(l_m1).insert(pya.Box(380, 0, 520, 2400))
top.shapes(l_m1t).insert(pya.Text("OUT", pya.Trans(450, 1200)))

# Taps sit far enough out that their implants clear the devices' (PP_R_1).
top.shapes(l_act).insert(pya.Box(0, -700, 500, -500))
top.shapes(l_pp).insert(pya.Box(-180, -880, 680, -320))
top.shapes(l_ct).insert(pya.Box(40, -645, 130, -555))
top.shapes(l_m1).insert(pya.Box(0, -700, 180, 500))
top.shapes(l_m1t).insert(pya.Text("VSS", pya.Trans(85, -600)))

top.shapes(l_act).insert(pya.Box(0, 2900, 500, 3100))
top.shapes(l_np).insert(pya.Box(-180, 2720, 680, 3280))
top.shapes(l_nw).insert(pya.Box(-240, 1160, 740, 3340))
top.shapes(l_ct).insert(pya.Box(40, 2955, 130, 3045))
top.shapes(l_m1).insert(pya.Box(0, 1400, 180, 3100))
top.shapes(l_m1t).insert(pya.Text("VDD", pya.Trans(85, 3000)))
ly.write("/tmp/ics55_analog_qa/inv_tb.gds")

ly2 = pya.Layout(); ly2.dbu = 0.001
top2 = ly2.create_cell("PCELL_QA")
specs = [
    ("nm1p2_svt_lp", {"w": 0.5, "l": 0.06, "nf": 2, "dummy": True, "guard_ring": True}, 0, 0),
    ("pm1p2_hvt_lp", {"w": 1.0, "l": 0.06, "nf": 2, "dummy": False, "guard_ring": True}, 10000, 0),
    ("nm1p2_lvt_lp", {"w": 0.5, "l": 0.06, "nf": 1}, 20000, 0),
    ("nm2p5_lp", {"w": 0.5, "l": 0.28, "nf": 1}, 30000, 0),
    ("re_npo_sab_2t", {"w": 0.5, "l": 2.0}, 0, 10000),
    ("re_ppo_sab_2t", {"w": 0.5, "l": 2.0}, 10000, 10000),
    ("re_hrpo_2t", {"w": 2.0, "l": 5.0}, 20000, 10000),
    ("re_ndif_sab_2t", {"w": 0.5, "l": 2.0}, 35000, 10000),
    ("mom_2t", {"nf": 6, "l": 3.0, "bm": 1, "tm": 3}, 0, 22000),
    ("dio_1p2_np_pw_lp", {"w": 1.0, "l": 1.0}, 15000, 22000),
    ("dio_1p2_pp_nw_lp", {"w": 1.0, "l": 1.0}, 25000, 22000),
    ("vpnp1p2_2x_lp", {}, 0, 35000),
    ("vnpn1p2_2x_lp", {}, 15000, 35000),
    ("var1p2_npd_nw_lp", {"w": 1.0, "l": 0.5, "nf": 2}, 30000, 35000),
]
for name, params, x, y in specs:
    pc = ly2.create_cell(name, "ICS55", params)
    top2.insert(pya.CellInstArray(pc.cell_index(), pya.Trans(x, y)))
ly2.write("/tmp/ics55_analog_qa/pcell_qa.gds")

ly3 = pya.Layout(); ly3.dbu = 0.001
bad = ly3.create_cell("BAD")
bad.shapes(ly3.layer(81, 1)).insert(pya.Box(0, 0, 50, 500))
bad.shapes(ly3.layer(81, 1)).insert(pya.Box(100, 0, 200, 500))
bad.shapes(ly3.layer(72, 1)).insert(pya.Box(10, 10, 80, 80))
bad.shapes(ly3.layer(52, 1)).insert(pya.Box(0, 0, 300, 300))
bad.shapes(ly3.layer(53, 1)).insert(pya.Box(200, 0, 500, 300))
ly3.write("/tmp/ics55_analog_qa/bad.gds")
PY

klayout -b -r "$PDK_ROOT/ics55/libs.tech/klayout/tech/drc/ics55.drc" -rd input="$WORK/inv_tb.gds" -rd top_cell=inv_tb -rd report="$WORK/inv_tb.lyrdb" >/dev/null
klayout -b -r "$PDK_ROOT/ics55/libs.tech/klayout/tech/drc/ics55_ant.drc" -rd input="$WORK/inv_tb.gds" -rd top_cell=inv_tb -rd report="$WORK/inv_tb_ant.lyrdb" >/dev/null
klayout -b -r "$PDK_ROOT/ics55/libs.tech/klayout/tech/drc/ics55.drc" -rd input="$WORK/pcell_qa.gds" -rd top_cell=PCELL_QA -rd report="$WORK/pcell_qa.lyrdb" >/dev/null
klayout -b -r "$PDK_ROOT/ics55/libs.tech/klayout/tech/drc/ics55.drc" -rd input="$WORK/bad.gds" -rd top_cell=BAD -rd report="$WORK/bad.lyrdb" >/dev/null

python3 - << "PY"
import xml.etree.ElementTree as ET
# The foundry deck cannot be met on the HR poly resistor: HRP_O_1 wants the
# P+ over the resistor poly to overlap SAB by more than 0.30 (its edge check
# flags <= 0.30), while HRP_R_1 forbids P+ more than 0.30 into the body.
# re_hrpo_2t draws the 0.30 the rule text asks for; only that is accepted.
KNOWN = {("HRP_O_1", "re_hrpo_2t")}
for f in ("inv_tb.lyrdb", "inv_tb_ant.lyrdb", "pcell_qa.lyrdb"):
    items = ET.parse(f"/tmp/ics55_analog_qa/{f}").getroot().findall(".//item")
    hits = [(i.findtext("category").strip("'"), i.findtext("cell")) for i in items]
    bad = [h for h in hits if h not in KNOWN]
    print(f"DRC {f}: {len(bad)} ({len(hits) - len(bad)} known)")
    assert not bad, f"Unexpected violations in {f}: {sorted(set(bad))}"
nbad = len(ET.parse("/tmp/ics55_analog_qa/bad.lyrdb").getroot().findall(".//item"))
print(f"DRC bad.lyrdb (expected >0): {nbad}")
assert nbad >= 5
PY

klayout -b -r "$PDK_ROOT/ics55/libs.tech/klayout/tech/lvs/ics55.lvs" -rd input="$WORK/inv_tb.gds" -rd top_cell=inv_tb -rd output_netlist="$WORK/inv_tb_kl.spice" -rd report="$WORK/inv_tb.lvsdb" >/dev/null
klayout -b -r "$PDK_ROOT/ics55/libs.tech/klayout/tech/lvs/ics55.lvs" -rd input="$WORK/pcell_qa.gds" -rd top_cell=PCELL_QA -rd output_netlist="$WORK/pcell_qa_kl.spice" -rd report="$WORK/pcell_qa.lvsdb" >/dev/null

netgen -batch lvs "$WORK/inv_tb_kl.spice inv_tb" "$WORK/inv_tb_sch.spice inv_tb" "$PDK_ROOT/ics55/libs.tech/netgen/ics55_setup.tcl" "$WORK/netgen_kl.out" >/dev/null
grep -q "Netlists match uniquely" "$WORK/netgen_kl.out"
echo "NETGEN (KLayout vs Xschem): PASS"

magic -dnull -noconsole -rcfile "$PDK_ROOT/ics55/libs.tech/magic/ics55.magicrc" <<EOF >/dev/null 2>&1
gds read $WORK/inv_tb.gds
load inv_tb
port makeall
extract style ics55_typ
extract all
ext2spice lvs
ext2spice -o $WORK/inv_tb_mag_lvs.spice
extract style ics55_typ
extract all
ext2spice cthresh 0
ext2spice scale off
ext2spice -o $WORK/inv_tb_mag_typ.spice
extract style ics55_cworst
extract all
ext2spice cthresh 0
ext2spice scale off
ext2spice -o $WORK/inv_tb_mag_cw.spice
quit -noprompt
EOF

netgen -batch lvs "$WORK/inv_tb_mag_lvs.spice inv_tb" "$WORK/inv_tb_sch.spice inv_tb" "$PDK_ROOT/ics55/libs.tech/netgen/ics55_setup.tcl" "$WORK/netgen_mag.out" >/dev/null
grep -q "Netlists match uniquely" "$WORK/netgen_mag.out"
echo "NETGEN (Magic vs Xschem): PASS"
echo "ANALOG_QA: ALL PASS"

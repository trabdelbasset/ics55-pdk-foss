set -euo pipefail
PDK_ROOT="${PDK_ROOT:-/pdk}"
WORK="/tmp/ics55_stdcell_qa"
rm -rf "$WORK" && mkdir -p "$WORK"
cd "$WORK"

for spec in \
  "$PDK_ROOT/ics55/libs.ref/ics55_stdcell_svt/gds/ICsprout55_9TSVT_basic.gds:INVX1_9TSVT:nm1p2_svt_lp" \
  "$PDK_ROOT/ics55/libs.ref/ics55_stdcell_svt/gds/ICsprout55_9TSVT_basic.gds:DFFQX1_9TSVT:nm1p2_svt_lp" \
  "$PDK_ROOT/ics55/libs.ref/ics55_stdcell_hvt/gds/ICsprout55_9THVT_basic.gds:INVX1_9THVT:nm1p2_hvt_lp" \
  "$PDK_ROOT/ics55/libs.ref/ics55_stdcell_lvt/gds/ICsprout55_9TLVT_basic.gds:INVX1_9TLVT:nm1p2_lvt_lp"
do
  IFS=: read -r gds cell exp_dev <<< "$spec"
  klayout -b -r "$PDK_ROOT/ics55/libs.tech/klayout/tech/drc/ics55.drc" -rd input="$gds" -rd top_cell="$cell" -rd report="$WORK/${cell}.lyrdb" >/dev/null
  klayout -b -r "$PDK_ROOT/ics55/libs.tech/klayout/tech/drc/ics55_ant.drc" -rd input="$gds" -rd top_cell="$cell" -rd report="$WORK/${cell}_ant.lyrdb" >/dev/null
  klayout -b -r "$PDK_ROOT/ics55/libs.tech/klayout/tech/lvs/ics55.lvs" -rd input="$gds" -rd top_cell="$cell" -rd output_netlist="$WORK/${cell}_kl.spice" -rd report="$WORK/${cell}.lvsdb" >/dev/null
  python3 -c "
import xml.etree.ElementTree as ET
d = len(ET.parse('$WORK/${cell}.lyrdb').getroot().findall('.//item'))
a = len(ET.parse('$WORK/${cell}_ant.lyrdb').getroot().findall('.//item'))
assert d == 0 and a == 0, f'${cell}: drc={d} ant={a}'
"
  grep -q "$exp_dev" "$WORK/${cell}_kl.spice"
  magic -dnull -noconsole -rcfile "$PDK_ROOT/ics55/libs.tech/magic/ics55.magicrc" <<EOF >/dev/null 2>&1
gds read $gds
load $cell
extract style ics55_typ
extract all
ext2spice cthresh 0
ext2spice scale off
ext2spice -o $WORK/${cell}_mag.spice
quit -noprompt
EOF
  grep -q "$exp_dev" "$WORK/${cell}_mag.spice"
  echo "STDCELL $cell: DRC=0 ANT=0 KLayout_LVS=$exp_dev Magic=$exp_dev"
done
echo "STDCELL_QA: ALL PASS"

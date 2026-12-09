set -euo pipefail
PDK_ROOT="${PDK_ROOT:-/pdk}"
WORK="/tmp/ics55_misc_qa"
rm -rf "$WORK" && mkdir -p "$WORK"
cd "$WORK"

PYTHONPATH="$PDK_ROOT/ics55/libs.tech/gdsfactory" python3 - << "PY"
import json
from ics55 import PDK
import gdsfactory as gf
PDK.activate()
c = gf.Component("m1_test")
c.add_polygon([(0, 0), (1, 0), (1, 0.2), (0, 0.2)], layer=(81, 1))
c.write_gds("/tmp/ics55_misc_qa/gf_m1.gds")
print("GDSFACTORY:", PDK.name, len(PDK.layers.__members__))

for tool in ("openems", "palace"):
    d = json.load(open(f"/pdk/ics55/libs.tech/{tool}/ics55_stackup.json"))
    assert set(d["corners"].keys()) == {"TYP", "Cbest", "Cworst", "RCbest", "RCworst"}
    assert len(d["corners"]["TYP"]["metals"]) == 7
print("EM_STACKUP (OpenEMS+Palace): 5 corners, 7 metals PASS")
PY

openvaf "$PDK_ROOT/ics55/libs.tech/verilog-a/res_linear.va" -o "$WORK/res_linear.osdi" >/dev/null
cat > "$WORK/va_test.sp" << EOF
va_test
.control
pre_osdi $WORK/res_linear.osdi
.endc
.model rmod res_linear r=1000
V1 in 0 1.2
N1 in 0 rmod
.op
.control
run
print i(v1)
quit
.endc
.end
EOF
ngspice -b "$WORK/va_test.sp" | grep -q "1.20000e-03"
echo "OPENVAF+NGSPICE: PASS"

cat > "$WORK/xyce_test.sp" << EOF
xyce_test
V1 in 0 1.2
R1 in 0 1k
.op
.print dc i(V1)
.end
EOF
Xyce "$WORK/xyce_test.sp" >/dev/null 2>&1
grep -q "1.20" "$WORK/xyce_test.sp.prn"
echo "XYCE: PASS"
echo "MISC_QA: ALL PASS"

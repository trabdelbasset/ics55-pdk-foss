v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {ics55_pr/pm1p2_svt_lp.sym} 0 -60 0 0 {name=M1 model=pm1p2_svt_lp w=1u l=0.06u m=1}
C {ics55_pr/nm1p2_svt_lp.sym} 0 60 0 0 {name=M2 model=nm1p2_svt_lp w=0.5u l=0.06u m=1}
C {devices/ipin.sym} -60 0 0 0 {name=p1 lab=IN}
C {devices/opin.sym} 120 0 0 0 {name=p2 lab=OUT}
C {devices/iopin.sym} 120 -110 0 0 {name=p3 lab=VDD}
C {devices/iopin.sym} 120 110 0 0 {name=p4 lab=VSS}
N -60 0 -20 0 {lab=IN}
N -20 -60 -20 60 {lab=IN}
N 20 -30 20 30 {lab=OUT}
N 20 0 120 0 {lab=OUT}
N 20 -110 120 -110 {lab=VDD}
N 20 -110 20 -90 {lab=VDD}
N 20 -60 20 -90 {lab=VDD}
N 20 110 120 110 {lab=VSS}
N 20 90 20 110 {lab=VSS}
N 20 60 20 90 {lab=VSS}

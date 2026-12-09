v {xschem version=3.4.5 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
L 4 -60 -120 1320 -120 {}
L 4 1320 -120 1320 160 {}
L 4 1320 160 -60 160 {}
L 4 -60 160 -60 -120 {}
T {1.2V / 2.5V / 3.3V MOSFETs} -40 -105 0 0 0.35 0.35 {layer=7}
C {ics55_pr/nm1p2_svt_lp.sym} 0 -20 0 0 {name=M1 model=nm1p2_svt_lp w=0.5u l=0.06u m=1}
C {ics55_pr/pm1p2_svt_lp.sym} 0 90 0 0 {name=M2 model=pm1p2_svt_lp w=1.0u l=0.06u m=1}
C {ics55_pr/nm1p2_hvt_lp.sym} 260 -20 0 0 {name=M3 model=nm1p2_hvt_lp w=0.5u l=0.06u m=1}
C {ics55_pr/pm1p2_hvt_lp.sym} 260 90 0 0 {name=M4 model=pm1p2_hvt_lp w=1.0u l=0.06u m=1}
C {ics55_pr/nm1p2_lvt_lp.sym} 520 -20 0 0 {name=M5 model=nm1p2_lvt_lp w=0.5u l=0.06u m=1}
C {ics55_pr/pm1p2_lvt_lp.sym} 520 90 0 0 {name=M6 model=pm1p2_lvt_lp w=1.0u l=0.06u m=1}
C {ics55_pr/nm2p5_lp.sym} 780 -20 0 0 {name=M7 model=nm2p5_lp w=0.5u l=0.28u m=1}
C {ics55_pr/pm2p5_lp.sym} 780 90 0 0 {name=M8 model=pm2p5_lp w=1.0u l=0.28u m=1}
C {ics55_pr/nmod3p3_lp.sym} 1040 -20 0 0 {name=M9 model=nmod3p3_lp w=0.5u l=0.50u m=1}
C {ics55_pr/pmod3p3_lp.sym} 1040 90 0 0 {name=M10 model=pmod3p3_lp w=1.0u l=0.50u m=1}
L 4 -60 200 540 200 {}
L 4 540 200 540 460 {}
L 4 540 460 -60 460 {}
L 4 -60 460 -60 200 {}
T {Bipolar BJTs} -40 215 0 0 0.35 0.35 {layer=7}
C {ics55_pr/vpnp1p2_2x_lp.sym} 0 300 0 0 {name=Q1 model=vpnp1p2_2x_lp m=1}
C {ics55_pr/vnpn1p2_2x_lp.sym} 260 300 0 0 {name=Q2 model=vnpn1p2_2x_lp m=1}
C {ics55_pr/vpnp2p5_5x_lp.sym} 0 400 0 0 {name=Q3 model=vpnp2p5_5x_lp m=1}
C {ics55_pr/vnpn2p5_5x_lp.sym} 260 400 0 0 {name=Q4 model=vnpn2p5_5x_lp m=1}
L 4 580 200 1320 200 {}
L 4 1320 200 1320 460 {}
L 4 1320 460 580 460 {}
L 4 580 460 580 200 {}
T {Resistors} 600 215 0 0 0.35 0.35 {layer=7}
C {ics55_pr/re_npo_sab_2t.sym} 640 300 0 0 {name=R1 model=re_npo_sab_2t w=0.5u l=2.0u m=1}
C {ics55_pr/re_ppo_sab_2t.sym} 960 300 0 0 {name=R2 model=re_ppo_sab_2t w=0.5u l=2.0u m=1}
C {ics55_pr/re_hrpo_3t.sym} 640 400 0 0 {name=R3 model=re_hrpo_3t w=2.0u l=5.0u m=1}
C {ics55_pr/re_ndif_sab_2t.sym} 960 400 0 0 {name=R4 model=re_ndif_sab_2t w=0.5u l=2.0u m=1}
L 4 -60 500 880 500 {}
L 4 880 500 880 700 {}
L 4 880 700 -60 700 {}
L 4 -60 700 -60 500 {}
T {Diodes, MOM Capacitors, & Varactors} -40 515 0 0 0.35 0.35 {layer=7}
C {ics55_pr/dio_1p2_np_pw_lp.sym} 0 620 0 0 {name=D1 model=dio_1p2_np_pw_lp area=1p pj=4u m=1}
C {ics55_pr/dio_1p2_pp_nw_lp.sym} 240 620 0 0 {name=D2 model=dio_1p2_pp_nw_lp area=1p pj=4u m=1}
C {ics55_pr/mom_2t.sym} 480 620 0 0 {name=C1 model=mom_2t nf=10 l=5u bm=1 tm=4 m=1}
C {ics55_pr/var1p2_npd_nw_lp.sym} 680 620 0 0 {name=C2 model=var1p2_npd_nw_lp w=1u l=0.5u nf=2 m=1}
L 4 920 500 1320 500 {}
L 4 1320 500 1320 700 {}
L 4 1320 700 920 700 {}
L 4 920 700 920 500 {}
T {Simulation Corner} 940 515 0 0 0.35 0.35 {layer=7}
C {ics55_pr/corner.sym} 1100 620 0 0 {name=CORNER pdk_lib=$PDK_ROOT/ics55/libs.tech/hspice/ICsprout_55LLULP1225_V1p1_hsp.lib mos_corner=tt_mos passive_corner=tt_passive}

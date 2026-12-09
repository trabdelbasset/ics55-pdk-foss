permute default
property default
property parallel none

set cells1 [cells list -all -circuit1]
set cells2 [cells list -all -circuit2]
set circuit1 [lindex $cells1 0]
set circuit2 [lindex $cells2 0]

set mos_devices {
    nm1p2_svt_lp pm1p2_svt_lp
    nm1p2_hvt_lp pm1p2_hvt_lp
    nm1p2_lvt_lp pm1p2_lvt_lp
    nnat1p2_lp
    nm2p5_lp pm2p5_lp nnat2p5_lp
    nmod3p3_lp pmod3p3_lp nnatod3p3_lp
    nm3p3_lp pm3p3_lp nnat3p3_lp
}

foreach dev $mos_devices {
    if {[lsearch [cells list -all -circuit1] $dev] >= 0} {
        catch {permute "-circuit1 $dev" drain source}
        property "-circuit1 $dev" parallel enable
        property "-circuit1 $dev" parallel {w add}
        property "-circuit1 $dev" parallel {l critical}
        property "-circuit1 $dev" tolerance {l 0.01} {w 0.01}
        property "-circuit1 $dev" delete as ad ps pd nrd nrs sa sb sd nf m mr
    }
    if {[lsearch [cells list -all -circuit2] $dev] >= 0} {
        catch {permute "-circuit2 $dev" drain source}
        property "-circuit2 $dev" parallel enable
        property "-circuit2 $dev" parallel {w add}
        property "-circuit2 $dev" parallel {l critical}
        property "-circuit2 $dev" tolerance {l 0.01} {w 0.01}
        property "-circuit2 $dev" delete as ad ps pd nrd nrs sa sb sd nf m mr
    }
}

set res_devices {
    re_npo_2t re_ppo_2t re_npo_sab_2t re_ppo_sab_2t re_hrpo_2t
    re_npo_3t re_ppo_3t re_npo_sab_3t re_ppo_sab_3t re_hrpo_3t
    re_ndif_2t re_pdif_2t re_ndif_sab_2t re_pdif_sab_2t
    re_ndif_3t re_pdif_3t re_ndif_sab_3t re_pdif_sab_3t
    re_nwaa_2t re_nwsti_2t re_nwaa_3t re_nwsti_3t
    re_m1_2t re_m2_2t re_m3_2t re_m4_2t re_m5_2t re_tm2_2t
}

foreach dev $res_devices {
    if {[lsearch [cells list -all -circuit1] $dev] >= 0} {
        permute "-circuit1 $dev" 1 2
        property "-circuit1 $dev" series enable
        property "-circuit1 $dev" parallel enable
        property "-circuit1 $dev" tolerance {r 0.02} {l 0.02} {w 0.02}
    }
    if {[lsearch [cells list -all -circuit2] $dev] >= 0} {
        permute "-circuit2 $dev" 1 2
        property "-circuit2 $dev" series enable
        property "-circuit2 $dev" parallel enable
        property "-circuit2 $dev" tolerance {r 0.02} {l 0.02} {w 0.02}
    }
}

set cap_devices {
    mom_2t mom_3t var1p2_npd_nw_lp var2p5_npd_nw_lp var3p3_npd_nw_lp
}

foreach dev $cap_devices {
    if {[lsearch [cells list -all -circuit1] $dev] >= 0} {
        permute "-circuit1 $dev" 1 2
        property "-circuit1 $dev" parallel enable
        property "-circuit1 $dev" tolerance {c 0.05} {l 0.02} {w 0.02}
    }
    if {[lsearch [cells list -all -circuit2] $dev] >= 0} {
        permute "-circuit2 $dev" 1 2
        property "-circuit2 $dev" parallel enable
        property "-circuit2 $dev" tolerance {c 0.05} {l 0.02} {w 0.02}
    }
}

set dio_devices {
    dio_1p2_np_pw_lp dio_1p2_pp_nw_lp
    dio_1p2_np_pw_hvt_lp dio_1p2_pp_nw_hvt_lp
    dio_1p2_np_pw_lvt_lp dio_1p2_pp_nw_lvt_lp
    dio_2p5_np_pw_lp dio_2p5_pp_nw_lp
    dio_3p3_np_pw_lp dio_3p3_pp_nw_lp
    dio_1p2_np_psub_nt_lp dio_2p5_np_psub_nt_lp dio_3p3_np_psub_nt_lp
    dio_1p2_nw_psub_lp dio_2p5_nw_psub_lp dio_3p3_nw_psub_lp
    dio_1p2_np_pw_dnw_lp dio_1p2_pw_dnw_lp dio_1p2_dnw_psub_lp
}

foreach dev $dio_devices {
    if {[lsearch [cells list -all -circuit1] $dev] >= 0} {
        property "-circuit1 $dev" parallel enable
        property "-circuit1 $dev" tolerance {area 0.02} {pj 0.02}
    }
    if {[lsearch [cells list -all -circuit2] $dev] >= 0} {
        property "-circuit2 $dev" parallel enable
        property "-circuit2 $dev" tolerance {area 0.02} {pj 0.02}
    }
}

set bjt_devices {
    vpnp1p2_2x_lp vpnp1p2_5x_lp vpnp1p2_10x_lp
    vnpn1p2_2x_lp vnpn1p2_5x_lp vnpn1p2_10x_lp
    vpnp2p5_2x_lp vpnp2p5_5x_lp vpnp2p5_10x_lp
    vnpn2p5_2x_lp vnpn2p5_5x_lp vnpn2p5_10x_lp
    vpnp3p3_2x_lp vpnp3p3_5x_lp vpnp3p3_10x_lp
    vnpn3p3_2x_lp vnpn3p3_5x_lp vnpn3p3_10x_lp
}

foreach dev $bjt_devices {
    if {[lsearch [cells list -all -circuit1] $dev] >= 0} {
        property "-circuit1 $dev" parallel enable
    }
    if {[lsearch [cells list -all -circuit2] $dev] >= 0} {
        property "-circuit2 $dev" parallel enable
    }
}

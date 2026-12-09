import klayout.db as pya
from .mos import MosBase
from .passives import PolyRes, DiffRes, MomCap, Diode, Bjt, Varactor


class Ics55Library(pya.Library):
    def __init__(self):
        super().__init__()
        self.description = "ICS55 55nm PCell Library"
        self.layout().register_pcell("nm1p2_svt_lp", MosBase("nm1p2_svt_lp", False, "svt"))
        self.layout().register_pcell("pm1p2_svt_lp", MosBase("pm1p2_svt_lp", True, "svt"))
        self.layout().register_pcell("nm1p2_hvt_lp", MosBase("nm1p2_hvt_lp", False, "hvt"))
        self.layout().register_pcell("pm1p2_hvt_lp", MosBase("pm1p2_hvt_lp", True, "hvt"))
        self.layout().register_pcell("nm1p2_lvt_lp", MosBase("nm1p2_lvt_lp", False, "lvt"))
        self.layout().register_pcell("pm1p2_lvt_lp", MosBase("pm1p2_lvt_lp", True, "lvt"))
        self.layout().register_pcell("nnat1p2_lp", MosBase("nnat1p2_lp", False, "svt", None, True))
        self.layout().register_pcell("nm2p5_lp", MosBase("nm2p5_lp", False, "svt", "2p5"))
        self.layout().register_pcell("pm2p5_lp", MosBase("pm2p5_lp", True, "svt", "2p5"))
        self.layout().register_pcell("nmod3p3_lp", MosBase("nmod3p3_lp", False, "svt", "od3p3"))
        self.layout().register_pcell("pmod3p3_lp", MosBase("pmod3p3_lp", True, "svt", "od3p3"))
        self.layout().register_pcell("nm3p3_lp", MosBase("nm3p3_lp", False, "svt", "3p3"))
        self.layout().register_pcell("pm3p3_lp", MosBase("pm3p3_lp", True, "svt", "3p3"))
        self.layout().register_pcell("re_npo_sab_2t", PolyRes("re_npo_sab_2t", False, False, 269.0))
        self.layout().register_pcell("re_ppo_sab_2t", PolyRes("re_ppo_sab_2t", True, False, 725.7))
        self.layout().register_pcell("re_hrpo_2t", PolyRes("re_hrpo_2t", True, True, 962.13))
        self.layout().register_pcell("re_ndif_sab_2t", DiffRes("re_ndif_sab_2t", False, 118.0))
        self.layout().register_pcell("re_pdif_sab_2t", DiffRes("re_pdif_sab_2t", True, 249.1))
        self.layout().register_pcell("mom_2t", MomCap())
        self.layout().register_pcell("dio_1p2_np_pw_lp", Diode("dio_1p2_np_pw_lp", False, False))
        self.layout().register_pcell("dio_1p2_pp_nw_lp", Diode("dio_1p2_pp_nw_lp", True, False))
        self.layout().register_pcell("dio_2p5_np_pw_lp", Diode("dio_2p5_np_pw_lp", False, True))
        self.layout().register_pcell("dio_2p5_pp_nw_lp", Diode("dio_2p5_pp_nw_lp", True, True))
        self.layout().register_pcell("dio_3p3_np_pw_lp", Diode("dio_3p3_np_pw_lp", False, "3p3"))
        self.layout().register_pcell("dio_3p3_pp_nw_lp", Diode("dio_3p3_pp_nw_lp", True, "3p3"))
        self.layout().register_pcell("vpnp1p2_2x_lp", Bjt("vpnp1p2_2x_lp", False, 2.0))
        self.layout().register_pcell("vpnp1p2_5x_lp", Bjt("vpnp1p2_5x_lp", False, 5.0))
        self.layout().register_pcell("vpnp1p2_10x_lp", Bjt("vpnp1p2_10x_lp", False, 10.0))
        self.layout().register_pcell("vnpn1p2_2x_lp", Bjt("vnpn1p2_2x_lp", True, 2.0))
        self.layout().register_pcell("vnpn1p2_5x_lp", Bjt("vnpn1p2_5x_lp", True, 5.0))
        self.layout().register_pcell("vnpn1p2_10x_lp", Bjt("vnpn1p2_10x_lp", True, 10.0))
        self.layout().register_pcell("var1p2_npd_nw_lp", Varactor("var1p2_npd_nw_lp", False))
        self.layout().register_pcell("var2p5_npd_nw_lp", Varactor("var2p5_npd_nw_lp", True))
        self.layout().register_pcell("var3p3_npd_nw_lp", Varactor("var3p3_npd_nw_lp", "3p3"))
        self.register("ICS55")


Ics55Library()

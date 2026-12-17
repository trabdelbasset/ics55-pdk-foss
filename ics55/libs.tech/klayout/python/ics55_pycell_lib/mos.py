import klayout.db as pya


class MosBase(pya.PCellDeclarationHelper):
    def __init__(self, device_name, is_pmos=False, vt="svt", hv=None, nat=False):
        super().__init__()
        self.device_name = device_name
        self.is_pmos = is_pmos
        self.vt = vt
        self.hv = hv
        self.nat = nat
        if hv is None:
            l_def = 0.06
        elif hv == "2p5":
            l_def = 0.28
        elif hv == "3p3":
            l_def = 0.38
        else:
            l_def = 0.40 if is_pmos else 0.50
        if nat:
            l_def = 0.20 if hv is None else 1.00
        w_def = 0.50 if not nat else 1.00
        self.param("w", self.TypeDouble, "Width (um)", default=w_def)
        self.param("l", self.TypeDouble, "Length (um)", default=l_def)
        self.param("nf", self.TypeInt, "Fingers", default=1)
        self.param("dummy", self.TypeBoolean, "Dummy poly", default=False)
        self.param("guard_ring", self.TypeBoolean, "Guard ring", default=False)

    def display_text_impl(self):
        return f"{self.device_name}(W={self.w:.3f}u,L={self.l:.3f}u,NF={self.nf})"

    def produce_impl(self):
        ly = self.layout
        cell = self.cell
        dbu = ly.dbu

        def u(val):
            return int(round(val / dbu))

        w_min = 0.50 if self.nat else (0.21 if self.hv else 0.12)
        if self.nat:
            l_min = 0.20 if not self.hv else 1.00
        elif self.hv == "2p5":
            l_min = 0.28
        elif self.hv == "3p3":
            l_min = 0.38
        elif self.hv == "od3p3":
            l_min = 0.40 if self.is_pmos else 0.50
        else:
            l_min = 0.06
        w = max(float(self.w), w_min)
        l = max(float(self.l), l_min)
        nf = max(int(self.nf), 1)

        ct_s = 0.09
        ct_sp = 0.13
        g_to_ct = 0.10 if self.hv else 0.065
        aa_enc_ct = 0.04
        endcap = 0.32 if self.nat else 0.15  # PSUB_EX_1: native gate extension
        sd_ext = max(g_to_ct + ct_s + aa_enc_ct, 0.22)
        sd_mid = max(2.0 * g_to_ct + ct_s, 0.24)
        m1_enc_ct = 0.04

        l_act = ly.layer(2, 1)
        l_nw = ly.layer(9, 1)
        l_poly = ly.layer(41, 1)
        l_np = ly.layer(52, 1)
        l_pp = ly.layer(53, 1)
        l_ct = ly.layer(72, 1)
        l_m1 = ly.layer(81, 1)

        total_w_x = 2.0 * sd_ext + nf * l + (nf - 1) * sd_mid
        cell.shapes(l_act).insert(pya.Box(u(0), u(0), u(total_w_x), u(w)))

        n_ct = max(1, int((w - 2.0 * aa_enc_ct + ct_sp) / (ct_s + ct_sp)))
        ct_span = n_ct * ct_s + (n_ct - 1) * ct_sp
        ct_y0 = 0.5 * (w - ct_span)

        def draw_ct_col(cx):
            x0 = cx - 0.5 * ct_s
            x1 = cx + 0.5 * ct_s
            for j in range(n_ct):
                y0 = ct_y0 + j * (ct_s + ct_sp)
                cell.shapes(l_ct).insert(pya.Box(u(x0), u(y0), u(x1), u(y0 + ct_s)))
            m1_x0 = x0 - m1_enc_ct
            m1_x1 = x1 + m1_enc_ct
            m1_y0 = ct_y0 - m1_enc_ct
            m1_y1 = ct_y0 + ct_span + m1_enc_ct
            cell.shapes(l_m1).insert(pya.Box(u(m1_x0), u(m1_y0), u(m1_x1), u(m1_y1)))

        draw_ct_col(aa_enc_ct + 0.5 * ct_s)
        x = sd_ext
        for i in range(nf):
            cell.shapes(l_poly).insert(pya.Box(u(x), u(-endcap), u(x + l), u(w + endcap)))
            x += l
            if i < nf - 1:
                draw_ct_col(x + 0.5 * sd_mid)
                x += sd_mid
        draw_ct_col(total_w_x - aa_enc_ct - 0.5 * ct_s)

        # NP/PP enclose every poly by 0.15 (NP_EN_3, PP_EN_3), the poly ends
        # included, and the active by 0.20.
        po_imp_enc = 0.15
        imp_x = 0.20
        if self.dummy:
            d_sp = max(0.14, g_to_ct + ct_s + aa_enc_ct + 0.08)
            cell.shapes(l_poly).insert(pya.Box(u(-d_sp - l), u(-endcap), u(-d_sp), u(w + endcap)))
            cell.shapes(l_poly).insert(pya.Box(u(total_w_x + d_sp), u(-endcap), u(total_w_x + d_sp + l), u(w + endcap)))
            imp_x = max(imp_x, d_sp + l + po_imp_enc)

        imp_y = max(0.20, endcap + po_imp_enc)
        l_imp = l_pp if self.is_pmos else l_np
        cell.shapes(l_imp).insert(pya.Box(u(-imp_x), u(-imp_y), u(total_w_x + imp_x), u(w + imp_y)))

        nw_m = 0.24 if not self.hv else 0.36
        if self.is_pmos:
            cell.shapes(l_nw).insert(pya.Box(u(-nw_m), u(-nw_m), u(total_w_x + nw_m), u(w + nw_m)))

        vt_layer_map = {
            ("lvt", False): (17, 1),
            ("lvt", True): (18, 1),
            ("hvt", False): (21, 1),
            ("hvt", True): (22, 1),
        }
        if (self.vt, self.is_pmos) in vt_layer_map:
            gl, gd = vt_layer_map[(self.vt, self.is_pmos)]
            vm = 0.22
            cell.shapes(ly.layer(gl, gd)).insert(pya.Box(u(-vm), u(-vm), u(total_w_x + vm), u(w + vm)))

        if self.nat:
            pm = 0.285  # PSUB_EN_1: PSUB is the native AA grown by exactly 0.285
            cell.shapes(ly.layer(261, 12)).insert(pya.Box(u(-pm), u(-pm), u(total_w_x + pm), u(w + pm)))

        # DG/TG and NW either coincide or clear each other by 0.47 (DG_EX_1,
        # TG_EX_1): without a guard ring the PMOS well uses the same box.
        hm = nw_m if self.is_pmos and not self.guard_ring else 0.35
        if self.hv == "2p5":
            cell.shapes(ly.layer(27, 1)).insert(pya.Box(u(-hm), u(-hm), u(total_w_x + hm), u(w + hm)))
        elif self.hv == "od3p3":
            cell.shapes(ly.layer(27, 1)).insert(pya.Box(u(-hm), u(-hm), u(total_w_x + hm), u(w + hm)))
            cell.shapes(ly.layer(154, 12)).insert(pya.Box(u(-hm), u(-hm), u(total_w_x + hm), u(w + hm)))
        elif self.hv == "3p3":
            cell.shapes(ly.layer(28, 1)).insert(pya.Box(u(-hm), u(-hm), u(total_w_x + hm), u(w + hm)))

        if self.guard_ring:
            # The tap implant (0.14 past the ring) must clear the device implant.
            gr_sp = max(0.50, imp_x + 0.14, imp_y + 0.14)
            gr_w = 0.24
            gx0 = -gr_sp - gr_w
            gy0 = -gr_sp - gr_w
            gx1 = total_w_x + gr_sp + gr_w
            gy1 = w + gr_sp + gr_w
            rings = [
                (gx0, gy0, gx1, gy0 + gr_w),
                (gx0, gy1 - gr_w, gx1, gy1),
                (gx0, gy0, gx0 + gr_w, gy1),
                (gx1 - gr_w, gy0, gx1, gy1),
            ]
            l_tap_imp = l_np if self.is_pmos else l_pp
            for rx0, ry0, rx1, ry1 in rings:
                cell.shapes(l_act).insert(pya.Box(u(rx0), u(ry0), u(rx1), u(ry1)))
                cell.shapes(l_m1).insert(pya.Box(u(rx0), u(ry0), u(rx1), u(ry1)))
                cell.shapes(l_tap_imp).insert(pya.Box(u(rx0 - 0.14), u(ry0 - 0.14), u(rx1 + 0.14), u(ry1 + 0.14)))
            if self.is_pmos:
                cell.shapes(l_nw).insert(pya.Box(u(gx0 - 0.20), u(gy0 - 0.20), u(gx1 + 0.20), u(gy1 + 0.20)))
            step = ct_s + ct_sp
            cx = gx0 + 0.5 * gr_w
            while cx < gx1 - 0.5 * gr_w:
                cell.shapes(l_ct).insert(pya.Box(u(cx - 0.045), u(gy0 + 0.5 * gr_w - 0.045), u(cx + 0.045), u(gy0 + 0.5 * gr_w + 0.045)))
                cell.shapes(l_ct).insert(pya.Box(u(cx - 0.045), u(gy1 - 0.5 * gr_w - 0.045), u(cx + 0.045), u(gy1 - 0.5 * gr_w + 0.045)))
                cx += step
            cy = gy0 + 0.5 * gr_w + step
            while cy <= gy1 - 0.5 * gr_w - step + 1e-9:  # CT_S_1 to the corner row
                cell.shapes(l_ct).insert(pya.Box(u(gx0 + 0.5 * gr_w - 0.045), u(cy - 0.045), u(gx0 + 0.5 * gr_w + 0.045), u(cy + 0.045)))
                cell.shapes(l_ct).insert(pya.Box(u(gx1 - 0.5 * gr_w - 0.045), u(cy - 0.045), u(gx1 - 0.5 * gr_w + 0.045), u(cy + 0.045)))
                cy += step

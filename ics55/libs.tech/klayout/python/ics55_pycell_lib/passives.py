import klayout.db as pya


def contact_ring(cell, u, x0, y0, x1, y1, rw, imp_layer, imp_enc=0.14):
    """A tap ring of active, M1 and implant, contacted all round.

    Contacts sit on the ring's centre line, 0.09 wide at a 0.23 pitch, so a
    contact never has more than two close neighbours.
    """
    ly = cell.layout()
    l_act, l_ct, l_m1 = ly.layer(2, 1), ly.layer(72, 1), ly.layer(81, 1)
    sides = [(x0, y0, x1, y0 + rw), (x0, y1 - rw, x1, y1), (x0, y0, x0 + rw, y1), (x1 - rw, y0, x1, y1)]
    for rx0, ry0, rx1, ry1 in sides:
        cell.shapes(l_act).insert(pya.Box(u(rx0), u(ry0), u(rx1), u(ry1)))
        cell.shapes(l_m1).insert(pya.Box(u(rx0), u(ry0), u(rx1), u(ry1)))
        cell.shapes(imp_layer).insert(
            pya.Box(u(rx0 - imp_enc), u(ry0 - imp_enc), u(rx1 + imp_enc), u(ry1 + imp_enc)))
    h, pitch = 0.045, 0.23

    def ct(cx, cy):
        cell.shapes(l_ct).insert(pya.Box(u(cx - h), u(cy - h), u(cx + h), u(cy + h)))

    cx, cy0, cy1 = x0 + 0.5 * rw, y0 + 0.5 * rw, y1 - 0.5 * rw
    while cx <= x1 - 0.5 * rw + 1e-9:
        ct(cx, cy0)
        ct(cx, cy1)
        cx += pitch
    cy = cy0 + pitch
    while cy <= cy1 - pitch + 1e-9:
        ct(x0 + 0.5 * rw, cy)
        ct(x1 - 0.5 * rw, cy)
        cy += pitch


class PolyRes(pya.PCellDeclarationHelper):
    def __init__(self, device_name="re_npo_sab_2t", ptype=False, hrp=False, rsh=269.0):
        super().__init__()
        self.device_name = device_name
        self.ptype = ptype
        self.hrp = hrp
        self.rsh = rsh
        self.param("w", self.TypeDouble, "Width (um)", default=2.0 if hrp else 0.5)
        self.param("l", self.TypeDouble, "Length (um)", default=5.0 if hrp else 2.0)

    def display_text_impl(self):
        rval = self.rsh * (self.l / max(self.w, 0.01))
        return f"{self.device_name}(W={self.w:.2f}u,L={self.l:.2f}u,R~{rval:.0f})"

    def produce_impl(self):
        ly = self.layout
        cell = self.cell
        dbu = ly.dbu

        def u(val):
            return int(round(val / dbu))

        w = max(float(self.w), 2.0 if self.hrp else 0.42)
        l = max(float(self.l), 2.0 if self.hrp else 0.42)
        sab_to_ct = 0.21  # POLYres_S_2: exactly 0.21
        ct_s = 0.09
        ct_sp = 0.13
        po_enc_ct = 0.08
        head = sab_to_ct + ct_s + po_enc_ct
        sab_ov = 0.22

        l_po = ly.layer(41, 1)
        l_pores = ly.layer(41, 4)
        l_sab = ly.layer(71, 1)
        l_ct = ly.layer(72, 1)
        l_m1 = ly.layer(81, 1)
        l_imp = ly.layer(53, 1) if self.ptype else ly.layer(52, 1)

        cell.shapes(l_po).insert(pya.Box(u(-head), u(0), u(l + head), u(w)))
        cell.shapes(l_sab).insert(pya.Box(u(0), u(-sab_ov), u(l), u(w + sab_ov)))
        if self.hrp:
            # HR poly: HPR marks the body and lines up with SAB (HRP_R_2); P+
            # covers the heads and overlaps SAB by 0.3 (HRP_O_1, HRP_R_1).
            pp_ov = 0.30
            l_pp = ly.layer(53, 1)
            cell.shapes(ly.layer(54, 1)).insert(pya.Box(u(-0.22), u(-0.22), u(l + 0.22), u(w + 0.22)))
            cell.shapes(ly.layer(385, 12)).insert(pya.Box(u(0), u(-sab_ov), u(l), u(w + sab_ov)))
            cell.shapes(l_pp).insert(pya.Box(u(-head - 0.18), u(-0.20), u(pp_ov), u(w + 0.20)))
            cell.shapes(l_pp).insert(pya.Box(u(l - pp_ov), u(-0.20), u(l + head + 0.18), u(w + 0.20)))
        else:
            cell.shapes(l_pores).insert(pya.Box(u(0), u(-0.22), u(l), u(w + 0.22)))
            cell.shapes(l_imp).insert(pya.Box(u(-head - 0.18), u(-0.20), u(l + head + 0.18), u(w + 0.20)))

        n_ct = max(1, int((w - 2.0 * po_enc_ct + ct_sp) / (ct_s + ct_sp)))
        span = n_ct * ct_s + (n_ct - 1) * ct_sp
        y0_base = 0.5 * (w - span)
        for cx in (-sab_to_ct - 0.5 * ct_s, l + sab_to_ct + 0.5 * ct_s):
            for j in range(n_ct):
                y0 = y0_base + j * (ct_s + ct_sp)
                cell.shapes(l_ct).insert(pya.Box(u(cx - 0.045), u(y0), u(cx + 0.045), u(y0 + ct_s)))
            cell.shapes(l_m1).insert(pya.Box(u(cx - 0.10), u(y0_base - 0.05), u(cx + 0.10), u(y0_base + span + 0.05)))


class DiffRes(pya.PCellDeclarationHelper):
    def __init__(self, device_name="re_ndif_sab_2t", ptype=False, rsh=118.0):
        super().__init__()
        self.device_name = device_name
        self.ptype = ptype
        self.rsh = rsh
        self.param("w", self.TypeDouble, "Width (um)", default=0.5)
        self.param("l", self.TypeDouble, "Length (um)", default=2.0)

    def display_text_impl(self):
        rval = self.rsh * (self.l / max(self.w, 0.01))
        return f"{self.device_name}(W={self.w:.2f}u,L={self.l:.2f}u,R~{rval:.0f})"

    def produce_impl(self):
        ly = self.layout
        cell = self.cell
        dbu = ly.dbu

        def u(val):
            return int(round(val / dbu))

        w = max(float(self.w), 0.42)
        l = max(float(self.l), 0.42)
        sab_to_ct = 0.21  # AAres_S_2: exactly 0.21
        ct_s = 0.09
        ct_sp = 0.13
        enc = 0.06
        head = sab_to_ct + ct_s + enc

        l_act = ly.layer(2, 1)
        l_actres = ly.layer(2, 4)
        l_nw = ly.layer(9, 1)
        l_sab = ly.layer(71, 1)
        l_ct = ly.layer(72, 1)
        l_m1 = ly.layer(81, 1)
        l_imp = ly.layer(53, 1) if self.ptype else ly.layer(52, 1)

        cell.shapes(l_act).insert(pya.Box(u(-head), u(0), u(l + head), u(w)))
        res_ov = 0.20  # AAres_EX_1: the marker ends 0.2 outside SAB
        cell.shapes(l_actres).insert(pya.Box(u(-res_ov), u(-0.22), u(l + res_ov), u(w + 0.22)))
        cell.shapes(l_sab).insert(pya.Box(u(0), u(-0.22), u(l), u(w + 0.22)))
        cell.shapes(l_imp).insert(pya.Box(u(-head - 0.18), u(-0.20), u(l + head + 0.18), u(w + 0.20)))
        if self.ptype:
            cell.shapes(l_nw).insert(pya.Box(u(-head - 0.24), u(-0.24), u(l + head + 0.24), u(w + 0.24)))

        n_ct = max(1, int((w - 2.0 * enc + ct_sp) / (ct_s + ct_sp)))
        span = n_ct * ct_s + (n_ct - 1) * ct_sp
        y0_base = 0.5 * (w - span)
        for cx in (-sab_to_ct - 0.5 * ct_s, l + sab_to_ct + 0.5 * ct_s):
            for j in range(n_ct):
                y0 = y0_base + j * (ct_s + ct_sp)
                cell.shapes(l_ct).insert(pya.Box(u(cx - 0.045), u(y0), u(cx + 0.045), u(y0 + ct_s)))
            cell.shapes(l_m1).insert(pya.Box(u(cx - 0.10), u(y0_base - 0.05), u(cx + 0.10), u(y0_base + span + 0.05)))


class MomCap(pya.PCellDeclarationHelper):
    def __init__(self):
        super().__init__()
        self.param("nf", self.TypeInt, "Fingers", default=10)
        self.param("l", self.TypeDouble, "Finger length (um)", default=5.0)
        self.param("w", self.TypeDouble, "Finger width (um)", default=0.10)
        self.param("s", self.TypeDouble, "Finger space (um)", default=0.10)
        self.param("bm", self.TypeInt, "Bottom metal (1..5)", default=1)
        self.param("tm", self.TypeInt, "Top metal (1..5)", default=4)

    def display_text_impl(self):
        return f"mom_2t(NF={self.nf},L={self.l:.2f}u,M{self.bm}-M{self.tm})"

    def produce_impl(self):
        ly = self.layout
        cell = self.cell
        dbu = ly.dbu

        def u(val):
            return int(round(val / dbu))

        nf = max(int(self.nf), 2)
        l = max(float(self.l), 1.0)
        w = max(float(self.w), 0.10)
        s = max(float(self.s), 0.10)
        bm = max(1, min(int(self.bm), 5))
        tm = max(bm, min(int(self.tm), 5))
        bus_w = 0.24
        gap = max(s, 0.12)
        pitch = w + s
        total_x = nf * w + (nf - 1) * s

        for m in range(bm, tm + 1):
            lm = ly.layer(80 + m, 1)
            lm_mom = ly.layer(80 + m, 10)
            cell.shapes(lm).insert(pya.Box(u(0), u(0), u(total_x), u(bus_w)))
            cell.shapes(lm).insert(pya.Box(u(0), u(bus_w + l + gap), u(total_x), u(2.0 * bus_w + l + gap)))
            for i in range(nf):
                x0 = i * pitch
                if i % 2 == 0:
                    cell.shapes(lm).insert(pya.Box(u(x0), u(bus_w), u(x0 + w), u(bus_w + l)))
                else:
                    cell.shapes(lm).insert(pya.Box(u(x0), u(bus_w + gap), u(x0 + w), u(bus_w + l + gap)))
            cell.shapes(lm_mom).insert(pya.Box(u(0), u(bus_w + 0.05), u(total_x), u(bus_w + l + gap - 0.05)))
            if m < tm:
                lv = ly.layer(90 + m, 1)
                vx = 0.08
                while vx < total_x - 0.12:
                    cell.shapes(lv).insert(pya.Box(u(vx), u(0.075), u(vx + 0.09), u(0.165)))
                    cell.shapes(lv).insert(pya.Box(u(vx), u(bus_w + l + gap + 0.075), u(vx + 0.09), u(bus_w + l + gap + 0.165)))
                    vx += 0.24
        cell.shapes(ly.layer(281, 12)).insert(pya.Box(u(-0.10), u(-0.10), u(total_x + 0.10), u(2.0 * bus_w + l + gap + 0.10)))


class Diode(pya.PCellDeclarationHelper):
    def __init__(self, device_name="dio_1p2_np_pw_lp", is_pp=False, hv=False):
        super().__init__()
        self.device_name = device_name
        self.is_pp = is_pp
        self.hv = hv
        self.param("w", self.TypeDouble, "Width (um)", default=1.0)
        self.param("l", self.TypeDouble, "Length (um)", default=1.0)

    def display_text_impl(self):
        return f"{self.device_name}({self.w:.2f}u x {self.l:.2f}u)"

    def produce_impl(self):
        ly = self.layout
        cell = self.cell
        dbu = ly.dbu

        def u(val):
            return int(round(val / dbu))

        w = max(float(self.w), 0.30)
        l = max(float(self.l), 0.30)
        l_act = ly.layer(2, 1)
        l_nw = ly.layer(9, 1)
        l_imp = ly.layer(53, 1) if self.is_pp else ly.layer(52, 1)
        l_ct = ly.layer(72, 1)
        l_m1 = ly.layer(81, 1)
        l_dio = ly.layer(191, 12)

        cell.shapes(l_act).insert(pya.Box(u(0), u(0), u(w), u(l)))
        cell.shapes(l_imp).insert(pya.Box(u(-0.18), u(-0.18), u(w + 0.18), u(l + 0.18)))
        cell.shapes(l_dio).insert(pya.Box(u(-0.10), u(-0.10), u(w + 0.10), u(l + 0.10)))
        if self.is_pp:
            # N+ well tap ring around the anode, so the well is not floating (NW1_R_1).
            t_sp, t_w = 0.50, 0.24  # MET1_S_3: 0.5 from a wide anode M1
            tx0, ty0, tx1, ty1 = -t_sp - t_w, -t_sp - t_w, w + t_sp + t_w, l + t_sp + t_w
            contact_ring(cell, u, tx0, ty0, tx1, ty1, t_w, ly.layer(52, 1))
            cell.shapes(l_nw).insert(pya.Box(u(tx0 - 0.24), u(ty0 - 0.24), u(tx1 + 0.24), u(ty1 + 0.24)))
        if self.hv == "3p3":
            cell.shapes(ly.layer(28, 1)).insert(pya.Box(u(-0.32), u(-0.32), u(w + 0.32), u(l + 0.32)))
        elif self.hv:
            cell.shapes(ly.layer(27, 1)).insert(pya.Box(u(-0.32), u(-0.32), u(w + 0.32), u(l + 0.32)))

        ct_s = 0.09
        ct_sp = 0.14  # CT_S_1a: 0.14 between contacts with 3 or more close neighbours
        enc = 0.06
        nx = max(1, int((w - 2.0 * enc + ct_sp) / (ct_s + ct_sp)))
        ny = max(1, int((l - 2.0 * enc + ct_sp) / (ct_s + ct_sp)))
        x0 = 0.5 * (w - (nx * ct_s + (nx - 1) * ct_sp))
        y0 = 0.5 * (l - (ny * ct_s + (ny - 1) * ct_sp))
        for ix in range(nx):
            for iy in range(ny):
                cx = x0 + ix * (ct_s + ct_sp)
                cy = y0 + iy * (ct_s + ct_sp)
                cell.shapes(l_ct).insert(pya.Box(u(cx), u(cy), u(cx + ct_s), u(cy + ct_s)))
        cell.shapes(l_m1).insert(pya.Box(u(0), u(0), u(w), u(l)))


class Bjt(pya.PCellDeclarationHelper):
    def __init__(self, device_name="vpnp1p2_2x_lp", is_npn=False, emit_size=2.0):
        super().__init__()
        self.device_name = device_name
        self.is_npn = is_npn
        self.emit_size = emit_size

    def display_text_impl(self):
        return self.device_name

    def produce_impl(self):
        ly = self.layout
        cell = self.cell
        dbu = ly.dbu

        def u(val):
            return int(round(val / dbu))

        s = float(self.emit_size)
        l_act = ly.layer(2, 1)
        l_dnw = ly.layer(7, 1)
        l_nw = ly.layer(9, 1)
        l_np = ly.layer(52, 1)
        l_pp = ly.layer(53, 1)
        l_ct = ly.layer(72, 1)
        l_m1 = ly.layer(81, 1)
        l_bjt = ly.layer(195, 12)

        cell.shapes(l_act).insert(pya.Box(u(0), u(0), u(s), u(s)))
        cell.shapes(l_m1).insert(pya.Box(u(0), u(0), u(s), u(s)))
        l_e_imp = l_np if self.is_npn else l_pp
        l_b_imp = l_pp if self.is_npn else l_np
        cell.shapes(l_e_imp).insert(pya.Box(u(-0.18), u(-0.18), u(s + 0.18), u(s + 0.18)))

        ct_s = 0.09
        ct_sp = 0.20
        n = max(1, int((s - 0.30 + ct_sp) / (ct_s + ct_sp)))
        o = 0.5 * (s - (n * ct_s + (n - 1) * ct_sp))
        for ix in range(n):
            for iy in range(n):
                cx = o + ix * (ct_s + ct_sp)
                cy = o + iy * (ct_s + ct_sp)
                cell.shapes(l_ct).insert(pya.Box(u(cx), u(cy), u(cx + ct_s), u(cy + ct_s)))

        b_sp = 0.55  # MET1_S_3: 0.5 from the wide emitter M1
        b_w = 0.30
        bx0, by0, bx1, by1 = -b_sp - b_w, -b_sp - b_w, s + b_sp + b_w, s + b_sp + b_w
        contact_ring(cell, u, bx0, by0, bx1, by1, b_w, l_b_imp)

        if self.is_npn:
            # DNW 1.0 outside the base ring; the collector NW ring reaches 1.0
            # outside the DNW edge (DNW_EN_1) and overlaps it by 0.5 (DNW_O_1).
            e = 1.0
            dx0, dy0, dx1, dy1 = bx0 - e, by0 - e, bx1 + e, by1 + e
            cell.shapes(l_dnw).insert(pya.Box(u(dx0), u(dy0), u(dx1), u(dy1)))
            nw_out, nw_in = 1.0, 0.5
            nw_ring = pya.Region(pya.Box(u(dx0 - nw_out), u(dy0 - nw_out), u(dx1 + nw_out), u(dy1 + nw_out)))
            nw_ring -= pya.Region(pya.Box(u(dx0 + nw_in), u(dy0 + nw_in), u(dx1 - nw_in), u(dy1 - nw_in)))
            cell.shapes(l_nw).insert(nw_ring)
            cw = 0.30
            contact_ring(cell, u, dx0 - 0.45, dy0 - 0.45, dx1 + 0.45, dy1 + 0.45, cw, l_np)
        else:
            cell.shapes(l_nw).insert(pya.Box(u(bx0 - 0.25), u(by0 - 0.25), u(bx1 + 0.25), u(by1 + 0.25)))
        cell.shapes(l_bjt).insert(pya.Box(u(bx0 - 0.35), u(by0 - 0.35), u(bx1 + 0.35), u(by1 + 0.35)))


class Varactor(pya.PCellDeclarationHelper):
    def __init__(self, device_name="var1p2_npd_nw_lp", hv=False):
        super().__init__()
        self.device_name = device_name
        self.hv = hv
        self.param("w", self.TypeDouble, "Width (um)", default=1.0)
        self.param("l", self.TypeDouble, "Length (um)", default=0.5 if not hv else 0.6)
        self.param("nf", self.TypeInt, "Fingers", default=2)

    def display_text_impl(self):
        return f"{self.device_name}(W={self.w:.2f}u,L={self.l:.2f}u,NF={self.nf})"

    def produce_impl(self):
        ly = self.layout
        cell = self.cell
        dbu = ly.dbu

        def u(val):
            return int(round(val / dbu))

        w = max(float(self.w), 0.30)
        l = max(float(self.l), 0.28 if self.hv else 0.12)
        nf = max(int(self.nf), 1)
        sd_ext = 0.24
        sd_mid = 0.26
        endcap = 0.16
        total_x = 2.0 * sd_ext + nf * l + (nf - 1) * sd_mid

        l_act = ly.layer(2, 1)
        l_nw = ly.layer(9, 1)
        l_po = ly.layer(41, 1)
        l_np = ly.layer(52, 1)
        l_ct = ly.layer(72, 1)
        l_m1 = ly.layer(81, 1)
        l_var = ly.layer(192, 12)
        l_varm = ly.layer(193, 12)

        cell.shapes(l_act).insert(pya.Box(u(0), u(0), u(total_x), u(w)))
        np_y = endcap + 0.15  # NP_EN_3
        cell.shapes(l_np).insert(pya.Box(u(-0.20), u(-np_y), u(total_x + 0.20), u(w + np_y)))
        cell.shapes(l_nw).insert(pya.Box(u(-0.30), u(-np_y - 0.10), u(total_x + 0.30), u(w + np_y + 0.10)))
        cell.shapes(l_var).insert(pya.Box(u(-0.15), u(-0.15), u(total_x + 0.15), u(w + 0.15)))
        cell.shapes(l_varm).insert(pya.Box(u(-0.15), u(-0.15), u(total_x + 0.15), u(w + 0.15)))
        # DG/TG coincide with the NW box (DG_EX_1/2, TG_EX_1/2 allow 0 extension).
        hv_box = pya.Box(u(-0.30), u(-np_y - 0.10), u(total_x + 0.30), u(w + np_y + 0.10))
        if self.hv == "3p3":
            cell.shapes(ly.layer(28, 1)).insert(hv_box)
        elif self.hv:
            cell.shapes(ly.layer(27, 1)).insert(hv_box)

        x = sd_ext
        for i in range(nf):
            cell.shapes(l_po).insert(pya.Box(u(x), u(-endcap), u(x + l), u(w + endcap)))
            x += l + sd_mid

        for cx in (0.09, total_x - 0.09):
            cell.shapes(l_ct).insert(pya.Box(u(cx - 0.045), u(0.5 * w - 0.045), u(cx + 0.045), u(0.5 * w + 0.045)))
            cell.shapes(l_m1).insert(pya.Box(u(cx - 0.09), u(0.5 * w - 0.12), u(cx + 0.09), u(0.5 * w + 0.12)))

# ics55-pdk-foss

Open-PDK packaging for ICsprout 55nm CMOS (`ics55-v2`).

## Setup
```bash
git clone --recursive https://github.com/trabdelbasset/ics55-pdk-foss.git
cd ics55-pdk-foss
make init-pdk
make install-klayout
```

## Layout
- `upstream/icsprout55-pdk/`: GitHub submodule (`openecos-projects/icsprout55-pdk`).
- `ics55/libs.ref/`: direct submodules for `ics55_pll` and `ics55_ddr_phy`, plus local links to `ics55_stdcell_{hvt,svt,lvt}` and `ics55_io` created by `make init-pdk`.
- `ics55/libs.tech/`: KLayout Salt extension (`ics55.lyp` from `display.drf`, `ICS55 PDK` menu, DRC, Antenna, LVS, 2.5D BEOL viewer, 29 Python PCells), Magic (5-corner RC extraction + multi-Vt/2.5V), Netgen, Xschem (58 device symbols), OpenROAD & LibreLane (5-corner OpenRCX rules, PDN, tapcell, techmaps, multi-corner Liberty), gdsfactory, OpenEMS, Palace, Verilog-A/OpenVAF, ngspice, Xyce, Gnucap, Qucs-S, and upstream links (`calibre`, `hspice`, `spectre`, `parasitics`) created by `make init-pdk`.
- `ics55/libs.doc/`: upstream docs linked by `make init-pdk` (`make -C upstream/icsprout55-pdk docs` for optional PDFs).
- `ics55/libs.qa/`: verification suite.

## Limitations
- **Device models**: Foundry SPICE models in `libs.tech/hspice/` and `libs.tech/spectre/` are encrypted (`.PROT RANDKEY` / `pragma protect`) and require commercial HSPICE or Spectre until unencrypted BSIM4/PSP models are published.
- **SRAM / ROM macros**: Not bundled in the PDK archive; generate custom macros on demand via the online compilers ([SRAM compiler](https://factory.openecos.com/ip/sram), [ROM compiler](https://factory.openecos.com/ip/rom)).

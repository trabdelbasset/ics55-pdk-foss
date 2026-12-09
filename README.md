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
- `upstream/icsprout55-pdk/`: upstream PDK submodule.
- `ics55/libs.ref/`: standard cells (SVT/HVT/LVT), IO, PLL, and DDR PHY.
- `ics55/libs.tech/`: tool decks and PDK configs (KLayout, Magic, Netgen, Xschem, OpenROAD, [LibreLane](ics55/libs.tech/librelane/README.md), gdsfactory, OpenEMS, Palace, OpenVAF, ngspice, Xyce, Gnucap, Qucs-S).
- `ics55/libs.doc/`: upstream documentation (`make -C upstream/icsprout55-pdk docs` for optional PDFs).
- `ics55/libs.qa/`: verification suite (`make verify`).

## Limitations
- **Device models**: Foundry SPICE models in `libs.tech/hspice/` and `libs.tech/spectre/` are encrypted (`.PROT RANDKEY` / `pragma protect`) and require commercial HSPICE or Spectre until unencrypted BSIM4/PSP models are published.
- **SRAM / ROM macros**: Not bundled in the PDK archive; generate custom macros on demand via the online compilers ([SRAM compiler](https://factory.openecos.com/ip/sram), [ROM compiler](https://factory.openecos.com/ip/rom)).

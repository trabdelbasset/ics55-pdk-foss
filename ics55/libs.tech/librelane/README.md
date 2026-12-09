# LibreLane

Macro flow (`Classic`):
```bash
librelane --manual-pdk --pdk-root $PDK_ROOT --pdk ics55 --scl ics55_stdcell -c MAGIC_EXT_USE_GDS=true config.json
```
Use `ics55_stdcell_hvt` or `ics55_stdcell_lvt` with `--scl` for HVT/LVT libraries.

Chip flow (`Chip` with IO padring, core-to-pad PDN ring, seal ring, dummy fill, and density check):
```bash
librelane --manual-pdk --pdk-root $PDK_ROOT --pdk ics55 --scl ics55_stdcell --pad ics55_io --flow Chip \
  -c PAD_CFG=$PDK_ROOT/ics55/libs.tech/librelane/ics55_io/pad_cfg.tcl \
  -c PDN_CFG=$PDK_ROOT/ics55/libs.tech/librelane/ics55_io/pdn_cfg.tcl \
  config.json
```

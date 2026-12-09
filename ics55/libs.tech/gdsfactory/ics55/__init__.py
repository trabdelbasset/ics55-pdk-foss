import gdsfactory as gf
from .layers import LAYER, LayerMapIcs55

PDK = gf.Pdk(
    name="ics55",
    layers=LAYER,
)

def get_pdk() -> gf.Pdk:
    return PDK

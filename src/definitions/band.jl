"""
    Bands

ADT module with main GNSS constellations.
"""
@data ADT_Band <: AbstractBand begin
    L1
    L2
    L5
    E1
    E5
    E6
end
@derive ADT_Band[Show]
add_adt_exports(ADT_Band)
import .ADT_Band
const Band = ADT_Band.Type

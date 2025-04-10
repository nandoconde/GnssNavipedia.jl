"""
    ADT_Constellation

ADT module with main GNSS constellations.
"""
@data ADT_Constellation <: AbstractConstellation begin
    GPS
    GALILEO
    GLONASS
    BEIDOU
    SBAS
    QZSS
    NAVIC
end
@derive ADT_Constellation[Show]
add_adt_exports(ADT_Constellation)
import .ADT_Constellation
const Constellation = ADT_Constellation.Type

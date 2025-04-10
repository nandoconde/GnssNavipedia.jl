"""
    ADT_NavData

ADT module with all types of navigation data.
"""
@data ADT_NavData begin # abstract type?
    # TODO add GPS
    INAV
    CNAV
    FNAV
end
@derive ADT_NavData[Show]
add_adt_exports(ADT_NavData)
import .ADT_NavData
const NavData = ADT_NavData.Type

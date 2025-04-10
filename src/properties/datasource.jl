"""
    ADT_DataSource

ADT module with all types of data sources GNSS signals may carry.
"""
@data ADT_DataSource begin
    Pilot
    Data(NavData)
end
@derive ADT_DataSource[Show]
add_adt_exports(ADT_DataSource)
import .ADT_DataSource
const DataSource = ADT_DataSource.Type

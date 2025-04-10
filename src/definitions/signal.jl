"""
    ADT_Signal

ADT module with all GNSS signal types.
"""
@data ADT_Signal <: AbstractSignal begin
    L1C
    L2C
    L5I
    L5Q
    E1B
    E1C
    E5aI
    E5aQ
    E5bI
    E5bQ
    E6B
    E6C
end
@derive ADT_Signal[Show]
add_adt_exports(ADT_Signal)
import .ADT_Signal
const Signal = ADT_Signal.Type

# proxy file
#   defers code inclusion to individual files per constellation
using .ADT_Signal
using .ADT_NavData
using .ADT_BasebandProperties
using .ADT_DataSource
using .ADT_DigitalModulation
using .ADT_SignalLevelEncoding
include("galileo.jl")
include("gps.jl")

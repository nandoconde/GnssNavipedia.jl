struct SpreadingCodeProperties
    length::Int64
    rate::Float64
end

struct ChipSource
    data::DataSource
    overlay::SpreadingCodeProperties
    primary::SpreadingCodeProperties
end

@data ADT_SignalLevelEncoding begin
    NRZ
    NRZI
end
@derive ADT_SignalLevelEncoding[Show]
add_adt_exports(ADT_SignalLevelEncoding)
import .ADT_SignalLevelEncoding
const SignalLevelEncoding = ADT_SignalLevelEncoding.Type

@data ADT_DigitalModulation begin
    BPSK
    struct BOCsin
        subcarrier_rate::Float64
    end
    struct BOCcos
        subcarrier_rate::Float64
    end
end
@derive ADT_DigitalModulation[Show]
add_adt_exports(ADT_DigitalModulation)
import .ADT_DigitalModulation
const DigitalModulation = ADT_DigitalModulation.Type

struct Modulator
    modulation::DigitalModulation
    encoding::SignalLevelEncoding
end

struct BasebandSignal
    source::ChipSource
    modulator::Modulator
end


@data ADT_BasebandProperties begin

    struct SingleSignal
        signal::BasebandSignal
    end

    struct MetaSignal
        signal1::BasebandSignal
        if1::Float64
        signal2::BasebandSignal
        if2::Float64
    end
end
@derive ADT_BasebandProperties[Show]
add_adt_exports(ADT_BasebandProperties)
import .ADT_BasebandProperties
const BasebandProperties = ADT_BasebandProperties.Type
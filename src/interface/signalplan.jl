function Interface.get_constellations(::Navipedia)
    return ADT_Constellation
end

function Interface.get_bands(::Navipedia)
    return ADT_Band
end

function Interface.get_signals(::Navipedia)
    return ADT_Signal
end

D_SIGNALS[E1B()] = SignalProperties(
    CarrierProperties(f_E1, 0.0, 0.5),
    SingleSignal(
        BasebandSignal(
            ChipSource(
                Data(INAV()),
                SpreadingCodeProperties(1, 250),
                SpreadingCodeProperties(4092, f₀)
            ),
            Modulator(BOCcos(f₀), NRZI())
        )
    )
)

D_SIGNALS[E1C()] = SignalProperties(
    CarrierProperties(f_E1, π, 0.5),
    SingleSignal(
        BasebandSignal(
            ChipSource(
                Pilot(),
                SpreadingCodeProperties(25, 250),
                SpreadingCodeProperties(4092, f₀)
            ),
            Modulator(BOCcos(f₀), NRZI())
        )
    )
)

D_SIGNALS[E5aI()] = SignalProperties(
    CarrierProperties(f_E5a, 0.0, 0.5),
    SingleSignal(
        BasebandSignal(
            ChipSource(
                Data(FNAV()),
                SpreadingCodeProperties(20, 1000),
                SpreadingCodeProperties(10230, 10f₀)
            ),
            Modulator(BPSK(), NRZI())
        )
    )
)

D_SIGNALS[E5aQ()] = SignalProperties(
    CarrierProperties(f_E5a, π / 2, 0.5),
    SingleSignal(
        BasebandSignal(
            ChipSource(
                Pilot(),
                SpreadingCodeProperties(100, 1000),
                SpreadingCodeProperties(10230, 10f₀)
            ),
            Modulator(BPSK(), NRZI())
        )
    )
)

D_SIGNALS[E5bI()] = SignalProperties(
    CarrierProperties(f_E5b, 0.0, 0.5),
    SingleSignal(
        BasebandSignal(
            ChipSource(
                Data(INAV()),
                SpreadingCodeProperties(4, 1000),
                SpreadingCodeProperties(10230, 10f₀)
            ),
            Modulator(BPSK(), NRZI())
        )
    )
)

D_SIGNALS[E5bQ()] = SignalProperties(
    CarrierProperties(f_E5b, π / 2, 0.5),
    SingleSignal(
        BasebandSignal(
            ChipSource(
                Pilot(),
                SpreadingCodeProperties(100, 1000),
                SpreadingCodeProperties(10230, 10f₀)
            ),
            Modulator(BPSK(), NRZI())
        )
    )
)


D_SIGNALS[E6B()] = SignalProperties(
    CarrierProperties(f_E6, 0.0, 0.5),
    SingleSignal(
        BasebandSignal(
            ChipSource(
                Data(CNAV()),
                SpreadingCodeProperties(1, 1000),
                SpreadingCodeProperties(5115, 5f₀)
            ),
            Modulator(BPSK(), NRZI())
        )
    )
)

D_SIGNALS[E6C()] = SignalProperties(
    CarrierProperties(f_E6, π, 0.5),
    SingleSignal(
        BasebandSignal(
            ChipSource(
                Pilot(),
                SpreadingCodeProperties(100, 1000),
                SpreadingCodeProperties(5115, 5f₀)
            ),
            Modulator(BPSK(), NRZI())
        )
    )
)

# Validation protocol

1. Preserve the original SLX and builder.
2. Export time-series signals with units and solver settings.
3. Compare stopping time, kinetic energy, braking energy, battery energy and SOC against analytical references.
4. Check nonnegative speed, motor power <= 40 kW, battery-side power <= 34 kW and SOC bounds.
5. Check energy closure: braking energy = friction energy + conversion losses + recovered energy.
6. Repeat with smaller solver steps and report numerical convergence.

Proposed baseline tolerances: 0.05 s stopping time, 0.5% energy error and 0.1 percentage point recovery ratio error. These are proposed acceptance criteria, not completed tests.

For future controller comparisons use identical initial states, road loads, braking demand and battery constraints.

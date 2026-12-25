# V01 scope validation — 2026-12-25

All nine scope screenshots supplied by the project lead were visually reviewed. This is not a raw numerical regression or experimental validation.

## Configuration
Mass 1500 kg; initial speed 20 m/s; prescribed acceleration -2 m/s²; battery 60 kWh; initial SOC 50%; stop time 15 s; ode45. Motor input power cap 40 kW and conversion efficiency 85% are inferred from plots and require block-parameter confirmation.

| Scope | Screenshot observation | Analytical reference |
|---|---|---|
| Velocity | 20 to 0 m/s at 10 s | max(20-2t,0) |
| Kinetic energy | 300 to 0 kJ | 750v² |
| Braking power | 60 to 0 kW | 3000v W |
| Braking energy | 0 to 300 kJ | Integral of braking power |
| Regen power | 34 kW plateau until ~3.33 s | 0.85 min(Pb,40000) |
| Mechanical braking | 20 to 0 kW by ~3.33 s | Pb-min(Pb,40000) |
| Recovered energy | ~227 kJ | 226.6667 kJ |
| Battery SOC | ~50.105% | 50.104938% |
| Recovery ratio | ~75.6% | 75.55556% |

Analytical stopping distance: 100 m. Energy budget: 226.6667 kJ recovered + 33.3333 kJ friction + 40 kJ conversion losses = 300 kJ.

## Limitations
Prescribed deceleration, constant efficiency, no road loads, no low-speed cutoff, no charge acceptance constraint. SOC saturation clips the output rather than preventing charging. No optimization claim is supported.

## Pending regression matrix
Speed (m/s), deceleration magnitude (m/s²): (20,2), (10,2), (30,2), (20,1), (20,4), (20,8), (0,2). Run beyond stopping time, export numerical signals, verify energy balance, nonnegative power, zero-speed behavior, and SOC consistency. Do not mark tests passed until executed.

Original screenshots, PDF, SLX and builder are not embedded in this text record.

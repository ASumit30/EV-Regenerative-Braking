# EV Regenerative Braking

**Team Asaksham | MATLAB & Simulink | Research in progress**

Regenerative braking energy recovery modelling and optimization for electric vehicles.

## Objective
Develop a reproducible simulation of EV braking, quantify recovered energy and evaluate constrained braking control strategies against a fixed baseline.

## Baseline V0.1
A constant-deceleration mathematical model with motor power saturation, conversion efficiency, friction braking and simplified battery SOC estimation.

| Metric | Analytical prediction |
|---|---:|
| Stopping time | 10 s |
| Initial kinetic energy | 300 kJ |
| Peak braking power | 60 kW |
| Recovered energy | 226.667 kJ |
| Recovery ratio | 75.556% |
| Final SOC | 50.10494% |

Local Scope photographs are visually consistent with the recovered energy and ratio. Exact numerical validation is pending. These are provisional simulation assumptions, not measured EV performance.

## Getting started
MATLAB and Simulink R2026b were used locally. Run `tests/check_analytical_baseline.m` for analytical reference checks. The original locally tested SLX and builder are pending upload.

## Repository layout
- `models/`: Simulink models
- `scripts/`: model generation
- `config/`: parameters
- `tests/`: validation
- `docs/`: technical documentation
- `research/`: literature review
- `datasets/`: driving cycles
- `results/`: simulation outputs
- `reports/`: project reports

## Roadmap
1. V0.1 mathematical baseline and numerical verification
2. V0.2 road loads and vehicle dynamics
3. V0.3 motor and battery constraints
4. V0.4 adaptive braking control
5. V0.5 standard driving cycles
6. V0.6 constrained optimization
7. V1.0 validated model

## Team
Team Asaksham — Sumit (lead), Rishabh and Subham.

See [baseline documentation](docs/baseline.md) and [changelog](CHANGELOG.md).

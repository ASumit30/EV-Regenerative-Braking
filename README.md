<div align="center">

# ⚡ EV Regenerative Braking

### Energy Recovery Modelling & Optimization

**TEAM ASAKSHAM**

![MATLAB](https://img.shields.io/badge/MATLAB-R2026b-orange)
![Simulink](https://img.shields.io/badge/Simulink-Modelling-blue)
![Stage](https://img.shields.io/badge/Stage-V01%20numerically%20verified-green)
![Validation](https://img.shields.io/badge/Validation-21%2F21%20recorded%20runs-green)

*Recover energy. Quantify losses. Optimize braking.*

[Architecture](#system-architecture) · [Results](#baseline-results) · [Reproduce](#reproducibility) · [Roadmap](#development-roadmap)

</div>

---

## Research objective

Develop a reproducible MATLAB/Simulink framework for evaluating regenerative braking in electric vehicles, comparing energy recovery strategies under equivalent braking demand and physical constraints.

The central research question is whether constrained adaptive braking can increase battery-side recovered energy without compromising stopping performance.

## System architecture

```mermaid
flowchart LR
 A[Braking demand] --> B[Vehicle velocity]
 B --> C[Kinetic energy]
 B --> D[Braking power]
 D --> E[Motor power limit]
 D --> F[Friction brake allocation]
 E --> F
 E --> G[Conversion efficiency]
 G --> H[Recovered energy]
 H --> I[Battery SOC]
 D --> J[Total braking energy]
 H --> K[Recovery ratio]
 J --> K
```

The current baseline uses prescribed deceleration, not a closed-loop vehicle plant. Road loads, battery charge acceptance and adaptive control are planned.

## Baseline results

| Metric | Analytical reference | Local evidence |
|---|---:|---|
| Initial velocity | 20 m/s | Velocity Scope |
| Stopping time | 10 s | Numerically checked |
| Initial kinetic energy | 300 kJ | Kinetic energy Scope |
| Peak braking demand | 60 kW | Numerically checked in recorded regression |
| Peak battery-side regen power | 34 kW | Numerically checked in recorded regression |
| Recovered energy | 226.667 kJ | Approximately 227 kJ |
| Recovery ratio | 75.556% | Approximately 75.5% |
| Final SOC | 50.10494% | Numerically checked in recorded regression |

### Energy budget — analytical

| Destination | Energy | Share |
|---|---:|---:|
| Battery recovery | 226.667 kJ | 75.56% |
| Friction braking | 33.333 kJ | 11.11% |
| Conversion losses | 40.000 kJ | 13.33% |

> These are results for one idealized braking event, not measured real-world EV efficiency or evidence of optimization superiority.

## Reproducibility

Requirements: MATLAB and Simulink (R2026b used locally).

Run the analytical reference check from the repository root:

```matlab
run('tests/check_analytical_baseline.m')
```

The authoritative model is `models/EV_Regen_Baseline_V01.slx`. Extract [the complete V01 package](EV_Regen_V01_Complete.zip) into a separate working directory, open MATLAB there and run `run_V01_regression('EV_Regen_Baseline_V01.slx')` using the script included in the archive. Recorded results: 21/21 runs passed and 7/7 scenarios converged. See [validation record](docs/V01_VALIDATION_FREEZE.md). See [baseline assumptions](docs/baseline.md), [validation protocol](docs/validation.md) and [parameter configuration](config/baseline_parameters.m).

## Repository map

| Directory | Purpose |
|---|---|
| [models](models/) | Versioned Simulink models |
| [scripts](scripts/) | Model generation |
| [config](config/) | SI-unit parameters |
| [tests](tests/) | Regression checks |
| [research](research/) | Literature and evidence |
| [datasets](datasets/) | Driving cycles and provenance |
| [results](results/) | Numerical outputs |
| [docs](docs/) | Architecture and validation |
| [reports](reports/) | Research deliverables |

## Development roadmap

| Stage | Deliverable | Status |
|---|---|---|
| V0.1 | Mathematical baseline | Numerically verified; 21/21 recorded runs passed |
| V0.2 | Longitudinal dynamics and road loads | Planned |
| V0.3 | Motor and battery constraints | Planned |
| V0.4 | Adaptive brake blending | Planned |
| V0.5 | Standard drive cycles | Planned |
| V0.6 | Constrained optimization | Planned |
| V1.0 | Reproducible validated model | Planned |

## Team Asaksham

Sumit (project lead), Rishabh and Subham.

## Research integrity

Report assumptions, units, solver settings and uncertainty. Preserve baseline versions and compare controllers under identical conditions. Do not interpret synthetic simulation results as experimental validation.

See [contribution guidelines](CONTRIBUTING.md) and [changelog](CHANGELOG.md).

---

<div align="center">Team Asaksham · Engineering research in progress</div>

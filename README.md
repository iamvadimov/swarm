# UAV Swarm Navigation Using GWO and SMA

This repository contains reference Julia implementations of two nature-inspired swarm intelligence algorithms applied to target-oriented UAV swarm navigation:

- **Grey Wolf Optimizer (GWO)**
- **Slime Mould Algorithm (SMA)**

The implementations were developed as part of a research study investigating swarm-based autonomous navigation and deception-oriented UAV swarm defense.

## Overview

Both algorithms model the behavior of a swarm of autonomous agents attempting to locate and approach a predefined target position in a continuous search space.

The repository includes:

| File | Description |
|--------|-------------|
| `gwo_swarm.jl` | Grey Wolf Optimizer implementation |
| `sma_swarm.jl` | Slime Mould Algorithm implementation |

The code is intentionally kept compact and easy to understand, making it suitable for educational purposes, algorithm experimentation, UAV swarm simulation studies, swarm intelligence research, and comparative optimization analysis.

## Grey Wolf Optimizer (GWO)

The Grey Wolf Optimizer is inspired by the social hierarchy and cooperative hunting behavior of grey wolves.

### Characteristics

- Simple implementation
- Fast convergence
- Low computational complexity
- Suitable for resource-constrained UAV platforms

Approximate computational complexity: `O(NT)`.

## Slime Mould Algorithm (SMA)

The Slime Mould Algorithm is inspired by the adaptive foraging behavior of *Physarum polycephalum*.

### Characteristics

- Strong global search capability
- Adaptive population behavior
- Improved exploration of complex search spaces
- Often achieves higher-quality solutions than simpler swarm optimizers

Approximate computational complexity: `O(NT log N)`.

## Example Usage

### GWO

```julia
target = [900.0, 900.0]
best_pos, best_fit = run_gwo(60, 2, 500, target, 0.0, 1000.0)
```

### SMA

```julia
target = [900.0, 900.0]
best_pos, best_fit = run_sma(60, 2, 500, target, 0.0, 1000.0)
```

## Research Context

These implementations were used in the study:

**Deception-Based Redirection of Attacking UAV Swarms Using Embedded Defender UAVs and Swarm Intelligence Algorithms**

The broader research investigates how a small number of defender UAVs can influence the collective behavior of an attacking UAV swarm by participating in the same optimization process and introducing controlled modifications into exchanged fitness information.

## Requirements

- Julia 1.8 or newer
- Standard Julia libraries only

No external dependencies are required.

## Disclaimer

These implementations are intended for research and educational purposes and are not intended for direct deployment in safety-critical autonomous systems.

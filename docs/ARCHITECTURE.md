# Architecture and Module Map

## Core flow

```text
Trace loader -> Simulator -> ABR policy -> QoE metrics -> CSV/plots/dashboard
```

## Key modules

### `src/abr_rl/data/trace_loader.py`
Loads trace files from CSV, TXT, LOG, or JSON.

### `src/abr_rl/sim/video_profile.py`
Defines segment duration, bitrate ladder, initial buffer, and chunk sizes.

### `src/abr_rl/sim/abr_simulator.py`
Simulates chunk download over a time-varying trace.

### `src/abr_rl/metrics/qoe.py`
Computes QoE reward and evaluation summary.

### `src/abr_rl/baselines/`
Contains rate-based, BOLA-inspired, and FESTIVE-inspired policies.

### `src/abr_rl/envs/abr_env.py`
Wraps the simulator in a Gymnasium-style environment.

### `src/abr_rl/rl/`
Contains the PyTorch model and PPO trainer.

### `dashboard/app.py`
Reads output files and visualizes training and evaluation results.

## Design principles
- easy to read,
- easy to extend,
- reproducible for academic demonstrations,
- suitable for PyCharm and Linux VM workflows.

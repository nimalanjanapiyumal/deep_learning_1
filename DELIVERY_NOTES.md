# Delivery Notes

This repository is packaged for the exact workflow requested:

- open in PyCharm,
- use git commit/push locally,
- git clone on Ubuntu VM,
- create virtual environment,
- run training, evaluation, and dashboard.

## Main entry points
- `scripts/create_sample_data.py`
- `scripts/train_ppo.py`
- `scripts/evaluate_all.py`
- `dashboard/app.py`

## What is already complete
- complete repo structure
- DRL PPO implementation in PyTorch
- Gymnasium-style ABR environment
- BOLA-inspired, FESTIVE-inspired, and rate-based baselines
- synthetic traces
- example results in `results/demo`
- Ubuntu bootstrap script
- Git/PyCharm/Ubuntu workflow guide

## Recommended next step
Push this folder to your Git remote, then clone the same repository on the Ubuntu VM and continue experiments there.

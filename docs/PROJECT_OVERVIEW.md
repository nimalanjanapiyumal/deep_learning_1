# Project Overview

## Title
Deep Reinforcement Learning based Adaptive Bitrate Selection for Multimedia Streaming over IP

## Project description
The system develops and evaluates a Deep Reinforcement Learning based Adaptive Bitrate (ABR) controller that dynamically selects video quality levels under varying network conditions to maximize Quality of Experience (QoE).

## Objectives
- Simulate realistic network variability through trace-driven playback and Ubuntu traffic control validation.
- Train and test a DRL agent using a Gymnasium-style environment and PyTorch.
- Benchmark against BOLA and FESTIVE style heuristics.
- Visualize learning and playback performance with Streamlit.

## Four-layer architecture
1. **Network emulator layer**  
   Works with public traces and can be validated with `tc/netem`.

2. **Video chunk simulator layer**  
   Models chunk download, buffer evolution, rebuffering, and bitrate switching.

3. **DRL agent layer**  
   Uses PPO to learn bitrate decisions from state observations.

4. **QoE evaluator layer**  
   Measures average bitrate, rebuffering, switching cost, and total QoE.

## Scope
- Offline trace-driven training and evaluation
- Support for synthetic traces and public trace repositories
- Benchmarking against classical ABR baselines
- Visualization of training and evaluation results

## Out of scope
- Server-side video encoding pipelines
- Multi-user congestion control coordination
- Full production deployment in a live CDN stack

## Technology stack
- Python 3.10+
- PyTorch
- Gymnasium-style environment interface
- Matplotlib and pandas
- Streamlit
- Ubuntu traffic control tools for network emulation validation

## Expected outputs
- PPO training script
- evaluation pipeline
- baseline comparison results
- interactive dashboard
- reproducible repo that can be opened in PyCharm and cloned to Ubuntu

# DRL Adaptive Bitrate Project for PyCharm and Ubuntu VM

This repository is a complete starter project for **Deep Reinforcement Learning based Adaptive Bitrate (ABR) selection** for multimedia streaming over IP. It is structured so you can:

1. open and develop it in **PyCharm** on your local machine,
2. **commit and push** the same repository to GitHub/GitLab/Bitbucket,
3. **clone it on an Ubuntu VM**, and
4. train, evaluate, and visualize results using the same commands.

The project includes:

- a trace-driven video chunk simulator,
- QoE evaluation metrics,
- baseline ABR controllers (**BOLA-inspired**, **FESTIVE-inspired**, and rate-based),
- a PPO implementation in PyTorch,
- a Streamlit dashboard,
- synthetic traces so the project runs immediately,
- Ubuntu setup scripts and Git workflow notes.

## Repository layout

```text
configs/         experiment settings
dashboard/       Streamlit app
data/            traces and dataset notes
docs/            architecture and deployment guides
scripts/         training, evaluation, setup, and data generation
src/abr_rl/      core Python package
tests/           unit tests
results/demo/    example outputs generated from a short demo run
```

## Quick start in PyCharm

### 1) Open the project
- Open PyCharm
- Select **Open**
- Choose this repository folder

### 2) Create the interpreter
Use **Python 3.10** or newer.

Recommended terminal commands inside the project:

```bash
python -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python -m pip install -e .
```

### 3) Generate sample traces
```bash
python scripts/create_sample_data.py
```

### 4) Train a demo PPO agent
```bash
python scripts/train_ppo.py --config configs/small_demo.yaml
```

### 5) Evaluate baselines and PPO
```bash
python scripts/evaluate_all.py --config configs/small_demo.yaml
```

### 6) Run the dashboard
```bash
streamlit run dashboard/app.py
```

## Git workflow from PyCharm to Ubuntu VM

A full version is in `docs/PYCHARM_TO_UBUNTU_VM_WORKFLOW.md`.

### Local machine
```bash
git init
git add .
git commit -m "Initial DRL ABR project"
git branch -M main
git remote add origin <your-repository-url>
git push -u origin main
```

### Ubuntu VM
```bash
sudo apt update
sudo apt install -y git python3 python3-venv python3-pip build-essential
git clone <your-repository-url>
cd DRL_ABR_PyCharm_VM_Repo
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python -m pip install -e .
python scripts/create_sample_data.py
python scripts/train_ppo.py --config configs/small_demo.yaml
```

## Real datasets

This repository runs immediately with the included synthetic traces. To evaluate on public traces:

- put FCC traces under `data/traces/fcc/`
- put Norway traces under `data/traces/norway/`
- put Pensieve traces under `data/traces/pensieve/`

Supported formats:
- `.csv` with `bandwidth_mbps` column
- `.txt` or `.log` with one value per line
- `.json` with a list of bandwidth values

## What is implemented

### State representation
The DRL agent observes:
- recent throughput history,
- recent download times,
- current buffer occupancy,
- previous bitrate,
- next chunk sizes at each bitrate level,
- remaining fraction of the video.

### Action space
A discrete action selects one bitrate level from the bitrate ladder.

### Reward
The default QoE reward is:

```text
reward = quality_score - 4.3 * rebuffer_seconds - 1.0 * smoothness_penalty
```

Where:
- `quality_score` is bitrate in Mbps,
- `smoothness_penalty` is the absolute bitrate change in Mbps.

### Included baselines
- **Rate-based**
- **BOLA-inspired**
- **FESTIVE-inspired**

The baseline implementations are intentionally lightweight and readable. They are suitable for research prototyping and project demonstrations.

## Important note on realism
This is a completed research project scaffold, not a production streaming stack. It emphasizes:
- trace-driven experimentation,
- network-awareness,
- reproducibility,
- clean code organization for academic work.

The included simulator is designed for training and evaluation. It can be paired with `tc/netem` on Ubuntu for more realistic validation, which is documented in the deployment guide.

## Useful commands

```bash
make setup
make sample-data
make train
make evaluate
make test
make dashboard
```

## Deliverables already included
- complete Python source code,
- configuration files,
- unit tests,
- setup scripts,
- documentation for PyCharm + Git + Ubuntu VM,
- synthetic traces,
- example result folder.

See `docs/PROJECT_OVERVIEW.md` for the architecture and `docs/PYCHARM_TO_UBUNTU_VM_WORKFLOW.md` for deployment steps.

## Demo results included
The `results/demo/` folder already contains one short synthetic training run, evaluation CSVs, comparison plots, and checkpoints so you can open the repo and immediately see a completed example. This included checkpoint is a **demo model**, not a final research-grade model. For report-quality experiments, retrain with larger trace collections and the `configs/default.yaml` settings.

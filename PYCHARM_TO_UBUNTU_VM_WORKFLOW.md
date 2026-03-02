# PyCharm to Git to Ubuntu VM Workflow

This guide is written for the exact workflow you asked for: build in **PyCharm**, push with **git**, and clone/run the same repo on an **Ubuntu VM**.

## A. Local setup in PyCharm

### 1. Open the repository
- Start PyCharm
- Choose **Open**
- Select the project folder

### 2. Configure Python
Use Python 3.10 or 3.11.

In the terminal:

```bash
python -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python -m pip install -e .
```

### 3. Run the project locally
```bash
python scripts/create_sample_data.py
python scripts/train_ppo.py --config configs/small_demo.yaml
python scripts/evaluate_all.py --config configs/small_demo.yaml
```

## B. Commit and push from local machine

If this is a new repository:

```bash
git init
git add .
git commit -m "Initial completed DRL ABR project"
git branch -M main
git remote add origin <your-remote-url>
git push -u origin main
```

If the repository already exists:

```bash
git add .
git commit -m "Update DRL ABR implementation and deployment files"
git push
```

## C. Clone on Ubuntu VM

### 1. Install system packages
```bash
sudo apt update
sudo apt install -y git python3 python3-venv python3-pip build-essential iproute2
```

### 2. Clone the repository
```bash
git clone <your-remote-url>
cd DRL_ABR_PyCharm_VM_Repo
```

### 3. Create virtual environment
```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
python -m pip install -r requirements.txt
python -m pip install -e .
```

### 4. Run the project
```bash
python scripts/create_sample_data.py
python scripts/train_ppo.py --config configs/small_demo.yaml
python scripts/evaluate_all.py --config configs/small_demo.yaml
streamlit run dashboard/app.py
```

## D. Optional Ubuntu bootstrap script
You can also run:

```bash
bash scripts/bootstrap_ubuntu_vm.sh
```

## E. Using tc/netem on Ubuntu
To emulate delay, jitter, and packet loss on Ubuntu:

```bash
sudo tc qdisc add dev eth0 root netem delay 30ms 5ms loss 0.5%
sudo tc qdisc show dev eth0
sudo tc qdisc del dev eth0 root
```

Bandwidth shaping example:

```bash
sudo tc qdisc add dev eth0 root tbf rate 8mbit burst 32kbit latency 400ms
sudo tc qdisc del dev eth0 root
```

Replace `eth0` with your interface name from:

```bash
ip link show
```

## F. Recommended development habit
- develop and test in PyCharm,
- commit often,
- push after each stable milestone,
- pull or clone the same repo on the VM,
- avoid editing different copies of the project by hand.

## G. Recommended demo sequence on the VM
1. generate traces  
2. run training  
3. run evaluation  
4. open Streamlit dashboard  
5. capture screenshots and figures for the report

## H. Files that matter most
- `scripts/train_ppo.py`
- `scripts/evaluate_all.py`
- `src/abr_rl/sim/abr_simulator.py`
- `src/abr_rl/envs/abr_env.py`
- `src/abr_rl/rl/ppo.py`
- `dashboard/app.py`

from __future__ import annotations

from __future__ import annotations

import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
SRC_ROOT = REPO_ROOT / "src"
if str(SRC_ROOT) not in sys.path:
    sys.path.insert(0, str(SRC_ROOT))

import argparse
from pathlib import Path

from abr_rl.config import load_config
from abr_rl.data.trace_loader import load_trace_directory
from abr_rl.envs.abr_env import ABRStreamingEnv
from abr_rl.metrics.qoe import QoEWeights
from abr_rl.rl.ppo import PPOTrainer
from abr_rl.sim.video_profile import VideoProfile
from abr_rl.utils.io import ensure_dir, save_json
from abr_rl.utils.plotting import plot_training_history


def build_env_fn(config):
    traces = load_trace_directory(config.data.train_dir)
    if not traces:
        raise FileNotFoundError(f"No training traces found in {config.data.train_dir}")
    trace_items = list(traces.items())
    state = {"idx": 0}

    profile = VideoProfile(**config.video.__dict__)
    reward_weights = QoEWeights(**config.reward.__dict__)

    def env_fn():
        name, trace = trace_items[state["idx"] % len(trace_items)]
        state["idx"] += 1
        return ABRStreamingEnv(trace_mbps=trace, profile=profile, reward_weights=reward_weights)

    return env_fn


def main() -> None:
    parser = argparse.ArgumentParser(description="Train PPO on the ABR environment.")
    parser.add_argument("--config", default="configs/small_demo.yaml", help="Path to YAML config.")
    args = parser.parse_args()

    config = load_config(args.config)
    out_dir = ensure_dir(config.output.run_dir)
    save_json(Path(out_dir) / "run_config.json", {
        "experiment_name": config.experiment_name,
        "seed": config.seed,
        "video": config.video.__dict__,
        "reward": config.reward.__dict__,
        "training": config.training.__dict__,
        "data": config.data.__dict__,
        "output": config.output.__dict__,
    })

    trainer = PPOTrainer(env_fn=build_env_fn(config), config=config)
    model_path, history_df = trainer.train()
    plot_training_history(Path(config.output.run_dir) / "training_history.csv", Path(config.output.run_dir) / "training_curve.png")

    print(f"Training completed. Final model saved at: {model_path}")
    print(history_df.tail())


if __name__ == "__main__":
    main()

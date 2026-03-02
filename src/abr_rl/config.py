from __future__ import annotations

from dataclasses import dataclass
from pathlib import Path
from typing import List
import yaml


@dataclass
class VideoConfig:
    segment_duration_s: float
    total_segments: int
    initial_buffer_s: float
    max_buffer_s: float
    network_overhead: float
    bitrate_kbps: List[int]
    history_length: int = 8


@dataclass
class RewardConfig:
    rebuffer_penalty: float = 4.3
    smoothness_penalty: float = 1.0


@dataclass
class TrainingConfig:
    total_timesteps: int = 20000
    timesteps_per_batch: int = 1024
    update_epochs: int = 8
    minibatch_size: int = 256
    gamma: float = 0.99
    gae_lambda: float = 0.95
    clip_range: float = 0.2
    learning_rate: float = 3e-4
    value_coef: float = 0.5
    entropy_coef: float = 0.01
    max_grad_norm: float = 0.5
    hidden_dim: int = 128
    checkpoint_every_updates: int = 5


@dataclass
class DataConfig:
    train_dir: str = "data/traces/synthetic_train"
    eval_dir: str = "data/traces/synthetic_test"


@dataclass
class OutputConfig:
    run_dir: str = "results/demo"


@dataclass
class ExperimentConfig:
    experiment_name: str
    seed: int
    video: VideoConfig
    reward: RewardConfig
    training: TrainingConfig
    data: DataConfig
    output: OutputConfig


def load_config(path: str | Path) -> ExperimentConfig:
    path = Path(path)
    with path.open("r", encoding="utf-8") as f:
        raw = yaml.safe_load(f)

    return ExperimentConfig(
        experiment_name=raw["experiment_name"],
        seed=int(raw.get("seed", 42)),
        video=VideoConfig(**raw["video"]),
        reward=RewardConfig(**raw["reward"]),
        training=TrainingConfig(**raw["training"]),
        data=DataConfig(**raw["data"]),
        output=OutputConfig(**raw["output"]),
    )

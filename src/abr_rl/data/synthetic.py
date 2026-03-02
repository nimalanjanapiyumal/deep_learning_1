from __future__ import annotations

from pathlib import Path
import math
import random

import numpy as np
import pandas as pd


def write_trace_csv(path: str | Path, values: np.ndarray) -> None:
    path = Path(path)
    path.parent.mkdir(parents=True, exist_ok=True)
    df = pd.DataFrame({"bandwidth_mbps": values.astype(float)})
    df.to_csv(path, index=False)


def step_trace(length: int, low: float, high: float, switch_at: int) -> np.ndarray:
    values = np.empty(length, dtype=np.float32)
    values[:switch_at] = low
    values[switch_at:] = high
    return values


def bursty_trace(length: int, base: float, noise: float, seed: int) -> np.ndarray:
    rng = np.random.default_rng(seed)
    values = base + rng.normal(0.0, noise, length)
    for i in range(0, length, 12):
        if rng.random() < 0.5:
            values[i:i + 3] *= rng.uniform(0.25, 0.65)
    return np.clip(values, 0.2, None).astype(np.float32)


def mobile_trace(length: int, seed: int) -> np.ndarray:
    rng = np.random.default_rng(seed)
    t = np.linspace(0, 5 * math.pi, length)
    seasonal = 4.0 + 2.2 * np.sin(t)
    noise = rng.normal(0.0, 0.7, length)
    values = seasonal + noise
    for i in range(8, length, 25):
        values[i:i + 4] *= rng.uniform(0.1, 0.35)
    return np.clip(values, 0.15, None).astype(np.float32)


def stable_trace(length: int, base: float, seed: int) -> np.ndarray:
    rng = np.random.default_rng(seed)
    values = base + rng.normal(0.0, 0.25, length)
    return np.clip(values, 0.3, None).astype(np.float32)


def mixed_trace(length: int, seed: int) -> np.ndarray:
    rng = np.random.default_rng(seed)
    blocks = []
    remaining = length
    while remaining > 0:
        block_len = min(remaining, int(rng.integers(8, 20)))
        profile = rng.choice(["stable", "bursty", "drop"])
        if profile == "stable":
            block = stable_trace(block_len, float(rng.uniform(2.0, 9.0)), int(rng.integers(0, 100000)))
        elif profile == "bursty":
            block = bursty_trace(block_len, float(rng.uniform(2.5, 8.5)), float(rng.uniform(0.4, 1.5)), int(rng.integers(0, 100000)))
        else:
            block = stable_trace(block_len, float(rng.uniform(2.0, 7.0)), int(rng.integers(0, 100000)))
            start = int(rng.integers(0, max(1, block_len - 3)))
            block[start:start + 3] *= rng.uniform(0.15, 0.4)
        blocks.append(block)
        remaining -= block_len
    return np.concatenate(blocks)[:length].astype(np.float32)

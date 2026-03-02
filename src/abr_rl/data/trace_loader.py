from __future__ import annotations

from pathlib import Path
from typing import Dict, Iterable, List
import json

import numpy as np
import pandas as pd


SUPPORTED_EXTENSIONS = {".csv", ".txt", ".log", ".json"}


def load_trace_file(path: str | Path) -> np.ndarray:
    path = Path(path)
    suffix = path.suffix.lower()

    if suffix == ".csv":
        df = pd.read_csv(path)
        if "bandwidth_mbps" in df.columns:
            values = df["bandwidth_mbps"].astype(float).to_numpy()
        else:
            first_col = df.columns[0]
            values = df[first_col].astype(float).to_numpy()
    elif suffix in {".txt", ".log"}:
        values = np.loadtxt(path, dtype=float)
    elif suffix == ".json":
        with path.open("r", encoding="utf-8") as f:
            values = np.array(json.load(f), dtype=float)
    else:
        raise ValueError(f"Unsupported trace format: {path}")

    values = np.asarray(values, dtype=np.float32).flatten()
    values = np.clip(values, 0.05, None)
    if values.size == 0:
        raise ValueError(f"Trace is empty: {path}")
    return values


def list_trace_files(directory: str | Path) -> List[Path]:
    directory = Path(directory)
    if not directory.exists():
        return []
    return sorted(
        p for p in directory.iterdir()
        if p.is_file() and p.suffix.lower() in SUPPORTED_EXTENSIONS
    )


def load_trace_directory(directory: str | Path) -> Dict[str, np.ndarray]:
    traces: Dict[str, np.ndarray] = {}
    for path in list_trace_files(directory):
        traces[path.stem] = load_trace_file(path)
    return traces


def split_traces(trace_dict: Dict[str, np.ndarray], ratio: float = 0.8) -> tuple[Dict[str, np.ndarray], Dict[str, np.ndarray]]:
    names = sorted(trace_dict.keys())
    cutoff = max(1, int(len(names) * ratio))
    train_names = names[:cutoff]
    test_names = names[cutoff:]
    return (
        {name: trace_dict[name] for name in train_names},
        {name: trace_dict[name] for name in test_names},
    )

from __future__ import annotations

from dataclasses import dataclass
from typing import List

import numpy as np


@dataclass
class VideoProfile:
    segment_duration_s: float
    bitrate_kbps: List[int]
    total_segments: int
    initial_buffer_s: float
    max_buffer_s: float
    network_overhead: float = 1.05
    history_length: int = 8

    @property
    def bitrate_mbps(self) -> np.ndarray:
        return np.array(self.bitrate_kbps, dtype=np.float32) / 1000.0

    @property
    def chunk_sizes_bytes(self) -> np.ndarray:
        bitrate_bps = np.array(self.bitrate_kbps, dtype=np.float32) * 1000.0
        sizes = bitrate_bps * self.segment_duration_s / 8.0
        sizes *= self.network_overhead
        return sizes.astype(np.float32)

from __future__ import annotations

from typing import Any, Dict, Tuple
import numpy as np

try:
    import gymnasium as gym  # type: ignore
except Exception:
    class _Env:
        pass
    class _GymModule:
        Env = _Env
    gym = _GymModule()

from abr_rl.metrics.qoe import QoEWeights
from abr_rl.sim.abr_simulator import ABRSimulator
from abr_rl.sim.video_profile import VideoProfile
from abr_rl.spaces import Box, Discrete


class ABRStreamingEnv(gym.Env):
    metadata = {"render.modes": []}

    def __init__(self, trace_mbps: np.ndarray, profile: VideoProfile, reward_weights: QoEWeights):
        super().__init__()
        self.simulator = ABRSimulator(trace_mbps=trace_mbps, profile=profile, reward_weights=reward_weights)
        self.observation_space = Box(low=0.0, high=10.0, shape=(self.simulator.observation_dim,), dtype=np.float32)
        self.action_space = Discrete(self.simulator.action_dim)

    def reset(self, *, seed: int | None = None, options: Dict[str, Any] | None = None) -> tuple[np.ndarray, Dict[str, Any]]:
        del seed, options
        obs = self.simulator.reset()
        return obs, {}

    def step(self, action: int) -> tuple[np.ndarray, float, bool, bool, Dict[str, Any]]:
        obs, reward, done, info = self.simulator.step(int(action))
        truncated = False
        return obs, reward, done, truncated, info

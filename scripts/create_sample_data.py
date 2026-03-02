from __future__ import annotations

from __future__ import annotations

import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[1]
SRC_ROOT = REPO_ROOT / "src"
if str(SRC_ROOT) not in sys.path:
    sys.path.insert(0, str(SRC_ROOT))

from pathlib import Path

from abr_rl.data.synthetic import (
    bursty_trace,
    mixed_trace,
    mobile_trace,
    stable_trace,
    step_trace,
    write_trace_csv,
)


def main() -> None:
    root = Path("data/traces")
    train_dir = root / "synthetic_train"
    test_dir = root / "synthetic_test"
    train_dir.mkdir(parents=True, exist_ok=True)
    test_dir.mkdir(parents=True, exist_ok=True)

    length = 180

    train_traces = {
        "train_stable_1.csv": stable_trace(length, 6.0, 11),
        "train_stable_2.csv": stable_trace(length, 4.5, 13),
        "train_bursty_1.csv": bursty_trace(length, 5.8, 1.4, 17),
        "train_bursty_2.csv": bursty_trace(length, 3.8, 1.1, 19),
        "train_mobile_1.csv": mobile_trace(length, 23),
        "train_mixed_1.csv": mixed_trace(length, 29),
        "train_step_up.csv": step_trace(length, 1.8, 7.2, 90),
        "train_step_down.csv": step_trace(length, 7.0, 1.4, 95),
    }

    test_traces = {
        "test_stable.csv": stable_trace(length, 5.2, 31),
        "test_mobile.csv": mobile_trace(length, 37),
        "test_mixed.csv": mixed_trace(length, 41),
        "test_step.csv": step_trace(length, 2.2, 6.5, 70),
    }

    for name, values in train_traces.items():
        write_trace_csv(train_dir / name, values)

    for name, values in test_traces.items():
        write_trace_csv(test_dir / name, values)

    print(f"Sample traces written to {root.resolve()}")


if __name__ == "__main__":
    main()

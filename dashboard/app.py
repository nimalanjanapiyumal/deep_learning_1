from __future__ import annotations

from pathlib import Path

import pandas as pd
import streamlit as st

RUN_DIR = Path("results/demo")

st.set_page_config(page_title="DRL ABR Dashboard", layout="wide")
st.title("DRL Adaptive Bitrate Project Dashboard")

st.markdown(
    """
This dashboard reads the outputs written by the training and evaluation scripts.
Run these first if the tables are empty:

- `python scripts/train_ppo.py --config configs/small_demo.yaml`
- `python scripts/evaluate_all.py --config configs/small_demo.yaml`
"""
)

history_path = RUN_DIR / "training_history.csv"
summary_path = RUN_DIR / "evaluation_summary.csv"
grouped_path = RUN_DIR / "evaluation_grouped.csv"

col1, col2 = st.columns(2)

with col1:
    st.subheader("Training history")
    if history_path.exists():
        history = pd.read_csv(history_path)
        st.dataframe(history, use_container_width=True)
        if {"total_steps", "episode_reward_mean"}.issubset(history.columns):
            st.line_chart(history.set_index("total_steps")["episode_reward_mean"])
    else:
        st.info("No training history found yet.")

with col2:
    st.subheader("Evaluation summary")
    if summary_path.exists():
        summary = pd.read_csv(summary_path)
        st.dataframe(summary, use_container_width=True)
    else:
        st.info("No evaluation summary found yet.")

st.subheader("Grouped algorithm comparison")
if grouped_path.exists():
    grouped = pd.read_csv(grouped_path)
    st.dataframe(grouped, use_container_width=True)
    numeric_cols = [c for c in grouped.columns if c != "algorithm"]
    chart_col = st.selectbox("Metric", options=numeric_cols, index=numeric_cols.index("total_qoe") if "total_qoe" in numeric_cols else 0)
    st.bar_chart(grouped.set_index("algorithm")[chart_col])
else:
    st.info("Grouped summary not found yet.")

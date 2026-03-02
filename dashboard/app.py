from __future__ import annotations

import json
from pathlib import Path
from typing import Iterable

import pandas as pd
import streamlit as st

try:
    import plotly.express as px
    import plotly.graph_objects as go
except Exception:  # pragma: no cover - optional dependency at runtime
    px = None
    go = None


RESULTS_ROOT = Path("results")
DEFAULT_RUN_DIR = RESULTS_ROOT / "professional_demo"


st.set_page_config(
    page_title="DRL ABR Professional Dashboard",
    page_icon="📺",
    layout="wide",
    initial_sidebar_state="expanded",
)


CUSTOM_CSS = """
<style>
.block-container {
    padding-top: 1.1rem;
    padding-bottom: 1.5rem;
}
.dashboard-card {
    background: linear-gradient(135deg, rgba(14,17,23,0.85), rgba(32,36,46,0.98));
    border: 1px solid rgba(120, 140, 180, 0.18);
    padding: 1rem 1.15rem;
    border-radius: 18px;
    box-shadow: 0 12px 32px rgba(0,0,0,0.15);
}
.dashboard-card h4 {
    margin-bottom: 0.25rem;
}
.mini-note {
    color: #8e9db2;
    font-size: 0.92rem;
}
.metric-label {
    color: #9fb0c8;
    font-size: 0.9rem;
    text-transform: uppercase;
    letter-spacing: 0.08em;
}
.metric-value {
    font-size: 2rem;
    font-weight: 700;
}
.arch-box {
    border: 1px solid rgba(127, 144, 183, 0.18);
    background: rgba(20, 24, 31, 0.65);
    border-radius: 16px;
    padding: 1rem;
    min-height: 160px;
}
</style>
"""
st.markdown(CUSTOM_CSS, unsafe_allow_html=True)


@st.cache_data(show_spinner=False)
def load_csv(path: str | Path) -> pd.DataFrame:
    path = Path(path)
    if not path.exists():
        return pd.DataFrame()
    return pd.read_csv(path)


@st.cache_data(show_spinner=False)
def load_json(path: str | Path) -> dict:
    path = Path(path)
    if not path.exists():
        return {}
    return json.loads(path.read_text(encoding="utf-8"))


@st.cache_data(show_spinner=False)
def load_text(path: str | Path) -> str:
    path = Path(path)
    if not path.exists():
        return ""
    return path.read_text(encoding="utf-8")


@st.cache_data(show_spinner=False)
def find_run_directories(root: str | Path) -> list[Path]:
    root = Path(root)
    if not root.exists():
        return []
    runs = []
    for candidate in root.iterdir():
        if candidate.is_dir() and ((candidate / "training_history.csv").exists() or (candidate / "evaluation_summary.csv").exists()):
            runs.append(candidate)
    return sorted(runs)


@st.cache_data(show_spinner=False)
def list_session_files(run_dir: str | Path) -> list[Path]:
    run_dir = Path(run_dir)
    sessions_root = run_dir / "sessions"
    if not sessions_root.exists():
        return []
    return sorted(sessions_root.rglob("*.csv"))


@st.cache_data(show_spinner=False)
def infer_algorithms(run_dir: str | Path) -> list[str]:
    files = list_session_files(run_dir)
    algos = sorted({path.parent.name for path in files})
    return algos


@st.cache_data(show_spinner=False)
def infer_traces(run_dir: str | Path) -> list[str]:
    files = list_session_files(run_dir)
    traces = sorted({path.stem for path in files})
    return traces


@st.cache_data(show_spinner=False)
def load_session(run_dir: str | Path, algorithm_folder: str, trace_name: str) -> pd.DataFrame:
    path = Path(run_dir) / "sessions" / algorithm_folder / f"{trace_name}.csv"
    return load_csv(path)


@st.cache_data(show_spinner=False)
def load_available_trace_catalogs(run_dir: str | Path) -> dict[str, pd.DataFrame]:
    run_dir = Path(run_dir)
    mapping = {}
    for name in ["train", "val", "eval"]:
        df = load_csv(run_dir / f"{name}_trace_catalog.csv")
        if not df.empty:
            mapping[name] = df
    return mapping



def render_metric_card(label: str, value: str, delta: str | None = None, help_text: str | None = None) -> None:
    delta_html = f"<div class='mini-note'>{delta}</div>" if delta else ""
    help_html = f"<div class='mini-note'>{help_text}</div>" if help_text else ""
    st.markdown(
        f"""
        <div class="dashboard-card">
            <div class="metric-label">{label}</div>
            <div class="metric-value">{value}</div>
            {delta_html}
            {help_html}
        </div>
        """,
        unsafe_allow_html=True,
    )



def render_architecture() -> None:
    st.markdown("### Four-layer architecture")
    col1, col2, col3, col4 = st.columns(4)
    layers = [
        ("1. Network emulator", "tc/netem or Mininet-WiFi replay profiles emulate changing bandwidth, delay, jitter, and loss."),
        ("2. Video chunk simulator", "Variable-size segments mimic content complexity and chunk-by-chunk download behavior under adaptive streaming."),
        ("3. DRL agent", "PPO policy consumes throughput history, download times, buffer occupancy, previous bitrate, and next-chunk sizes."),
        ("4. QoE evaluator", "Computes bitrate, rebuffering, smoothness, stall ratio, throughput, and total QoE for benchmarking."),
    ]
    for col, (title, text) in zip([col1, col2, col3, col4], layers):
        with col:
            st.markdown(f"<div class='arch-box'><h4>{title}</h4><div class='mini-note'>{text}</div></div>", unsafe_allow_html=True)



def chart_or_table_line(df: pd.DataFrame, x: str, y: str, color: str | None = None, title: str | None = None):
    if df.empty or x not in df.columns or y not in df.columns:
        st.info("No data available for this chart yet.")
        return
    if px is not None:
        fig = px.line(df, x=x, y=y, color=color, title=title)
        fig.update_layout(height=360, margin=dict(l=20, r=20, t=50, b=20))
        st.plotly_chart(fig, use_container_width=True)
    else:
        base = df.set_index(x)
        if color and color in df.columns:
            st.dataframe(df, use_container_width=True)
        else:
            st.line_chart(base[y])



def chart_or_table_bar(df: pd.DataFrame, x: str, y: str, color: str | None = None, title: str | None = None):
    if df.empty or x not in df.columns or y not in df.columns:
        st.info("No data available for this chart yet.")
        return
    if px is not None:
        fig = px.bar(df, x=x, y=y, color=color, title=title, barmode="group")
        fig.update_layout(height=360, margin=dict(l=20, r=20, t=50, b=20))
        st.plotly_chart(fig, use_container_width=True)
    else:
        st.bar_chart(df.set_index(x)[y])



def render_session_explorer(run_dir: Path) -> None:
    st.markdown("### Session explorer")
    algorithms = infer_algorithms(run_dir)
    traces = infer_traces(run_dir)
    if not algorithms or not traces:
        st.info("No per-session logs were found. Run evaluation to populate `results/.../sessions/`.")
        return

    col_a, col_b = st.columns([1, 1])
    with col_a:
        chosen_trace = st.selectbox("Trace", options=traces, index=0)
    with col_b:
        chosen_algorithms = st.multiselect("Algorithms", options=algorithms, default=algorithms[: min(2, len(algorithms))])

    if not chosen_algorithms:
        st.warning("Select at least one algorithm to compare sessions.")
        return

    session_frames = []
    for algo in chosen_algorithms:
        df = load_session(run_dir, algo, chosen_trace)
        if not df.empty:
            session_frames.append(df.assign(algorithm=algo))

    if not session_frames:
        st.info("Selected session logs are empty.")
        return

    session_df = pd.concat(session_frames, ignore_index=True)
    session_df["bitrate_mbps"] = session_df["bitrate_kbps"] / 1000.0

    st.dataframe(session_df, use_container_width=True, height=240)

    left, right = st.columns(2)
    with left:
        if px is not None:
            fig = px.line(
                session_df,
                x="segment_index",
                y="observed_throughput_mbps",
                color="algorithm",
                title="Observed throughput by segment",
                markers=True,
            )
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.line_chart(session_df.pivot_table(index="segment_index", columns="algorithm", values="observed_throughput_mbps"))
    with right:
        if px is not None:
            fig = px.line(
                session_df,
                x="segment_index",
                y="bitrate_mbps",
                color="algorithm",
                title="Chosen bitrate by segment",
                markers=True,
            )
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.line_chart(session_df.pivot_table(index="segment_index", columns="algorithm", values="bitrate_mbps"))

    left2, right2 = st.columns(2)
    with left2:
        if px is not None:
            fig = px.line(
                session_df,
                x="segment_index",
                y="buffer_after_s",
                color="algorithm",
                title="Playback buffer after each download",
            )
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.line_chart(session_df.pivot_table(index="segment_index", columns="algorithm", values="buffer_after_s"))
    with right2:
        if px is not None:
            fig = px.bar(
                session_df,
                x="segment_index",
                y="rebuffer_s",
                color="algorithm",
                title="Rebuffering time by segment",
                barmode="group",
            )
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.bar_chart(session_df.pivot_table(index="segment_index", columns="algorithm", values="rebuffer_s"))



def render_dataset_panel(run_dir: Path) -> None:
    catalogs = load_available_trace_catalogs(run_dir)
    if not catalogs:
        st.info("Dataset catalogs were not found yet. Train or evaluate once to generate them.")
        return

    split = st.selectbox("Dataset split", options=list(catalogs.keys()), index=0)
    catalog_df = catalogs[split]
    st.dataframe(catalog_df, use_container_width=True, height=260)

    col1, col2 = st.columns(2)
    with col1:
        chart_or_table_bar(
            catalog_df.groupby("scenario", as_index=False)["mean_mbps"].mean().sort_values("mean_mbps", ascending=False),
            x="scenario",
            y="mean_mbps",
            title="Average bandwidth by scenario",
        )
    with col2:
        if px is not None:
            fig = px.scatter(
                catalog_df,
                x="mean_mbps",
                y="p90_mbps",
                color="scenario",
                size="variation_ratio",
                hover_name="trace_name",
                title="Trace difficulty map",
            )
            st.plotly_chart(fig, use_container_width=True)
        else:
            st.dataframe(catalog_df[["trace_name", "scenario", "mean_mbps", "p90_mbps", "variation_ratio"]], use_container_width=True)



def main() -> None:
    st.title("Professional DRL-ABR Research Dashboard")
    st.caption("PyCharm → Git → Ubuntu VM workflow with dataset intelligence, PPO training analytics, QoE benchmarking, and tc/netem deployment support.")

    available_runs = find_run_directories(RESULTS_ROOT)
    if DEFAULT_RUN_DIR.exists() and DEFAULT_RUN_DIR not in available_runs:
        available_runs = [DEFAULT_RUN_DIR] + available_runs

    with st.sidebar:
        st.header("Workspace")
        run_options = [str(path) for path in available_runs] or [str(DEFAULT_RUN_DIR)]
        chosen_run_str = st.selectbox("Results directory", options=run_options, index=0)
        run_dir = Path(chosen_run_str)
        st.markdown("---")
        st.markdown("**Quick actions**")
        st.code("python scripts/create_sample_data.py", language="bash")
        st.code("python scripts/train_ppo.py --config configs/professional_demo.yaml", language="bash")
        st.code("python scripts/evaluate_all.py --config configs/professional_demo.yaml", language="bash")
        st.code("streamlit run dashboard/app.py", language="bash")

    history_df = load_csv(run_dir / "training_history.csv")
    summary_df = load_csv(run_dir / "evaluation_summary.csv")
    grouped_df = load_csv(run_dir / "evaluation_grouped.csv")
    leaderboard_df = load_csv(run_dir / "leaderboard.csv")
    run_config = load_json(run_dir / "run_config.json")
    training_summary = load_json(run_dir / "training_summary.json")

    top1, top2, top3, top4 = st.columns(4)
    with top1:
        render_metric_card(
            "Best algorithm",
            leaderboard_df.iloc[0]["algorithm"] if not leaderboard_df.empty else "N/A",
            delta=f"Mean QoE {leaderboard_df.iloc[0]['mean']:.2f}" if not leaderboard_df.empty else None,
            help_text="Based on the current evaluation leaderboard.",
        )
    with top2:
        render_metric_card(
            "Training traces",
            str(training_summary.get("training_traces", 0)),
            delta=f"Episodes {training_summary.get('episodes_recorded', 0)}",
            help_text="Trace repository used for PPO episode sampling.",
        )
    with top3:
        mean_rebuffer = summary_df["total_rebuffer_s"].mean() if not summary_df.empty and "total_rebuffer_s" in summary_df else 0.0
        render_metric_card(
            "Mean rebuffer",
            f"{mean_rebuffer:.2f}s",
            delta=None,
            help_text="Across all evaluated traces and algorithms.",
        )
    with top4:
        best_reward = history_df["episode_reward_mean"].max() if not history_df.empty and "episode_reward_mean" in history_df else 0.0
        render_metric_card(
            "Peak reward",
            f"{best_reward:.2f}",
            delta=f"Run: {run_config.get('experiment_name', run_dir.name)}",
            help_text="Best mean episode reward recorded during PPO updates.",
        )

    render_architecture()

    overview_tab, training_tab, benchmark_tab, session_tab, dataset_tab, deploy_tab = st.tabs(
        ["Executive overview", "Training analytics", "Benchmarking", "Session explorer", "Datasets", "Deployment"]
    )

    with overview_tab:
        left, right = st.columns([1.15, 1])
        with left:
            st.subheader("Project alignment")
            st.markdown(
                """
                - **Network emulator layer:** tc/netem export is included for replaying bandwidth profiles on Ubuntu.
                - **Video chunk simulator:** variable-size chunks model scene complexity instead of fixed-size segments only.
                - **DRL agent:** PPO now resamples traces every episode, which makes the training dataset actually matter.
                - **QoE evaluator:** benchmarking now tracks bitrate, rebuffering, stall ratio, switch counts, throughput, and total QoE.
                """
            )
            if run_config:
                st.subheader("Run configuration")
                st.json(run_config, expanded=False)
        with right:
            st.subheader("Leaderboard")
            if not leaderboard_df.empty:
                st.dataframe(leaderboard_df, use_container_width=True, height=220)
                chart_or_table_bar(leaderboard_df, x="algorithm", y="mean", title="Mean QoE by algorithm")
            else:
                st.info("Evaluation leaderboard not available yet.")

    with training_tab:
        st.subheader("PPO learning curves")
        if history_df.empty:
            st.info("No training history yet. Run a training job to populate this tab.")
        else:
            metric = st.selectbox(
                "Metric",
                options=[col for col in history_df.columns if col not in {"update"} and history_df[col].dtype != object],
                index=0,
            )
            chart_or_table_line(history_df, x="total_steps", y=metric, title=f"Training curve: {metric}")
            st.dataframe(history_df, use_container_width=True, height=260)

    with benchmark_tab:
        st.subheader("Algorithm comparison")
        if summary_df.empty:
            st.info("Run evaluation first to generate algorithm comparisons.")
        else:
            st.dataframe(summary_df, use_container_width=True, height=260)
            left, right = st.columns(2)
            with left:
                chart_or_table_bar(grouped_df, x="algorithm", y="total_qoe", title="Mean total QoE")
            with right:
                if px is not None:
                    fig = px.scatter(
                        summary_df,
                        x="average_bitrate_mbps",
                        y="total_rebuffer_s",
                        color="algorithm",
                        hover_name="trace",
                        size="switch_count" if "switch_count" in summary_df.columns else None,
                        title="Bitrate vs. rebuffer trade-off",
                    )
                    st.plotly_chart(fig, use_container_width=True)
                else:
                    st.dataframe(summary_df[["trace", "algorithm", "average_bitrate_mbps", "total_rebuffer_s"]], use_container_width=True)

    with session_tab:
        render_session_explorer(run_dir)

    with dataset_tab:
        st.subheader("Trace intelligence")
        render_dataset_panel(run_dir)

    with deploy_tab:
        st.subheader("PyCharm → Git → Ubuntu VM deployment")
        st.markdown(
            """
            1. Open the repository in **PyCharm** and create a Python 3.10 virtual environment.
            2. Commit and push the repository to GitHub/GitLab.
            3. On the Ubuntu VM, clone the repository, run `bash scripts/bootstrap_ubuntu_vm.sh`, then train/evaluate.
            4. Export a **tc/netem** replay script with `python scripts/export_netem_profile.py <trace.csv>`.
            """
        )
        st.code("python scripts/export_netem_profile.py data/traces/research/test/hotel_wifi_01.csv --output results/netem/hotel_wifi.sh", language="bash")
        st.code("bash results/netem/hotel_wifi.sh eth0", language="bash")
        workflow_doc = Path("docs/PYCHARM_TO_UBUNTU_VM_WORKFLOW.md")
        dataset_doc = Path("docs/DATASET_GUIDE.md")
        emulation_doc = Path("docs/NETWORK_EMULATION.md")
        if workflow_doc.exists():
            with st.expander("PyCharm and Git workflow guide"):
                st.markdown(load_text(workflow_doc))
        if dataset_doc.exists():
            with st.expander("Dataset guide"):
                st.markdown(load_text(dataset_doc))
        if emulation_doc.exists():
            with st.expander("Network emulation guide"):
                st.markdown(load_text(emulation_doc))


if __name__ == "__main__":
    main()

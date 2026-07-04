from pathlib import Path
import streamlit as st
import pandas as pd

st.set_page_config(
    page_title="Risk Ranking",
    layout="wide"
)

st.title("📊 SOC Risk Ranking")

BASE_DIR = Path(__file__).resolve().parents[2]
DATA_PATH = BASE_DIR / "outputs" / "prioritised_vulnerabilities_for_soc.csv"

@st.cache_data
def load_data():
    return pd.read_csv(DATA_PATH)

df = load_data()

st.metric(
    "Total Prioritized Vulnerabilities",
    len(df)
)

st.markdown("---")

st.subheader("Top Vulnerabilities")

st.dataframe(
    df.head(100),
    use_container_width=True
)

csv = df.to_csv(index=False).encode("utf-8")

st.download_button(
    label="⬇ Download Ranking CSV",
    data=csv,
    file_name="risk_ranking.csv",
    mime="text/csv"
)
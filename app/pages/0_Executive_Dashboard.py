from pathlib import Path
import streamlit as st
import pandas as pd

st.set_page_config(page_title="CVE Search", layout="wide")

st.title("🔍 CVE Explorer")
st.write("Search and explore vulnerabilities from the NVD-based dataset.")

BASE_DIR = Path(__file__).resolve().parents[2]
DATA_PATH = BASE_DIR / "data" / "nvd_prediction_dataset_with_id.csv"

@st.cache_data
def load_nvd_dataset():
    return pd.read_csv(DATA_PATH)

df = load_nvd_dataset()

st.metric("Total CVEs", f"{len(df):,}")

search_query = st.text_input("Search by CVE ID")

col1, col2, col3 = st.columns(3)

with col1:
    attack_vector = st.selectbox(
        "Attack Vector",
        ["All"] + sorted(df["attack_vector"].dropna().unique().tolist())
    )

with col2:
    attack_complexity = st.selectbox(
        "Attack Complexity",
        ["All"] + sorted(df["attack_complexity"].dropna().unique().tolist())
    )

with col3:
    privileges = st.selectbox(
        "Privileges Required",
        ["All"] + sorted(df["privileges_required"].dropna().unique().tolist())
    )

filtered_df = df.copy()

if search_query:
    filtered_df = filtered_df[
        filtered_df["cve_id"].astype(str).str.contains(search_query, case=False, na=False)
    ]

if attack_vector != "All":
    filtered_df = filtered_df[filtered_df["attack_vector"] == attack_vector]

if attack_complexity != "All":
    filtered_df = filtered_df[filtered_df["attack_complexity"] == attack_complexity]

if privileges != "All":
    filtered_df = filtered_df[filtered_df["privileges_required"] == privileges]

st.write(f"Showing {len(filtered_df):,} results")

columns_to_show = [
    "cve_id",
    "published_date",
    "base_score",
    "exploitability_score",
    "impact_score",
    "attack_vector",
    "attack_complexity",
    "privileges_required",
    "user_interaction",
    "scope",
    "days_since_published",
    "label"
]

st.dataframe(
    filtered_df[columns_to_show].head(500),
    use_container_width=True
)
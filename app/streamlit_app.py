import streamlit as st
import pandas as pd

st.set_page_config(
    page_title="VULNRANK Platform",
    page_icon="🛡️",
    layout="wide"
)

st.title("🛡️ VULNRANK Platform")
st.subheader("SOC Vulnerability Prioritization & Risk Intelligence Platform")

st.markdown("""
VULNRANK is a decision-support web platform that helps security and business teams
prioritize vulnerabilities based on severity, exploitability, attack conditions, and real-world risk.
""")

st.markdown("---")

col1, col2, col3 = st.columns(3)

col1.metric("Project Type", "Web Platform")
col2.metric("Main Focus", "Risk Intelligence")
col3.metric("Status", "In Development")

st.markdown("---")

st.header("Platform Modules")

st.write("""
- **CVE Search:** Search vulnerabilities by CVE ID, vendor, product, or keyword.
- **Risk Ranking:** View prioritized vulnerabilities for SOC patching decisions.
- **Risk Prediction:** Estimate risk level based on vulnerability characteristics.
- **Reports:** Download SOC-ready CSV reports and dashboards.
""")
import streamlit as st

st.set_page_config(page_title="Risk Prediction", layout="wide")

st.title("🤖 Risk Prediction")
st.write("Estimate exploitation risk based on vulnerability characteristics.")

base_score = st.slider("CVSS Base Score", 0.0, 10.0, 7.5)
exploitability_score = st.slider("Exploitability Score", 0.0, 4.0, 2.5)
impact_score = st.slider("Impact Score", 0.0, 6.0, 3.5)

attack_vector = st.selectbox(
    "Attack Vector",
    ["NETWORK", "LOCAL", "ADJACENT_NETWORK", "PHYSICAL"]
)

attack_complexity = st.selectbox(
    "Attack Complexity",
    ["LOW", "HIGH"]
)

privileges_required = st.selectbox(
    "Privileges Required",
    ["NONE", "LOW", "HIGH"]
)

user_interaction = st.selectbox(
    "User Interaction",
    ["NONE", "REQUIRED"]
)

score = 0

score += base_score * 5
score += exploitability_score * 8
score += impact_score * 4

if attack_vector == "NETWORK":
    score += 12

if attack_complexity == "LOW":
    score += 10

if privileges_required == "NONE":
    score += 8
elif privileges_required == "LOW":
    score += 4

if user_interaction == "NONE":
    score += 7

score = min(score, 100)

if score >= 80:
    tier = "Critical"
elif score >= 60:
    tier = "High"
elif score >= 40:
    tier = "Medium"
else:
    tier = "Low"

st.markdown("---")

col1, col2 = st.columns(2)

col1.metric("Predicted Risk Score", f"{score:.1f}/100")
col2.metric("Risk Tier", tier)

if tier == "Critical":
    st.error("Recommended Action: Patch immediately within 24–48 hours.")
elif tier == "High":
    st.warning("Recommended Action: Patch within 7 days.")
elif tier == "Medium":
    st.info("Recommended Action: Monitor and patch in the next patch cycle.")
else:
    st.success("Recommended Action: Low priority.")
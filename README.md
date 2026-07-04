
# A Data-Driven Vulnerability Exploitation Risk Intelligence System for SOC Prioritisation

## Overview

Modern Security Operations Centers (SOCs) face a critical operational challenge: the number of publicly disclosed software vulnerabilities continues to grow rapidly, while remediation resources remain limited. Security teams cannot patch every vulnerability immediately and must therefore prioritise remediation efforts.

Traditional vulnerability prioritisation approaches rely heavily on severity-based scoring systems such as the Common Vulnerability Scoring System (CVSS). However, empirical evidence shows that CVSS severity alone is often a poor predictor of real-world exploitation.

This project proposes a **data-driven vulnerability exploitation risk intelligence system** that combines machine learning, exploitability indicators, and security analytics to improve vulnerability prioritisation in SOC environments.

The system predicts exploitation likelihood and translates model predictions into actionable **SOC remediation decisions**, supported by an interactive Power BI dashboard.

---

# Problem Statement

Organisations typically face tens of thousands of vulnerabilities across their infrastructure. However:

- Only a small subset of vulnerabilities are actively exploited.
- Security teams lack reliable tools to identify which vulnerabilities represent the highest real-world risk.
- CVSS severity scores frequently overestimate risk and fail to capture exploitability dynamics.

As a result, security teams may waste resources patching low-risk vulnerabilities while missing those that attackers are actually exploiting.

This project addresses this challenge by developing a **machine learning-driven vulnerability prioritisation framework**.

---

# Project Objectives

The primary objectives of this project are:

1. Build a dataset combining vulnerability metadata and exploitability indicators.
2. Develop a machine learning model that predicts the likelihood of vulnerability exploitation.
3. Evaluate the effectiveness of model-driven prioritisation compared to severity-based approaches.
4. Translate predicted risk scores into actionable SOC remediation decisions.
5. Visualise exploitation patterns and prioritisation insights through an interactive Power BI dashboard.

---
# Key Contributions

This project provides several contributions to vulnerability intelligence research:

• A unified dataset combining NVD metadata and CISA KEV exploitation data  
• A machine learning framework for predicting exploitation likelihood  
• A prioritisation engine that converts model predictions into SOC remediation queues  
• A decision simulation framework that evaluates remediation efficiency under limited patching capacity  
• An interactive Power BI dashboard for operational security analytics

---

# Data Sources

The project integrates multiple public vulnerability intelligence sources:

### National Vulnerability Database (NVD)

Provides vulnerability metadata and CVSS metrics including:

- CVSS base score
- attack vector
- attack complexity
- privileges required
- user interaction

### CISA Known Exploited Vulnerabilities (KEV)

The CISA KEV catalog contains vulnerabilities that are confirmed to be exploited in the wild.

This dataset is used to label vulnerabilities and train the predictive model.

---

## System Architecture

The following diagram illustrates the architecture of the data-driven vulnerability exploitation risk intelligence system, from threat intelligence ingestion to SOC prioritisation and Power BI security analytics.

<p align="center">
  <img src="figures/system_architecture.png" width="900">
</p>

This architecture transforms raw vulnerability intelligence into actionable SOC remediation insights.

---

# Machine Learning Pipeline

The machine learning workflow consists of several stages:

### 1 Feature Engineering

Features are derived from CVSS metrics and vulnerability metadata, including:

- CVSS base score
- exploitability score
- attack vector
- attack complexity
- privileges required
- user interaction
- temporal exposure indicators

### 2 Handling Class Imbalance

Real-world exploitation events are rare relative to total vulnerabilities. To address this imbalance, the project explores techniques such as:

- class weighting
- balanced ensemble models
- advanced model evaluation metrics

### 3 Model Training

Multiple models were evaluated to estimate exploitation likelihood, including:

- Logistic Regression
- Random Forest
- Gradient Boosting

The final model outputs a **risk score representing predicted exploitation probability**.

### 4 Model Evaluation

The model is evaluated using metrics suitable for imbalanced classification:

- ROC-AUC
- Precision
- Recall
- Lift@K
- Recall@K

These metrics help determine how effectively the model identifies high-risk vulnerabilities within limited patching capacity.

---

# SOC Prioritisation Framework

Predicted exploitation probabilities are translated into **actionable SOC remediation decisions**.  
Rather than relying on severity alone, the framework converts model outputs into an operational queue that supports patching under limited capacity.

## Decision Inputs

The prioritisation logic uses the following signals:

- **Predicted exploitation risk** (model output / risk_score)
- **Exploitability characteristics**
- **Attack surface exposure**

## Decision Rules (Operational Mapping)

Each vulnerability is assigned an SOC action tier based on its predicted exploitation risk:

- **Patch Immediately (Red)**: highest predicted exploitation risk
- **Prioritise Remediation (Yellow)**: elevated risk
- **Monitor (Blue)**: lower risk

The resulting SOC action is stored in the column **risk_tier**.

## SOC Remediation Queue Outputs

Two remediation queues are generated:

- **prioritised_vulnerabilities_for_soc.csv**  
Full ranked list of vulnerabilities with risk scores and recommended SOC action tier.

- **Top50_SOC_Queue.csv**  
The Top 50 highest-risk vulnerabilities sorted by **risk_score**.

This framework enables security teams to focus first on vulnerabilities with the strongest indicators of real-world exploitation risk.

---

# Example SOC Patch Queue

| CVE | Risk Score | SOC Action |
|----|----|----|
| CVE-2021-44228 | 0.93 | Patch Immediately |
| CVE-2020-1472 | 0.88 | Patch Immediately |
| CVE-2019-0708 | 0.85 | Prioritise Remediation |

---

# Power BI Dashboard

An interactive Power BI dashboard was developed to visualise exploitation risk patterns and support security decision-making.

The dashboard includes several analytical views:

### SOC Executive Overview

High-level security posture including:

- total vulnerabilities
- exploited vulnerabilities
- exploitation rate

### Risk & Severity Analysis

Compares CVSS severity with observed exploitation patterns to highlight the gap between theoretical risk and real-world attacks.

### Attack Surface & Access Conditions

Analyses exploitation requirements including:

- attack vector distribution
- attack complexity
- user interaction requirements

### Exploitability Drivers & Automation

Identifies vulnerabilities that are particularly suitable for automated exploitation campaigns.

### Exploitation Readiness Profile

Examines vulnerabilities with characteristics that make them highly exploitable.

### Temporal Dynamics & Exploitation Lag

Analyses the delay between vulnerability disclosure and real-world exploitation.

### SOC Prioritisation & Decision Simulation

Demonstrates how model-driven prioritisation can improve vulnerability remediation efficiency.

---

# Key Insights

The analysis reveals several important findings:

- Many exploited vulnerabilities require **low attack complexity**.
- **Network-accessible vulnerabilities dominate real-world exploitation**.
- CVSS severity alone does **not reliably predict exploitation likelihood**.
- Some vulnerabilities are exploited **years after initial disclosure**, highlighting long-term exposure risks.

These insights reinforce the need for **data-driven vulnerability prioritisation strategies**.

---

# Technologies Used

The project leverages a range of data science and security analytics tools:

Python  
Pandas  
Scikit-learn  
SHAP  
PostgreSQL  
Power BI  

---

# Project Structure

```
project_root/
│
├── notebooks/
│   ├── 01_build_prediction_dataset.ipynb
│   ├── 02_predictive_modeling.ipynb
│   ├── 03_advanced_models_and_imbalance_handling.ipynb
│   ├── 04_postgresql_soc_data_overview.ipynb
│   ├── 05_security_prioritization_and_evaluation.ipynb
│   ├── 06_model_explainability_and_trust.ipynb
│   ├── 07_export_for_powerbi.ipynb
│   └── 08_soc_decision_simulation.ipynb
│
├── data/
├── models/
├── dashboard/
└── reports/
```

The project is organised as a modular vulnerability intelligence pipeline, separating data processing, modelling, and dashboard visualisation components.

---
# How to Run the Project

1. Install required dependencies

pip install -r requirements.txt

2. Run notebooks in order:

01_build_prediction_dataset.ipynb  
02_predictive_modeling.ipynb  
03_advanced_models_and_imbalance_handling.ipynb  
04_postgresql_soc_data_overview.ipynb  
05_security_prioritization_and_evaluation.ipynb  
06_model_explainability_and_trust.ipynb  
07_export_for_powerbi.ipynb  
08_soc_decision_simulation.ipynb  

3. Open the Power BI dashboard located in the dashboard/ folder.

---

# Limitations

Several limitations should be considered:

- Exploitability metrics are not available for all vulnerabilities.
- Historical exploitation data may contain reporting bias.
- The model relies on publicly available datasets and may not capture organisation-specific risk factors.

---

# Future Work

Potential improvements include:

- integrating additional threat intelligence feeds
- incorporating exploit availability signals
- deploying the system as a real-time SOC prioritisation platform
- integrating with vulnerability management systems

---

# Author

Software Engineering Graduation Project  
Cybersecurity Data Analytics & Vulnerability Intelligence  

Ostim Technical University
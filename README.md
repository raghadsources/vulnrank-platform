# VULNRANK

### Enterprise Platform for Machine Learning-Based Vulnerability Prioritization, Cybersecurity Analytics, and SOC Decision Support
<p align="center">
  <img src="figures/dashboard_preview.png" width="1000">
</p>

# Graduation Project

**VULNRANK** was developed as my **Software Engineering Graduation Project** at **Ostim Technical University**.

The project received the **highest evaluation score (100/100)** for successfully integrating cybersecurity, machine learning, software engineering, and business intelligence into a practical vulnerability prioritization platform.

Unlike traditional vulnerability management solutions that rely solely on CVSS severity scores, VULNRANK predicts exploitation probability using supervised machine learning models and transforms those predictions into actionable SOC remediation decisions through an interactive Streamlit web application and Power BI dashboards.

## Overview

Modern Security Operations Centers (SOCs) face a critical operational challenge: the number of publicly disclosed software vulnerabilities continues to grow rapidly, while remediation resources remain limited. Security teams cannot patch every vulnerability immediately and must therefore prioritise remediation efforts.

Traditional vulnerability prioritisation approaches rely heavily on severity-based scoring systems such as the Common Vulnerability Scoring System (CVSS). However, empirical evidence shows that CVSS severity alone is often a poor predictor of real-world exploitation.

This project proposes a **data-driven vulnerability exploitation risk intelligence system** that combines machine learning, exploitability indicators, and security analytics to improve vulnerability prioritisation in SOC environments.

The system predicts exploitation likelihood and translates model predictions into actionable **SOC remediation decisions**, supported by an interactive Power BI dashboard.

---
# Key Features

- Machine Learning-based Vulnerability Prioritization
- CVE Search and Filtering
- Exploitation Risk Prediction
- SOC Risk Ranking
- Interactive Streamlit Web Application
- Power BI Executive Dashboards
- PostgreSQL Integration
- Automated Risk Scoring
- Executive Security Reporting
- Data-Driven Decision Support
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
<p align="center">
<img src="figures/soc_risk_intelligence_workflow.png" width="900">
</p>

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

## Model Performance

The predictive models were evaluated using multiple performance metrics designed for highly imbalanced cybersecurity datasets.

The evaluation demonstrated that machine learning can significantly improve vulnerability prioritization compared to traditional severity-based approaches by identifying vulnerabilities with the highest probability of real-world exploitation.

---
<p align="center">
<img src="figures/pr_curve_model.png" width="850">
</p> 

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


# Streamlit Web Application

VULNRANK includes an interactive multi-page Streamlit application designed for Security Operations Center (SOC) analysts.

The application provides:

- Executive Dashboard
- CVE Search
- Risk Ranking
- Risk Prediction
- Reports & Analytics

The Streamlit interface enables analysts to explore vulnerability intelligence, prioritize remediation efforts, and visualize machine learning predictions in real time.

---

# Power BI Dashboard

An interactive Power BI dashboard was developed to visualise exploitation risk patterns and support security decision-making.

The dashboard includes several analytical views:

# Business Impact

VULNRANK enables organizations to:

- Prioritize vulnerabilities using predictive analytics.
- Reduce remediation effort.
- Improve SOC decision making.
- Focus resources on vulnerabilities with the highest exploitation probability.
- Transform vulnerability intelligence into executive-level security insights.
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

## Programming

- Python

## Machine Learning

- Scikit-learn
- Pandas
- NumPy
- SHAP

## Web Application

- Streamlit

## Database

- PostgreSQL
- SQLite

## Visualization

- Power BI

## Development

- Git
- GitHub
- Jupyter Notebook
---

# Project Structure

```text
VULNRANK/
│
├── app/
├── dashboard/
├── data/
├── database/
├── docs/
├── figures/
├── models/
├── notebooks/
├── outputs/
├── reports/
├── requirements.txt
└── README.md
```

The project is organised as a modular vulnerability intelligence pipeline, separating data processing, modelling, and dashboard visualisation components.

---
# How to Run the Project

Run the Streamlit application:

```bash
streamlit run app/streamlit_app.py
```

Open the Power BI dashboard to explore executive cybersecurity analytics.

---

# Limitations

Several limitations should be considered:

- Exploitability metrics are not available for all vulnerabilities.
- Historical exploitation data may contain reporting bias.
- The model relies on publicly available datasets and may not capture organisation-specific risk factors.

---

# Project Results

The final platform successfully achieved the following objectives:

- Developed an end-to-end cybersecurity analytics pipeline.
- Built machine learning models for vulnerability exploitation prediction.
- Generated automated SOC remediation queues.
- Delivered a multi-page Streamlit web application.
- Integrated PostgreSQL for cybersecurity data management.
- Produced executive Power BI dashboards for security decision support.

---


# Future Work

Potential improvements include:

- integrating additional threat intelligence feeds
- incorporating exploit availability signals
- deploying the system as a real-time SOC prioritisation platform
- integrating with vulnerability management systems

---

# Author

**Raghad Ali**

Software Engineer

Software Engineering Graduation Project (100/100)

Specializations:

- Machine Learning
- Cybersecurity Analytics
- Data Engineering
- Power BI
- Python Development

Ostim Technical University
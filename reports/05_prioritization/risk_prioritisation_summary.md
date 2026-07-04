# Vulnerability Risk Prioritisation Strategy

This document explains how vulnerabilities are prioritised in the SOC Vulnerability Exploitation Risk Intelligence System.

## 1. Risk Prediction

The machine learning model predicts the probability that a vulnerability will be exploited in real-world attacks. 

Each vulnerability receives a predicted exploitation risk score between 0 and 1.

Higher scores indicate a higher likelihood of exploitation.

## 2. Risk-Based Prioritisation

Instead of relying solely on CVSS severity, vulnerabilities are ranked based on the predicted exploitation probability.

This allows Security Operations Centers (SOCs) to focus remediation efforts on vulnerabilities that are more likely to be actively exploited.

## 3. Risk Threshold Selection

A risk threshold can be used to identify high-risk vulnerabilities.

Example threshold:

Predicted Exploitation Risk ≥ 0.80

Vulnerabilities above this threshold are considered high priority.

These vulnerabilities should be patched as soon as possible.

## 4. Top-K Prioritisation Strategy

In many real-world SOC environments, patching capacity is limited.

Therefore, the system supports a Top-K prioritisation strategy.

Examples:

Top 50 vulnerabilities  
Top 100 vulnerabilities  
Top 250 vulnerabilities  

The highest-risk vulnerabilities are selected based on their predicted exploitation score.

## 5. Operational SOC Patch Queue

The prioritised vulnerabilities are exported as a patch queue that can be used directly by SOC teams.

Example outputs include:

Top50_SOC_Queue.csv  
top_50_patch_list.csv

This patch queue provides an operational remediation plan for vulnerability management teams.

## 6. Practical Benefit

Risk-based prioritisation significantly improves the efficiency of vulnerability management.

By focusing on vulnerabilities with higher exploitation probability, organisations can reduce exposure to real-world cyber attacks even when remediation resources are limited.
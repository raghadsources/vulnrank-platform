/* ============================================================
   Cyber Threats SOC Schema (DDL)
   File: database/cyber_threats_soc_schema.sql
   DB: PostgreSQL
   Purpose:
     - Store CVE metadata (NVD-like)
     - Store CISA KEV flags and dates
     - Store ML scoring outputs (risk_score, risk_tier)
     - Provide a SOC-ready view and Top50 queue query
   ============================================================ */

-- 0) Schema
CREATE SCHEMA IF NOT EXISTS soc;

-- 1) Dimensions
CREATE TABLE IF NOT EXISTS soc.dim_product (
    product_id       BIGSERIAL PRIMARY KEY,
    vendor_name      TEXT NOT NULL,
    product_name     TEXT NOT NULL,
    version_text     TEXT,
    vendor_norm      TEXT,
    product_norm     TEXT,
    created_at       TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT uq_dim_product UNIQUE (vendor_name, product_name, version_text)
);

CREATE TABLE IF NOT EXISTS soc.dim_cve (
    cve_id               TEXT PRIMARY KEY,
    published_date       DATE,
    last_modified_date   DATE,
    description          TEXT,

    -- Core CVSS-like fields (store whatever you have)
    base_score           NUMERIC(4,1),
    exploitability_score NUMERIC(4,1),
    impact_score         NUMERIC(4,1),

    attack_vector        TEXT,
    attack_complexity    TEXT,
    privileges_required  TEXT,
    user_interaction     TEXT,
    scope               TEXT,
    confidentiality_impact TEXT,
    integrity_impact       TEXT,
    availability_impact    TEXT,

    created_at           TIMESTAMP NOT NULL DEFAULT NOW(),

    CONSTRAINT ck_scores_nonnegative
        CHECK (
            (base_score IS NULL OR base_score >= 0)
            AND (exploitability_score IS NULL OR exploitability_score >= 0)
            AND (impact_score IS NULL OR impact_score >= 0)
        )
);

-- 2) Facts / Links
CREATE TABLE IF NOT EXISTS soc.fact_cve_product (
    cve_id      TEXT NOT NULL,
    product_id  BIGINT NOT NULL,
    evidence    TEXT, -- e.g., "NVD CPE match", "Extracted entity"
    created_at  TIMESTAMP NOT NULL DEFAULT NOW(),
    PRIMARY KEY (cve_id, product_id),
    CONSTRAINT fk_cve_product_cve
        FOREIGN KEY (cve_id) REFERENCES soc.dim_cve(cve_id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_cve_product_product
        FOREIGN KEY (product_id) REFERENCES soc.dim_product(product_id)
        ON UPDATE CASCADE ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS soc.fact_kev (
    cve_id              TEXT PRIMARY KEY,
    kev_date_added      DATE,
    kev_due_date        DATE,
    kev_vendor_project  TEXT,
    kev_product         TEXT,
    kev_required_action TEXT,
    kev_notes           TEXT,
    created_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    CONSTRAINT fk_kev_cve
        FOREIGN KEY (cve_id) REFERENCES soc.dim_cve(cve_id)
        ON UPDATE CASCADE ON DELETE CASCADE
);

-- ML / Risk Scoring outputs (one row per CVE per model run)
CREATE TABLE IF NOT EXISTS soc.fact_risk_scoring (
    scoring_id     BIGSERIAL PRIMARY KEY,
    cve_id         TEXT NOT NULL,
    model_name     TEXT NOT NULL,      -- e.g., "XGBoost_v1"
    model_version  TEXT,               -- e.g., git hash / date
    scored_at      TIMESTAMP NOT NULL DEFAULT NOW(),

    -- Inputs / derived fields (optional but useful for auditing)
    days_since_published INTEGER,
    label_exploited      SMALLINT,      -- 1/0 ground truth if available

    -- Outputs
    risk_score     NUMERIC(8,5) NOT NULL,
    risk_tier      TEXT NOT NULL,       -- e.g., "Critical", "High", "Medium", "Low"
    decision_rule  TEXT,                -- e.g., "top_k", "threshold>=0.72"

    CONSTRAINT fk_scoring_cve
        FOREIGN KEY (cve_id) REFERENCES soc.dim_cve(cve_id)
        ON UPDATE CASCADE ON DELETE CASCADE,

    CONSTRAINT ck_label_binary
        CHECK (label_exploited IS NULL OR label_exploited IN (0, 1)),

    CONSTRAINT ck_risk_score_range
        CHECK (risk_score >= 0)
);

-- 3) Indexes (Performance)
CREATE INDEX IF NOT EXISTS idx_dim_product_vendor_product
    ON soc.dim_product (vendor_name, product_name);

CREATE INDEX IF NOT EXISTS idx_dim_cve_published
    ON soc.dim_cve (published_date);

CREATE INDEX IF NOT EXISTS idx_scoring_cve_scoredat
    ON soc.fact_risk_scoring (cve_id, scored_at DESC);

CREATE INDEX IF NOT EXISTS idx_scoring_risk_score
    ON soc.fact_risk_scoring (risk_score DESC);

CREATE INDEX IF NOT EXISTS idx_kev_date_added
    ON soc.fact_kev (kev_date_added);

-- 4) Views (SOC-friendly)
-- Latest score per CVE
CREATE OR REPLACE VIEW soc.v_latest_risk_scoring AS
SELECT
    s.cve_id,
    s.model_name,
    s.model_version,
    s.scored_at,
    s.days_since_published,
    s.label_exploited,
    s.risk_score,
    s.risk_tier,
    s.decision_rule
FROM soc.fact_risk_scoring s
JOIN (
    SELECT
        cve_id,
        MAX(scored_at) AS max_scored_at
    FROM soc.fact_risk_scoring
    GROUP BY cve_id
) last
    ON s.cve_id = last.cve_id
   AND s.scored_at = last.max_scored_at;

-- SOC Prioritised View: CVE + KEV + Product + Latest Risk
CREATE OR REPLACE VIEW soc.v_soc_prioritised AS
SELECT
    c.cve_id,
    c.published_date,
    c.base_score,
    c.exploitability_score,
    c.impact_score,
    c.attack_vector,
    c.attack_complexity,
    c.privileges_required,
    c.user_interaction,
    c.scope,
    lr.risk_score,
    lr.risk_tier,
    lr.scored_at,
    (k.cve_id IS NOT NULL) AS is_kev,
    k.kev_date_added,
    k.kev_due_date,
    p.vendor_name,
    p.product_name,
    p.version_text
FROM soc.dim_cve c
LEFT JOIN soc.v_latest_risk_scoring lr
       ON lr.cve_id = c.cve_id
LEFT JOIN soc.fact_kev k
       ON k.cve_id = c.cve_id
LEFT JOIN soc.fact_cve_product cp
       ON cp.cve_id = c.cve_id
LEFT JOIN soc.dim_product p
       ON p.product_id = cp.product_id;

-- 5) Example: Top50 queue query (keep as a reference)
-- This is NOT schema; it is an example query SOC can run.
-- You can copy it into notebooks or run directly.
-- SELECT *
-- FROM soc.v_soc_prioritised
-- WHERE risk_score IS NOT NULL
-- ORDER BY risk_score DESC
-- LIMIT 50;
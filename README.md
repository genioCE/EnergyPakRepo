# EnergyPack — O&G overlays (Daily Close • SCADA Reliability • Wellfile Search)

**What you get**
- **Facts:** `fct_production_daily`, `fct_downtime_events`
- **Dims:** `dim_well`, `dim_lift`, `dim_surface_facility`
- **Dashboards:** Production by field/lease; downtime Pareto; SCADA reliability
- **RAG:** `pack_energy_kb` with curated wellfile chunks (PDF/TIF/CSV → text)
- **Truth anchors:** `energy.truth_daily_close_totals`, `energy.truth_well_master`

**Data plane**
- Realtime: OPC UA/MQTT (or historian export) → TSDB + Iceberg (raw) → dbt models
- Batch: Accounting DB (CDC) and CSV/S3 drops for daily totals and masters

**Safety:** Read‑only from control systems; SSO via Keycloak; secrets via Vault; lineage via OpenLineage.

## Layout
- `dbt/` — staging/facts/dims; schema tests; SQL lint config
- `truth_anchors/sql/` — DDL + reconciliation queries
- `dashboards/grafana/` — downtime Pareto & reliability JSONs
- `superset/sql/` — SQL for production by field/lease and wellfile search view
- `rag/` — ingest plan + chunk/index stubs
- `observability/prometheus/slo_rules.yaml` — freshness, failures
- `.github/workflows/` — CI: dbt parse, SQL lint, link check
- `docs/RUNBOOK.md` — SLOs, on‑call, rollback criteria

## Quick start (models)
```bash
python -m pip install dbt-core==1.7.9 dbt-trino==1.7.3 sqlfluff==3.0.7 sqlfluff-templater-dbt==2.0.6
dbt parse --project-dir dbt --profiles-dir dbt
dbt build --project-dir dbt --profiles-dir dbt
sqlfluff lint dbt
```

## RAG
Use `rag/INGEST.md` to chunk wellfiles and push vectors into Qdrant/OpenSearch; LLM prompts live in `rag/prompts/`.

## SLOs
Prometheus rules in `observability/prometheus/slo_rules.yaml`; add alerts to PagerDuty/Slack.

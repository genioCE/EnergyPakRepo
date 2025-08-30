# EnergyPack Runbook (SLOs • On‑Call • Rollback)

## SLOs
- **Freshness (stream P95):** ≤ 30s (OPC UA/MQTT → TSDB/Iceberg)
- **Batch close:** ≤ 2h after source close
- **Pipeline success:** ≥ 99.5%
- **MTTR:** < 30m

## Monitors & Alerts
- Prometheus rules: `observability/prometheus/slo_rules.yaml`
- Alert targets: PagerDuty/Slack (configure in your Alertmanager/Grafana)

## On‑Call Playbook
1) **Freshness breach** (>30s for 10m):  
   - Check broker/TSDB health; inspect lag metrics.  
   - Throttle heavy consumers; scale TSDB/broker; verify Telegraf connectors.  
   - If unresolved in 30m → escalate platform owner.

2) **Pipeline failures**:  
   - Inspect Airflow/Argo logs; rerun failed dbt models.  
   - GE test failures → quarantine downstream, fix-forward with PR.

3) **Accuracy variance** (vs truth anchors):  
   - Run reconciliation query (see `truth_anchors/sql/create_truth_anchors.sql`).  
   - If delta > 1.0% for 2 consecutive days → enter rollback.

## Rollback Criteria
- Freshness P95 > 60s for > 30m **or** pipeline success < 99% for a day.  
- Accuracy delta vs `truth_daily_close_totals` > 1.0% for 2 days.  
- Data corruption suspected (schema drift not handled).

## Rollback Actions
- **Freeze publish** of dbt marts; keep raw ingest running.  
- Repoint dashboards to **last known good** (yesterday’s aggregates).  
- Rebuild affected facts from raw; re-run GE checks; re-enable publish.

## Recovery Validation
- Freshness back within 30s P95; pipeline success ≥ 99.5%; reconciliation deltas ≤ 0.5%.  
- Close incident with RCA: lag source (broker/connector), schema drift, or data quality root cause.

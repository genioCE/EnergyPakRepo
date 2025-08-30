# EXECUTIVE SUMMARY — EnergyPack (O&G)

**Outcomes:** daily production close by field/lease/well with reconciliation; SCADA reliability & downtime Pareto; semantic wellfile search. **Read‑only** from control systems.

**Facts & Dims**
- **Facts:** `fct_production_daily`, `fct_downtime_events`
- **Dims:** `dim_well`, `dim_lift`, `dim_surface_facility`

**Dashboards**
- Production by field/lease; downtime Pareto; SCADA reliability (freshness/lag/drop)

**Genio**
- **RAG:** collection `pack_energy_kb` built from wellfiles  
- **Truth anchors:** `energy.truth_daily_close_totals`, `energy.truth_well_master`

**SLOs**
- Stream P95 ≤ 30s; batch close ≤ 2h; pipeline success ≥ 99.5%; MTTR < 30m.

**Rollout**
- 0–90d: single field; wire SCADA mirror + daily close; build 3 KPIs.  
- 3–9m: add downtime classification, lift analytics, wellfile RAG; reconcile to accounting.  
- 12–18m: field‑wide; self‑service search; formalize SLOs & security.

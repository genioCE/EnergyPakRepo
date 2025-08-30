{{ config(materialized='table') }}
with r as (
  select
    well_id,
    date_trunc('day', ts) as day,
    avg(oil_rate) as oil_rate_avg,
    avg(gas_rate) as gas_rate_avg,
    avg(water_rate) as water_rate_avg,
    sum(oil_rate)/24.0 as oil_bbl_est,
    sum(gas_rate)/24.0 as gas_mcf_est,
    sum(water_rate)/24.0 as water_bbl_est
  from {{ ref('stg_production_readings') }}
  group by 1,2
),
j as (
  select r.*, w.field, w.lease, w.well_name
  from r
  left join {{ ref('dim_well') }} w using (well_id)
)
select * from j

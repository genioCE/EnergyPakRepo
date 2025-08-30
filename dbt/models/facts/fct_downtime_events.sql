{{ config(materialized='table') }}
with e as (select * from {{ ref('stg_downtime_events') }} ),
j as (
  select e.*,
         w.field, w.lease, w.well_name
  from e left join {{ ref('dim_well') }} w using (well_id)
),
dur as (
  select *, date_diff('second', start_ts, end_ts) as duration_s
  from j
)
select * from dur

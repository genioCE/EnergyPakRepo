{{ config(materialized='table') }}
with s as (select * from {{ ref('stg_well_master') }} )
select
  well_id,
  api,
  well_name,
  field,
  lease,
  status
from s

{{ config(materialized='table') }}
with s as (select distinct surface_facility_id, field, lease from {{ ref('stg_well_master') }} )
select surface_facility_id, field, lease from s

{{ config(materialized='table') }}
with s as (select distinct well_id, lift_type from {{ ref('stg_well_master') }} )
select well_id, lift_type from s

-- Source: iceberg.raw.well_master with columns:
-- well_id, api, well_name, field, lease, lift_type, surface_facility_id, status
select
  cast(event:well_id as varchar) as well_id,
  cast(event:api as varchar) as api,
  cast(event:well_name as varchar) as well_name,
  cast(event:field as varchar) as field,
  cast(event:lease as varchar) as lease,
  cast(event:lift_type as varchar) as lift_type,
  cast(event:surface_facility_id as varchar) as surface_facility_id,
  cast(event:status as varchar) as status
from iceberg.raw.well_master

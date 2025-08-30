-- Source: iceberg.raw.downtime_events with columns:
-- start_ts, end_ts, well_id, facility_id, reason_code, source
select
  cast(event:start_ts as timestamp) as start_ts,
  cast(event:end_ts as timestamp) as end_ts,
  cast(event:well_id as varchar) as well_id,
  cast(event:facility_id as varchar) as facility_id,
  cast(event:reason_code as varchar) as reason_code,
  cast(event:source as varchar) as source
from iceberg.raw.downtime_events

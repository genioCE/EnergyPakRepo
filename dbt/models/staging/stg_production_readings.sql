-- Source: iceberg.raw.production_readings with columns:
-- ts, well_id, choke, tubing_pressure, casing_pressure, oil_rate, gas_rate, water_rate
select
  cast(event:ts as timestamp) as ts,
  cast(event:well_id as varchar) as well_id,
  cast(event:choke as double) as choke,
  cast(event:tubing_pressure as double) as tubing_pressure,
  cast(event:casing_pressure as double) as casing_pressure,
  cast(event:oil_rate as double) as oil_rate,
  cast(event:gas_rate as double) as gas_rate,
  cast(event:water_rate as double) as water_rate
from iceberg.raw.production_readings

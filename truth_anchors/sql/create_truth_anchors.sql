create schema if not exists energy;

create table if not exists energy.truth_daily_close_totals (
  day date,
  field varchar,
  lease varchar,
  oil_bbl numeric(18,3),
  gas_mcf numeric(18,3),
  water_bbl numeric(18,3),
  source varchar,
  loaded_at timestamp default current_timestamp,
  primary key (day, field, lease)
);

create table if not exists energy.truth_well_master (
  well_id varchar primary key,
  api varchar,
  well_name varchar,
  field varchar,
  lease varchar,
  status varchar,
  loaded_at timestamp default current_timestamp
);

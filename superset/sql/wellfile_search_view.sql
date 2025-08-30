CREATE TABLE IF NOT EXISTS iceberg.raw.wellfile_chunks (
  well_id varchar,
  source_uri varchar,
  chunk_text varchar,
  ts timestamp
);

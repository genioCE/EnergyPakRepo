# RAG ingestion — pack_energy_kb

1) **Extract text** from PDFs/TIF/CSV into: well_id, source_uri, text.
2) **Chunk** into ~500–1000 token blocks (overlap 50–100).
3) **Store** chunks in Iceberg `raw.wellfile_chunks` and **embed** into Qdrant/OpenSearch:
   - collection: `pack_energy_kb` (payload: well_id, source_uri, chunk_text)
4) **Index metadata**: field, lease, API, date span if available.

Truth anchors:
- `energy.truth_daily_close_totals` (daily totals are authoritative)
- `energy.truth_well_master` (well names/IDs are authoritative)

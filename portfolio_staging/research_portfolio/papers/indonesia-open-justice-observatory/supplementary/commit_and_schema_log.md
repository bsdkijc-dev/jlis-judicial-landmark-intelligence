# Supplementary Evidence Log: `indonesia-open-justice-observatory`

## Recent Commit History (Verified)
- `5b00835 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`
- `72fc750 docs: improve repository branding and README presentation`
- `62cb704 IOJO v1.0: 2024-2025 empirical baseline and pipeline`

## Sample CSV Schemas & Row Counts (Verified)
- `data/processed/ds02_laptah_2024_2025.csv`: 329 rows, 11 columns (`statistic_id, court_id, reporting_period, case_category, incoming_cases, resolved_cases, pending_cases, source_document, source_page, retrieval_date, validation_status`)
- `data/processed/ds02_laptah_2025_extracted.csv`: 120 rows, 11 columns (`statistic_id, court_id, reporting_period, case_category, incoming_cases, resolved_cases, pending_cases, source_document, source_page, retrieval_date, validation_status`)
- `data/processed/ds06_laptah_2024_2025_indicators.csv`: 132 rows, 10 columns (`indicator_id, court_id, reporting_period, indicator_name, indicator_value, unit, denominator, source, calculation_method, validation_status`)
- `data/processed/jurisdiction_summary.csv`: 4 rows, 6 columns (`jurisdiction, court_count, total_incoming, total_resolved, total_pending, clearance_rate_pct`)
- `data/synthetic/ds01_institutions.csv`: 5 rows, 10 columns (`institution_id, court_name, court_type, jurisdiction, province, district, official_source, source_url, last_verified, validation_status`)

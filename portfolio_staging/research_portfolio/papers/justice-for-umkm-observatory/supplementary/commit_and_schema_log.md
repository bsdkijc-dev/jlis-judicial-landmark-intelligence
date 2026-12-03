# Supplementary Evidence Log: `justice-for-umkm-observatory`

## Recent Commit History (Verified)
- `3710aed CITATION.cff: Cecep Mustafa with ORCID, add DOIs`
- `050e20a docs: improve repository branding and README presentation`
- `4bc561b Prepare Kaggle dataset v2 update with validated DS05 and DS09`
- `d2de106 Add DS01 judicial pipeline and 11-entry verified DS09 legal register`
- `43c3df9 Ingest and validate 278 empirical DS05 records from Kementerian UMKM 2025`

## Sample CSV Schemas & Row Counts (Verified)
- `data/public/ds05_umkm_economic_indicators.csv`: 278 rows, 14 columns (`economic_indicator_id, indicator_name, business_size, business_sector, province, district, reporting_period, indicator_value, unit, population, denominator, source`)
- `data/public/ds09_legal_information_register.csv`: 11 rows, 10 columns (`legal_source_id, regulation_number, regulation_year, title, legal_topic, effective_date, current_status, official_source, source_url, verification_status`)
- `data/synthetic/ds01_umkm_legal_disputes.csv`: 120 rows, 24 columns (`record_id, case_number, court_name, court_level, decision_date, publication_date, dispute_category, dispute_subcategory, claimant_type, defendant_type, business_size, business_sector`)
- `data/synthetic/ds02_umkm_access_barriers.csv`: 30 rows, 10 columns (`barrier_id, barrier_category, business_size, business_sector, geographic_area, barrier_description, evidence_type, source, reporting_period, validation_status`)
- `data/synthetic/ds03_dispute_resolution_costs.csv`: 40 rows, 12 columns (`observation_id, business_size, dispute_category, resolution_channel, direct_cost, indirect_cost, currency, observation_period, methodology, sample_size, source, validation_status`)

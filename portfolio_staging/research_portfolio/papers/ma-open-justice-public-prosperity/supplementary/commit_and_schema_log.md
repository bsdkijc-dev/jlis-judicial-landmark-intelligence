# Supplementary Evidence Log: `ma-open-justice-public-prosperity`

## Recent Commit History (Verified)
- `afc5005 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`
- `33f7f29 docs: improve repository branding and README presentation`
- `ea7f9f5 feat: add policy intelligence register, public value baseline, and static dashboard/website prototypes`
- `e6f2369 feat: reconcile all 76 court crosswalk rows and stage Kaggle P1 release package`
- `1f53955 feat: add P06 registration, P05 review, BPS/court crosswalks, and P1 analytical modules 01-08`

## Sample CSV Schemas & Row Counts (Verified)
- `data/synthetic/synthetic_integrated_records.csv`: 12 rows, 14 columns (`record_id, domain_id, source_project, publication_class, data_origin, observation_period, geographic_level, province_code, indicator_code, indicator_value, missing_value_status, unit`)
- `kaggle-release/bps_province_district_crosswalk.csv`: 34 rows, 6 columns (`bps_province_code, canonical_province_name, in_master_court_registry, in_p02_ds05, in_p03_pilot, source_reference`)
- `kaggle-release/common_data_dictionary.csv`: 16 rows, 19 columns (`variable_id, variable_name, domain_id, definition, unit, data_type, allowed_values, numerator, denominator, observation_period, geographic_level, source_reference`)
- `kaggle-release/court_institution_crosswalk.csv`: 76 rows, 9 columns (`canonical_institution_id, mcr_court_id, official_name_verified, bps_province_code, source_project, local_institution_id, local_court_name, data_origin, match_status`)
- `kaggle-release/project-registry.csv`: 6 rows, 12 columns (`project_id, project_name, short_code, research_focus, status, repo_url, local_path, kaggle_dataset, license, domains_covered, publication_classes_present, ownership_note`)

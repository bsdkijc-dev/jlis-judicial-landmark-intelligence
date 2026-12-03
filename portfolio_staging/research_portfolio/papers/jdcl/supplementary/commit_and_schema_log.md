# Supplementary Evidence Log: `jdcl`

## Recent Commit History (Verified)
- `efd9f16 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`
- `c837b8f docs: improve repository branding and README presentation`
- `cbc27ee Add Week 4 pre-flight audit, Private Kaggle staging, and launch packet`
- `a19aece Add Week 3 baselines and synthetic pilots for Challenges 02-03`
- `d13ff36 Add Week 2 Challenge 01 1000-query synthetic benchmark and baseline`

## Sample CSV Schemas & Row Counts (Verified)
- `challenges/01-legal-ai/kaggle/data/benchmark_queries.csv`: 1000 rows, 4 columns (`query_id, question, query_category, seed_tag`)
- `challenges/01-legal-ai/kaggle/data/corpus_perma.csv`: 12 rows, 8 columns (`doc_id, doc_type, year, number, title, subject_cluster, verification_status, dataset_tag`)
- `challenges/01-legal-ai/kaggle/data/ground_truth.csv`: 1000 rows, 3 columns (`query_id, expected_doc_id, is_trap`)
- `challenges/02-umkm-justice/kaggle/data/umkm_justice_pilot.csv`: 60 rows, 8 columns (`district_id, province_code, province_name, umkm_count, survival_rate_pct, avg_dispute_days, procedural_clarity_score, dataset_tag`)
- `challenges/03-open-metadata/kaggle/data/satker_registry_sample.csv`: 80 rows, 7 columns (`satker_id, court_name, branch, province_code, dipa_code, verification_status, dataset_tag`)

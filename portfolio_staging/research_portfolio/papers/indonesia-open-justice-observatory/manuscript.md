# Indonesia Open Justice Observatory (IOJO): A Zero-Imputation Empirical Pipeline for Judicial Transparency Indicators

**Paper ID:** `iojo-014` | **Category:** Methods Paper | **Status:** Manuscript in Preparation

## 1. Title
Indonesia Open Justice Observatory (IOJO): A Zero-Imputation Empirical Pipeline for Judicial Transparency Indicators

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This methods paper examines Judicial transparency indices often mask missing institutional disclosures through silent imputation or zero-filling. Grounded directly in the `indonesia-open-justice-observatory` repository (99 files; primary language: Python), we address the research question: How can a zero-imputation data pipeline transform public Indonesian judicial records into auditable transparency indicators? The implemented artifact comprises 20 Python modules, 0 JavaScript/Apps Script files, 18 structured CSV datasets, and 10 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 5 passed, 1 warning in 0.45s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (License flagged as NOASSERTION on GitHub; Landmark Decisions coverage is at pilot stage.) without extrapolating unverified empirical claims.

## 4. Keywords
data-quality, duckdb, indonesia, judicial-transparency, open-justice, python

## 5. Introduction
Judicial transparency indices often mask missing institutional disclosures through silent imputation or zero-filling. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Need for an open empirical pipeline enforcing strict zero-imputation validation on Indonesian court records.

This methods paper documents and evaluates the `indonesia-open-justice-observatory` repository (https://github.com/bsdkijc-dev/indonesia-open-justice-observatory), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `indonesia-open-justice-observatory` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can a zero-imputation data pipeline transform public Indonesian judicial records into auditable transparency indicators?
- **Secondary Objectives:** Implement Stage 0-9 empirical pipeline, Landmark Decisions pilot, and automated validation tests.

## 8. Materials and Methods
- **Repository Scope:** 99 tracked files across directories: `.github/`, `analysis/`, `assets/`, `crawler/`, `dashboard/`, `data/`, `governance/`, `processing/`, `release_staging/`, `reports/`.
- **Primary Language & Tooling:** Python; dependencies declared in: requirements.txt.
- **Methodological Approach:** Zero-imputation data engineering, Parquet/CSV serialization, and automated pytest validation.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `indonesia-open-justice-observatory` repository organizes its components into modular directories (`.github/`, `analysis/`, `assets/`, `crawler/`, `dashboard/`, `data/`, `governance/`, `processing/`, `release_staging/`, `reports/`). Key source modules include: `analysis/pipeline/generate_notebooks.py`, `analysis/pipeline/phase4_laptah_comparison.py`, `analysis/pipeline/prepare_kaggle_github_release.py`, `analysis/pipeline/run_pipeline.py`, `crawler/__init__.py`, `crawler/annual_report_parser.py`, `crawler/document_metadata_extractor.py`, `crawler/laptah_pdf_extractor.py`.

## 10. Implementation
- **Implemented Codebase:** 20 Python files, 0 JavaScript/Google Apps Script files, and 10 Jupyter notebooks.
- **Structured Data Assets:** 18 CSV files. Sample verified schemas:
- `data/processed/ds02_laptah_2024_2025.csv` (329 rows, 11 columns): `statistic_id, court_id, reporting_period, case_category, incoming_cases, resolved_cases, pending_cases, source_document`
- `data/processed/ds02_laptah_2025_extracted.csv` (120 rows, 11 columns): `statistic_id, court_id, reporting_period, case_category, incoming_cases, resolved_cases, pending_cases, source_document`
- `data/processed/ds06_laptah_2024_2025_indicators.csv` (132 rows, 10 columns): `indicator_id, court_id, reporting_period, indicator_name, indicator_value, unit, denominator, source`
- `data/processed/jurisdiction_summary.csv` (4 rows, 6 columns): `jurisdiction, court_count, total_incoming, total_resolved, total_pending, clearance_rate_pct`
- `data/synthetic/ds01_institutions.csv` (5 rows, 10 columns): `institution_id, court_name, court_type, jurisdiction, province, district, official_source, source_url`
- **Version Control Evidence:** Recent commits include `5b00835 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 99 files audited as of 2026-12-03.
- **Automated Test Execution:** `5 passed, 1 warning in 0.45s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/ds/13596524.

## 13. Discussion
20 Python modules, 18 CSVs, 10 notebooks, 3 Parquet files, 5/5 passing pytest tests, and Kaggle DOI (10.34740/kaggle/ds/13596524). By coupling code, schemas, and documentation in a public Git repository, `indonesia-open-justice-observatory` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `indonesia-open-justice-observatory` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
License flagged as NOASSERTION on GitHub; Landmark Decisions coverage is at pilot stage.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `indonesia-open-justice-observatory` repository provides a concrete, verifiable contribution toward implement stage 0-9 empirical pipeline, landmark decisions pilot, and automated validation tests. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to MethodsX (Elsevier) / Data & Policy (Cambridge).

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/indonesia-open-justice-observatory) and, where linked, via Kaggle (10.34740/kaggle/ds/13596524).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/indonesia-open-justice-observatory under license `NOASSERTION`.

## 20. Funding Statement
No external commercial funding is claimed; research conducted independently by the author.

## 21. Conflict of Interest Statement
The author declares no competing financial interests.

## 22. Author Contributions
Cecep Mustafa conceived the research, developed the repository software/datasets, and authored the documentation.

## 23. References
- [smith2016_1] Smith, Arfon M.; Katz, Daniel S.; Niemeyer, Kyle E. (2016). Software citation principles. *PeerJ Computer Science*. https://doi.org/10.7717/peerj-cs.86
- [schulz2018_2] Schulz, Stefan (2018). Faculty Opinions recommendation of The FAIR Guiding Principles for scientific data management and stewardship.. *Faculty Opinions – Post-Publication Peer Review of the Biomedical Literature*. https://doi.org/10.3410/f.726216348.793543848
- [ferraz2025_3] Ferraz, Leslie S (2025). Improving Access … Delivering Justice? Insights from Empirical Legal Research on (Rural) Access to Justice. *Global Reflections on Positionality in Rural Access to Justice Research*. https://doi.org/10.5040/9781509972852.ch-004
- [marsden2018_4] Marsden, Sarah; Buhler, Sarah (2018). LAWYER COMPETENCIES FOR ACCESS TO JUSTICE: TWO EMPIRICAL STUDIES. *Windsor Yearbook of Access to Justice*. https://doi.org/10.22329/wyaj.v34i2.5043
- [akbari2013_5] Akbari, Anugerah Rizki (2013). RUNTUHNYA INSTITUSI MAHKAMAH AGUNG (THE INDONESIAN SUPREME COURT: A STUDY OF INSTITUTIONAL COLLAPSE). *Indonesia Law Review*. https://doi.org/10.15742/ilrev.v3n3.70

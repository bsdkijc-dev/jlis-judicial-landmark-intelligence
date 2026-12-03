# Access to Justice and Micro-Small Enterprise Resilience Under PP 7/2021: Empirical Pipeline of the Justice for UMKM Observatory

**Paper ID:** `jfuo-018` | **Category:** Empirical Research Paper | **Status:** Manuscript in Preparation

## 1. Title
Access to Justice and Micro-Small Enterprise Resilience Under PP 7/2021: Empirical Pipeline of the Justice for UMKM Observatory

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This empirical research paper examines Micro, small, and medium enterprises (UMKM) face structural legal and dispute-resolution barriers affecting enterprise survival. Grounded directly in the `justice-for-umkm-observatory` repository (100 files; primary language: Python), we address the research question: How do legal and institutional access-to-justice mechanisms relate to UMKM resilience and growth under Indonesian Government Regulation PP 7/2021? The implemented artifact comprises 16 Python modules, 0 JavaScript/Apps Script files, 15 structured CSV datasets, and 12 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 9 passed in 1.84s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Relies on macro/regional proxy indicators rather than firm-level longitudinal court docket linkage.) without extrapolating unverified empirical claims.

## 4. Keywords
access-to-justice, economic-justice, empirical-legal-studies, indonesian-law, jupyter-notebook, msme

## 5. Introduction
Micro, small, and medium enterprises (UMKM) face structural legal and dispute-resolution barriers affecting enterprise survival. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Lack of open empirical pipelines linking PP 7/2021 regulatory protections to UMKM access-to-justice indicators.

This empirical research paper documents and evaluates the `justice-for-umkm-observatory` repository (https://github.com/bsdkijc-dev/justice-for-umkm-observatory), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `justice-for-umkm-observatory` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How do legal and institutional access-to-justice mechanisms relate to UMKM resilience and growth under Indonesian Government Regulation PP 7/2021?
- **Secondary Objectives:** Integrate DS01/DS05/DS09 empirical modules across 16 Python files, 15 CSVs, 12 Parquet files, and 12 notebooks.

## 8. Materials and Methods
- **Repository Scope:** 100 tracked files across directories: `.github/`, `analysis/`, `assets/`, `crawler/`, `dashboard/`, `data/`, `governance/`, `kaggle/`, `processing/`, `reports/`.
- **Primary Language & Tooling:** Python; dependencies declared in: none explicitly declared.
- **Methodological Approach:** Legal-economic data engineering, Parquet/CSV analytics, and automated unit testing.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `justice-for-umkm-observatory` repository organizes its components into modular directories (`.github/`, `analysis/`, `assets/`, `crawler/`, `dashboard/`, `data/`, `governance/`, `kaggle/`, `processing/`, `reports/`). Key source modules include: `analysis/build_notebooks.py`, `crawler/polite_collector.py`, `crawler/provenance.py`, `crawler/source_discovery.py`, `processing/deduplication.py`, `processing/document_extraction.py`, `processing/generate_synthetic_data.py`, `processing/ingest_ds01_judicial.py`.

## 10. Implementation
- **Implemented Codebase:** 16 Python files, 0 JavaScript/Google Apps Script files, and 12 Jupyter notebooks.
- **Structured Data Assets:** 15 CSV files. Sample verified schemas:
- `data/public/ds05_umkm_economic_indicators.csv` (278 rows, 14 columns): `economic_indicator_id, indicator_name, business_size, business_sector, province, district, reporting_period, indicator_value`
- `data/public/ds09_legal_information_register.csv` (11 rows, 10 columns): `legal_source_id, regulation_number, regulation_year, title, legal_topic, effective_date, current_status, official_source`
- `data/synthetic/ds01_umkm_legal_disputes.csv` (120 rows, 24 columns): `record_id, case_number, court_name, court_level, decision_date, publication_date, dispute_category, dispute_subcategory`
- `data/synthetic/ds02_umkm_access_barriers.csv` (30 rows, 10 columns): `barrier_id, barrier_category, business_size, business_sector, geographic_area, barrier_description, evidence_type, source`
- `data/synthetic/ds03_dispute_resolution_costs.csv` (40 rows, 12 columns): `observation_id, business_size, dispute_category, resolution_channel, direct_cost, indirect_cost, currency, observation_period`
- **Version Control Evidence:** Recent commits include `3710aed CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 100 files audited as of 2026-12-03.
- **Automated Test Execution:** `9 passed in 1.84s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/ds/13596972.

## 13. Discussion
MIT-licensed observatory with 9/9 passing pytest tests and Kaggle DOI (10.34740/kaggle/ds/13596972). By coupling code, schemas, and documentation in a public Git repository, `justice-for-umkm-observatory` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `justice-for-umkm-observatory` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Relies on macro/regional proxy indicators rather than firm-level longitudinal court docket linkage.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `justice-for-umkm-observatory` repository provides a concrete, verifiable contribution toward integrate ds01/ds05/ds09 empirical modules across 16 python files, 15 csvs, 12 parquet files, and 12 notebooks. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Small Business Economics / Indonesian Journal of Law and Economics Review.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/justice-for-umkm-observatory) and, where linked, via Kaggle (10.34740/kaggle/ds/13596972).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/justice-for-umkm-observatory under license `MIT`.

## 20. Funding Statement
No external commercial funding is claimed; research conducted independently by the author.

## 21. Conflict of Interest Statement
The author declares no competing financial interests.

## 22. Author Contributions
Cecep Mustafa conceived the research, developed the repository software/datasets, and authored the documentation.

## 23. References
- [schulz2018_1] Schulz, Stefan (2018). Faculty Opinions recommendation of The FAIR Guiding Principles for scientific data management and stewardship.. *Faculty Opinions – Post-Publication Peer Review of the Biomedical Literature*. https://doi.org/10.3410/f.726216348.793543848
- [ferraz2025_2] Ferraz, Leslie S (2025). Improving Access … Delivering Justice? Insights from Empirical Legal Research on (Rural) Access to Justice. *Global Reflections on Positionality in Rural Access to Justice Research*. https://doi.org/10.5040/9781509972852.ch-004
- [marsden2018_3] Marsden, Sarah; Buhler, Sarah (2018). LAWYER COMPETENCIES FOR ACCESS TO JUSTICE: TWO EMPIRICAL STUDIES. *Windsor Yearbook of Access to Justice*. https://doi.org/10.22329/wyaj.v34i2.5043
- [akbari2013_4] Akbari, Anugerah Rizki (2013). RUNTUHNYA INSTITUSI MAHKAMAH AGUNG (THE INDONESIAN SUPREME COURT: A STUDY OF INSTITUTIONAL COLLAPSE). *Indonesia Law Review*. https://doi.org/10.15742/ilrev.v3n3.70

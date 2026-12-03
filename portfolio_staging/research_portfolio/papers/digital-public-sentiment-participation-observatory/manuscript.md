# Linking Public Sentiment, Stakeholder Participation, and Ex-Post Regulatory Impact Assessment in Indonesian Judicial Policy: DSPPO v1.1

**Paper ID:** `dsppo-023` | **Category:** Empirical Research Paper | **Status:** Manuscript in Preparation

## 1. Title
Linking Public Sentiment, Stakeholder Participation, and Ex-Post Regulatory Impact Assessment in Indonesian Judicial Policy: DSPPO v1.1

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This empirical research paper examines Judicial policy evaluations rarely integrate structured public sentiment and stakeholder participation signals. Grounded directly in the `digital-public-sentiment-participation-observatory` repository (115 files; primary language: Python), we address the research question: How can public sentiment and stakeholder participation metrics be systematically integrated into ex-post judicial Regulatory Impact Assessment? The implemented artifact comprises 14 Python modules, 0 JavaScript/Apps Script files, 47 structured CSV datasets, and 6 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 3 passed in 0.02s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Phase-0/v1.1 pilot scope; external social/public data representativeness constraints apply.) without extrapolating unverified empirical claims.

## 4. Keywords
duckdb, indonesia, judicial-policy, open-governance, public-participation, python

## 5. Introduction
Judicial policy evaluations rarely integrate structured public sentiment and stakeholder participation signals. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Absence of an empirical observatory linking public participation datasets to ex-post judicial RIA.

This empirical research paper documents and evaluates the `digital-public-sentiment-participation-observatory` repository (https://github.com/bsdkijc-dev/digital-public-sentiment-participation-observatory), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `digital-public-sentiment-participation-observatory` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can public sentiment and stakeholder participation metrics be systematically integrated into ex-post judicial Regulatory Impact Assessment?
- **Secondary Objectives:** Deliver Pilots 1-5 across 47 CSVs, 14 Python modules, 6 notebooks, and 3/3 passing pytest tests.

## 8. Materials and Methods
- **Repository Scope:** 115 tracked files across directories: `.github/`, `assets/`, `audit-logs/`, `consultation-framework/`, `data-dictionaries/`, `ex-post-ria/`, `governance/`, `kaggle/`, `methodology/`, `notebooks/`.
- **Primary Language & Tooling:** Python; dependencies declared in: none explicitly declared.
- **Methodological Approach:** Empirical text/sentiment aggregation, pilot evaluation, and reproducible CSV/notebook workflows.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `digital-public-sentiment-participation-observatory` repository organizes its components into modular directories (`.github/`, `assets/`, `audit-logs/`, `consultation-framework/`, `data-dictionaries/`, `ex-post-ria/`, `governance/`, `kaggle/`, `methodology/`, `notebooks/`). Key source modules include: `scripts/build_duckdb_warehouse.py`, `scripts/generate_synthetic_datasets.py`, `scripts/pii_scrubber.py`, `scripts/run_full_preflight.py`, `scripts/run_live_pilot1.py`, `scripts/run_live_pilot2.py`, `scripts/run_live_pilot3.py`, `scripts/run_live_pilot4.py`.

## 10. Implementation
- **Implemented Codebase:** 14 Python files, 0 JavaScript/Google Apps Script files, and 6 Jupyter notebooks.
- **Structured Data Assets:** 47 CSV files. Sample verified schemas:
- `data-dictionaries/data_dictionary.csv` (14 rows, 5 columns): `dataset, column_name, required, pii_allowed, description`
- `kaggle/01-judicial-public-issues/data_dictionary.csv` (14 rows, 5 columns): `dataset, column_name, required, pii_allowed, description`
- `kaggle/01-judicial-public-issues/public_issue_registry.csv` (3 rows, 17 columns): `record_id, research_project_id, perma_number, perma_year, issue_category, source_type, source_reference, collection_date`
- `kaggle/01-judicial-public-issues/source_registry.csv` (3 rows, 18 columns): `record_id, research_project_id, perma_number, perma_year, issue_category, source_type, source_reference, collection_date`
- `kaggle/02-perma-discourse-topics/data_dictionary.csv` (14 rows, 5 columns): `dataset, column_name, required, pii_allowed, description`
- **Version Control Evidence:** Recent commits include `789433f CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 115 files audited as of 2026-12-03.
- **Automated Test Execution:** `3 passed in 0.02s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/ds/13629285, 10.34740/kaggle/ds/13629290, 10.34740/kaggle/ds/13629292, 10.34740/kaggle/ds/13629293, 10.34740/kaggle/ds/13629297, 10.34740/kaggle/ds/13629300, 10.34740/kaggle/ds/13629305.

## 13. Discussion
MIT-licensed DSPPO v1.1 with 7 linked Kaggle DOIs and 2026 Annual Report synthesis. By coupling code, schemas, and documentation in a public Git repository, `digital-public-sentiment-participation-observatory` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `digital-public-sentiment-participation-observatory` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Phase-0/v1.1 pilot scope; external social/public data representativeness constraints apply.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `digital-public-sentiment-participation-observatory` repository provides a concrete, verifiable contribution toward deliver pilots 1-5 across 47 csvs, 14 python modules, 6 notebooks, and 3/3 passing pytest tests. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Government Information Quarterly / Policy & Internet.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/digital-public-sentiment-participation-observatory) and, where linked, via Kaggle (10.34740/kaggle/ds/13629285, 10.34740/kaggle/ds/13629290, 10.34740/kaggle/ds/13629292, 10.34740/kaggle/ds/13629293, 10.34740/kaggle/ds/13629297, 10.34740/kaggle/ds/13629300, 10.34740/kaggle/ds/13629305).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/digital-public-sentiment-participation-observatory under license `MIT`.

## 20. Funding Statement
No external commercial funding is claimed; research conducted independently by the author.

## 21. Conflict of Interest Statement
The author declares no competing financial interests.

## 22. Author Contributions
Cecep Mustafa conceived the research, developed the repository software/datasets, and authored the documentation.

## 23. References
- [schulz2018_1] Schulz, Stefan (2018). Faculty Opinions recommendation of The FAIR Guiding Principles for scientific data management and stewardship.. *Faculty Opinions – Post-Publication Peer Review of the Biomedical Literature*. https://doi.org/10.3410/f.726216348.793543848
- [młynarskasobaczewska2024_2] Młynarska-Sobaczewska, Anna; Zaleśny, Jacek (2024). Regulatory impact assessment ex post as an accountability instrument. *Public Accountability and Constitutional Law*. https://doi.org/10.4324/9781003493419-3
- [mardones2020_3] Mardones, Cristian; Cornejo, Natalia (2020). Ex - post evaluation of a program to reduce critical episodes due to air pollution in southern Chile. *Environmental Impact Assessment Review*. https://doi.org/10.1016/j.eiar.2019.106334

# Indonesia Labour Justice Observatory (ILJO): Reproducible Analytical Pipeline and Synthetic Pilot Benchmark for Industrial Relations Court Research

**Paper ID:** `iljo-017` | **Category:** Methods Paper | **Status:** Manuscript in Preparation

## 1. Title
Indonesia Labour Justice Observatory (ILJO): Reproducible Analytical Pipeline and Synthetic Pilot Benchmark for Industrial Relations Court Research

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This methods paper examines Empirical research on Indonesian Industrial Relations Court (PHI) decisions faces automated scraping blocks (HTTP 403 WAF). Grounded directly in the `indonesia-labour-justice-observatory` repository (58 files; primary language: Python), we address the research question: How can an analytical pipeline for Industrial Relations Court (PHI) access-to-justice metrics be developed and validated under source access constraints? The implemented artifact comprises 17 Python modules, 0 JavaScript/Apps Script files, 3 structured CSV datasets, and 6 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 5 passed in 1.01s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Currently operates on synthetic pilot data only due to HTTP 403 WAF on putusan3.mahkamahagung.go.id; no real PHI empirical findings yet.) without extrapolating unverified empirical claims.

## 4. Keywords
access-to-justice, data-validation, empirical-legal-studies, indonesia, industrial-relations, jupyter-notebook

## 5. Introduction
Empirical research on Indonesian Industrial Relations Court (PHI) decisions faces automated scraping blocks (HTTP 403 WAF). Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Need for a reproducible analytical pipeline validated on synthetic pilot data while respecting source access governance.

This methods paper documents and evaluates the `indonesia-labour-justice-observatory` repository (https://github.com/bsdkijc-dev/indonesia-labour-justice-observatory), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `indonesia-labour-justice-observatory` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can an analytical pipeline for Industrial Relations Court (PHI) access-to-justice metrics be developed and validated under source access constraints?
- **Secondary Objectives:** Build 17 Python modules and 6 notebooks tested on synthetic pilot data with explicit provenance separation.

## 8. Materials and Methods
- **Repository Scope:** 58 tracked files across directories: `.github/`, `analysis/`, `assets/`, `crawler/`, `data/`, `governance/`, `processing/`, `publication/`, `reports/`, `research/`.
- **Primary Language & Tooling:** Python; dependencies declared in: requirements.txt.
- **Methodological Approach:** Synthetic pilot benchmarking, pipeline engineering, and ethical source-governance compliance.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `indonesia-labour-justice-observatory` repository organizes its components into modular directories (`.github/`, `analysis/`, `assets/`, `crawler/`, `data/`, `governance/`, `processing/`, `publication/`, `reports/`, `research/`). Key source modules include: `crawler/__init__.py`, `crawler/minimal_live_test.py`, `crawler/polite_collector.py`, `crawler/provenance.py`, `crawler/robots_check.py`, `crawler/source_discovery.py`, `processing/__init__.py`, `processing/build_notebooks.py`.

## 10. Implementation
- **Implemented Codebase:** 17 Python files, 0 JavaScript/Google Apps Script files, and 6 Jupyter notebooks.
- **Structured Data Assets:** 3 CSV files. Sample verified schemas:
- `data/public/phi_synthetic_release_candidate.csv` (150 rows, 28 columns): `record_id, case_number, court_name, court_level, case_category, dispute_type, registration_date, decision_date`
- `data/synthetic/phi_synthetic_pilot.csv` (154 rows, 25 columns): `record_id, case_number, court_name, court_level, case_category, dispute_type, registration_date, decision_date`
- `schemas/data_dictionary.csv` (25 rows, 6 columns): `field_name, data_type, nullable, controlled_values, description, privacy_sensitivity`
- **Version Control Evidence:** Recent commits include `9606f5e CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 58 files audited as of 2026-12-03.
- **Automated Test Execution:** `5 passed in 1.01s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/ds/13594780.

## 13. Discussion
17 Python files, 6 notebooks, 5/5 passing pytest tests, and Kaggle DOI (10.34740/kaggle/ds/13594780). By coupling code, schemas, and documentation in a public Git repository, `indonesia-labour-justice-observatory` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `indonesia-labour-justice-observatory` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Currently operates on synthetic pilot data only due to HTTP 403 WAF on putusan3.mahkamahagung.go.id; no real PHI empirical findings yet.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `indonesia-labour-justice-observatory` repository provides a concrete, verifiable contribution toward build 17 python modules and 6 notebooks tested on synthetic pilot data with explicit provenance separation. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to MethodsX (Elsevier) / Asian Journal of Law and Society.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/indonesia-labour-justice-observatory) and, where linked, via Kaggle (10.34740/kaggle/ds/13594780).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/indonesia-labour-justice-observatory under license `NOASSERTION`.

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

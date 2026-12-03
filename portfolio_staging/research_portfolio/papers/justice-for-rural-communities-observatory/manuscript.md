# Modeling Geographic, Economic, and Institutional Barriers to Justice in Rural Indonesia: The JRC Observatory Framework

**Paper ID:** `jrco-019` | **Category:** Methods Paper | **Status:** Manuscript in Preparation

## 1. Title
Modeling Geographic, Economic, and Institutional Barriers to Justice in Rural Indonesia: The JRC Observatory Framework

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This methods paper examines Rural households, farmers, and fishers face compounded geographic, financial, and digital barriers to formal courts. Grounded directly in the `justice-for-rural-communities-observatory` repository (96 files; primary language: Python), we address the research question: How can geographic, economic, digital, and institutional justice barriers for rural communities be systematically modeled and tested? The implemented artifact comprises 9 Python modules, 0 JavaScript/Apps Script files, 1 structured CSV datasets, and 4 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 6 passed in 0.15s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Version 0.1.0 early-stage observatory; license recorded as NOASSERTION.) without extrapolating unverified empirical claims.

## 4. Keywords
access-to-justice, agrarian-law, indonesia, json-schema, python, research

## 5. Introduction
Rural households, farmers, and fishers face compounded geographic, financial, and digital barriers to formal courts. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Lack of structured multi-dimensional barrier indices tailored to rural Indonesian communities.

This methods paper documents and evaluates the `justice-for-rural-communities-observatory` repository (https://github.com/bsdkijc-dev/justice-for-rural-communities-observatory), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `justice-for-rural-communities-observatory` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can geographic, economic, digital, and institutional justice barriers for rural communities be systematically modeled and tested?
- **Secondary Objectives:** Develop modular Python scoring scripts, 4 notebooks, and automated unit tests (6/6 pytest passing).

## 8. Materials and Methods
- **Repository Scope:** 96 tracked files across directories: `.github/`, `assets/`, `dashboard/`, `data/`, `governance/`, `notebooks/`, `public_knowledge/`, `reports/`, `research/`, `schemas/`.
- **Primary Language & Tooling:** Python; dependencies declared in: none explicitly declared.
- **Methodological Approach:** Multi-dimensional barrier indexing, JSON schema validation, and reproducible notebook workflows.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `justice-for-rural-communities-observatory` repository organizes its components into modular directories (`.github/`, `assets/`, `dashboard/`, `data/`, `governance/`, `notebooks/`, `public_knowledge/`, `reports/`, `research/`, `schemas/`). Key source modules include: `src/acquisition/__init__.py`, `src/acquisition/bps_connector.py`, `src/acquisition/common.py`, `src/acquisition/kemendesa_connector.py`, `src/transformation/ingest_courts_obh.py`, `src/validation/generate_synthetic_samples.py`, `src/validation/validate_all.py`, `tests/test_acquisition.py`.

## 10. Implementation
- **Implemented Codebase:** 9 Python files, 0 JavaScript/Google Apps Script files, and 4 Jupyter notebooks.
- **Structured Data Assets:** 1 CSV files. Sample verified schemas:
- `sources/source-register.csv` (11 rows, 15 columns): `source_id, institution, exact_url, dataset_or_document_title, publication_date, observation_period, geographic_coverage, methodology`
- **Version Control Evidence:** Recent commits include `c173442 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 96 files audited as of 2026-12-03.
- **Automated Test Execution:** `6 passed in 0.15s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/dsv/22662368.

## 13. Discussion
9 Python modules, 35 JSON artifacts, 6/6 passing pytest tests, and Kaggle DOI (10.34740/kaggle/dsv/22662368). By coupling code, schemas, and documentation in a public Git repository, `justice-for-rural-communities-observatory` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `justice-for-rural-communities-observatory` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Version 0.1.0 early-stage observatory; license recorded as NOASSERTION.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `justice-for-rural-communities-observatory` repository provides a concrete, verifiable contribution toward develop modular python scoring scripts, 4 notebooks, and automated unit tests (6/6 pytest passing). Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Journal of Rural Studies / Windsor Yearbook of Access to Justice.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/justice-for-rural-communities-observatory) and, where linked, via Kaggle (10.34740/kaggle/dsv/22662368).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/justice-for-rural-communities-observatory under license `NOASSERTION`.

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

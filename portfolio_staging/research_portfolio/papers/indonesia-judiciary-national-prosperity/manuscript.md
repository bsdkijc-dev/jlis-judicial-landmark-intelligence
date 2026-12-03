# Judiciary and National Prosperity Data Initiative (JNPDI): A 50-Indicator Governance Dataset with Twelve-Point Automated Validation

**Paper ID:** `jnpdi-016` | **Category:** Data Paper | **Status:** Manuscript in Preparation

## 1. Title
Judiciary and National Prosperity Data Initiative (JNPDI): A 50-Indicator Governance Dataset with Twelve-Point Automated Validation

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This data paper examines Empirical links between judicial performance and national economic prosperity are hindered by unvalidated, fragmented indicators. Grounded directly in the `indonesia-judiciary-national-prosperity` repository (59 files; primary language: Python), we address the research question: How can 50 judiciary-prosperity indicators be governed and validated via a twelve-point automated quality gate? The implemented artifact comprises 3 Python modules, 1 JavaScript/Apps Script files, 18 structured CSV datasets, and 5 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 9 passed in 0.03s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Observational indicator framework; causal econometric inference requires longitudinal panel expansion.) without extrapolating unverified empirical claims.

## 4. Keywords
data-governance, economic-justice, github-pages, indicators, indonesia, judicial-performance

## 5. Introduction
Empirical links between judicial performance and national economic prosperity are hindered by unvalidated, fragmented indicators. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Lack of a curated 50-indicator judiciary-prosperity dataset paired with automated multi-point data governance validation.

This data paper documents and evaluates the `indonesia-judiciary-national-prosperity` repository (https://github.com/bsdkijc-dev/indonesia-judiciary-national-prosperity), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `indonesia-judiciary-national-prosperity` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can 50 judiciary-prosperity indicators be governed and validated via a twelve-point automated quality gate?
- **Secondary Objectives:** Publish 18 CSV indicator tables, 5 analytical notebooks, 9/9 passing pytest checks, and a GitHub Pages portal.

## 8. Materials and Methods
- **Repository Scope:** 59 tracked files across directories: `.github/`, `assets/`, `config/`, `data/`, `datasets/`, `docs/`, `metadata/`, `notebooks/`, `reports/`, `src/`.
- **Primary Language & Tooling:** Python; dependencies declared in: none explicitly declared.
- **Methodological Approach:** Indicator curation, automated 12-point schema/integrity validation, and static web publication.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `indonesia-judiciary-national-prosperity` repository organizes its components into modular directories (`.github/`, `assets/`, `config/`, `data/`, `datasets/`, `docs/`, `metadata/`, `notebooks/`, `reports/`, `src/`). Key source modules include: `src/governance_gate.py`, `src/jnpdi_validator.py`, `tests/test_jnpdi_validator.py`.

## 10. Implementation
- **Implemented Codebase:** 3 Python files, 1 JavaScript/Google Apps Script files, and 5 Jupyter notebooks.
- **Structured Data Assets:** 18 CSV files. Sample verified schemas:
- `datasets/01_judicial_performance/data.csv` (30 rows, 11 columns): `record_id, indicator_id, domain_id, jurisdiction, year, value, unit, source_id`
- `datasets/01_judicial_performance/data_dictionary.csv` (11 rows, 4 columns): `column_name, data_type, description, nullable`
- `datasets/01_judicial_performance/sources.csv` (1 rows, 8 columns): `source_id, source_title, publisher, year, license, source_type, url, notes`
- `datasets/02_access_to_justice/data.csv` (30 rows, 11 columns): `record_id, indicator_id, domain_id, jurisdiction, year, value, unit, source_id`
- `datasets/02_access_to_justice/data_dictionary.csv` (11 rows, 4 columns): `column_name, data_type, description, nullable`
- **Version Control Evidence:** Recent commits include `937040b CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 59 files audited as of 2026-12-03.
- **Automated Test Execution:** `9 passed in 0.03s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/dsv/22656573, 10.34740/kaggle/dsv/22656584, 10.34740/kaggle/dsv/22656594, 10.34740/kaggle/dsv/22656604, 10.34740/kaggle/dsv/22656613.

## 13. Discussion
MIT-licensed 50-indicator dataset with 12-point validator (9/9 pytest passing) and 5 Kaggle dataset versions. By coupling code, schemas, and documentation in a public Git repository, `indonesia-judiciary-national-prosperity` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `indonesia-judiciary-national-prosperity` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Observational indicator framework; causal econometric inference requires longitudinal panel expansion.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `indonesia-judiciary-national-prosperity` repository provides a concrete, verifiable contribution toward publish 18 csv indicator tables, 5 analytical notebooks, 9/9 passing pytest checks, and a github pages portal. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Data in Brief (Elsevier) / Law and Development Review.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/indonesia-judiciary-national-prosperity) and, where linked, via Kaggle (10.34740/kaggle/dsv/22656573, 10.34740/kaggle/dsv/22656584, 10.34740/kaggle/dsv/22656594, 10.34740/kaggle/dsv/22656604, 10.34740/kaggle/dsv/22656613).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/indonesia-judiciary-national-prosperity under license `MIT`.

## 20. Funding Statement
No external commercial funding is claimed; research conducted independently by the author.

## 21. Conflict of Interest Statement
The author declares no competing financial interests.

## 22. Author Contributions
Cecep Mustafa conceived the research, developed the repository software/datasets, and authored the documentation.

## 23. References
- [schulz2018_1] Schulz, Stefan (2018). Faculty Opinions recommendation of The FAIR Guiding Principles for scientific data management and stewardship.. *Faculty Opinions – Post-Publication Peer Review of the Biomedical Literature*. https://doi.org/10.3410/f.726216348.793543848
- [akbari2013_2] Akbari, Anugerah Rizki (2013). RUNTUHNYA INSTITUSI MAHKAMAH AGUNG (THE INDONESIAN SUPREME COURT: A STUDY OF INSTITUTIONAL COLLAPSE). *Indonesia Law Review*. https://doi.org/10.15742/ilrev.v3n3.70
- [tarnama2025_3] Tarnama, Eins Mitchelle; Prasetyo, Boedi (2025). Implications of Disparities in District Court and Supreme Court Decisions in Realizing Justice. *Indonesian Journal of Law and Economics Review*. https://doi.org/10.21070/ijler.v21i1.1406
- [thomas2018_4] Thomas, K.T. (2018). Judicial Review and Parliamentary Power. *Appointment of Judges to the Supreme Court of India*. https://doi.org/10.1093/oso/9780199485079.003.0006

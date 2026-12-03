# Ex-Post Regulatory Impact Assessment of Supreme Court Regulations (PERMA) in Indonesia: The IJRIO Analytical Framework

**Paper ID:** `ijrio-015` | **Category:** Computational Legal Research Paper | **Status:** Manuscript in Preparation

## 1. Title
Ex-Post Regulatory Impact Assessment of Supreme Court Regulations (PERMA) in Indonesia: The IJRIO Analytical Framework

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This computational legal research paper examines Supreme Court Regulations (PERMA) shape judicial procedure nationwide, yet systematic ex-post Regulatory Impact Assessment (RIA) is rare. Grounded directly in the `indonesia-judicial-regulatory-impact-observatory` repository (71 files; primary language: Python), we address the research question: How can ex-post Regulatory Impact Assessment methodologies be operationalized for Indonesian Supreme Court Regulations (PERMA)? The implemented artifact comprises 4 Python modules, 0 JavaScript/Apps Script files, 27 structured CSV datasets, and 3 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: No automated pytest suite is present in the repository. We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Stage-0 baseline without automated pytest suite; license recorded as NOASSERTION.) without extrapolating unverified empirical claims.

## 4. Keywords
cc-by-4, indonesia, judicial-regulation, open-research, perma, policy-evaluation

## 5. Introduction
Supreme Court Regulations (PERMA) shape judicial procedure nationwide, yet systematic ex-post Regulatory Impact Assessment (RIA) is rare. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Lack of an open computational observatory evaluating implementation outcomes of PERMA instruments.

This computational legal research paper documents and evaluates the `indonesia-judicial-regulatory-impact-observatory` repository (https://github.com/bsdkijc-dev/indonesia-judicial-regulatory-impact-observatory), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `indonesia-judicial-regulatory-impact-observatory` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can ex-post Regulatory Impact Assessment methodologies be operationalized for Indonesian Supreme Court Regulations (PERMA)?
- **Secondary Objectives:** Establish Stage-0 RIA schemas, CSV indicator tables, and reproducible analytical notebooks.

## 8. Materials and Methods
- **Repository Scope:** 71 tracked files across directories: `assets/`, `data/`, `evaluations/`, `kaggle/`, `methodology/`, `notebooks/`, `quality_assurance/`, `reports/`, `scripts/`.
- **Primary Language & Tooling:** Python; dependencies declared in: none explicitly declared.
- **Methodological Approach:** Ex-post Regulatory Impact Assessment (RIA), structured indicator coding, and notebook analysis.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `indonesia-judicial-regulatory-impact-observatory` repository organizes its components into modular directories (`assets/`, `data/`, `evaluations/`, `kaggle/`, `methodology/`, `notebooks/`, `quality_assurance/`, `reports/`, `scripts/`). Key source modules include: `scripts/analyse_indicators.py`, `scripts/annual_monitoring_check.py`, `scripts/validate_registry.py`, `scripts/validate_sources.py`.

## 10. Implementation
- **Implemented Codebase:** 4 Python files, 0 JavaScript/Google Apps Script files, and 3 Jupyter notebooks.
- **Structured Data Assets:** 27 CSV files. Sample verified schemas:
- `data/impact_indicators/impact_indicators.csv` (23 rows, 12 columns): `indicator_id, perma_id, indicator_name, dimension, baseline_value, post_value, unit, observation_period`
- `data/impact_indicators/recommendations.csv` (17 rows, 8 columns): `recommendation_id, perma_id, option_code, option_label, rationale, evidence_status, human_review_status, review_date`
- `data/impact_indicators/ria_assessments.csv` (170 rows, 9 columns): `assessment_id, perma_id, dimension_code, dimension_name, score_1_to_5_or_NA, evidence_status, data_limitations, reviewer_comments`
- `data/impact_indicators/stakeholder_impacts.csv` (23 rows, 9 columns): `stakeholder_impact_id, perma_id, stakeholder_group, impact_direction, impact_summary, evidence_type, evidence_status, source_url`
- `data/impact_indicators/unintended_consequences.csv` (16 rows, 8 columns): `consequence_id, perma_id, consequence_description, cost_transfer_or_inequality, institutional_burden, evidence_status, source_url, retrieval_date`
- **Version Control Evidence:** Recent commits include `3742485 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 71 files audited as of 2026-12-03.
- **Automated Test Execution:** `No automated pytest suite is present in the repository.` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/ds/13621600.

## 13. Discussion
27 CSVs, 4 Python scripts, 3 notebooks, and Kaggle DOI (10.34740/kaggle/ds/13621600). By coupling code, schemas, and documentation in a public Git repository, `indonesia-judicial-regulatory-impact-observatory` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `indonesia-judicial-regulatory-impact-observatory` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Stage-0 baseline without automated pytest suite; license recorded as NOASSERTION.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `indonesia-judicial-regulatory-impact-observatory` repository provides a concrete, verifiable contribution toward establish stage-0 ria schemas, csv indicator tables, and reproducible analytical notebooks. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to European Journal of Risk Regulation / Indonesia Law Review.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/indonesia-judicial-regulatory-impact-observatory) and, where linked, via Kaggle (10.34740/kaggle/ds/13621600).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/indonesia-judicial-regulatory-impact-observatory under license `NOASSERTION`.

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

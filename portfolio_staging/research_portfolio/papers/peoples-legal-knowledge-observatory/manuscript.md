# People's Legal Knowledge Observatory (PLKO): Transforming Verified Indonesian Legal Sources Across Twelve Domains into Traceable Plain-Language Resources

**Paper ID:** `plko-022` | **Category:** Computational Legal Research Paper | **Status:** Manuscript in Preparation

## 1. Title
People's Legal Knowledge Observatory (PLKO): Transforming Verified Indonesian Legal Sources Across Twelve Domains into Traceable Plain-Language Resources

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This computational legal research paper examines Statutory and regulatory texts in Indonesia are technically dense, limiting public legal literacy. Grounded directly in the `peoples-legal-knowledge-observatory` repository (122 files; primary language: Python), we address the research question: How can verified Indonesian legal sources across 12 domains be transformed into source-traceable plain-language legal literacy resources? The implemented artifact comprises 4 Python modules, 1 JavaScript/Apps Script files, 2 structured CSV datasets, and 8 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 6 passed in 0.22s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Version 0.1.0; plain-language readability requires human legal-literacy user testing.) without extrapolating unverified empirical claims.

## 4. Keywords
access-to-justice, indonesian-law, json-schema, legal-literacy, open-knowledge, plain-language

## 5. Introduction
Statutory and regulatory texts in Indonesia are technically dense, limiting public legal literacy. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Lack of traceable pipelines converting verified Indonesian legal texts into plain-language knowledge across 12 domains.

This computational legal research paper documents and evaluates the `peoples-legal-knowledge-observatory` repository (https://github.com/bsdkijc-dev/peoples-legal-knowledge-observatory), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `peoples-legal-knowledge-observatory` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can verified Indonesian legal sources across 12 domains be transformed into source-traceable plain-language legal literacy resources?
- **Secondary Objectives:** Build JSON-backed domain corpora (74 JSON files), 8 notebooks, and 6/6 passing pytest validation checks.

## 8. Materials and Methods
- **Repository Scope:** 122 tracked files across directories: `.github/`, `assets/`, `content/`, `data/`, `governance/`, `kaggle-release-candidate/`, `notebooks/`, `reports/`, `research/`, `schemas/`.
- **Primary Language & Tooling:** Python; dependencies declared in: none explicitly declared.
- **Methodological Approach:** Structured legal corpus transformation, domain taxonomy design, and automated validation.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `peoples-legal-knowledge-observatory` repository organizes its components into modular directories (`.github/`, `assets/`, `content/`, `data/`, `governance/`, `kaggle-release-candidate/`, `notebooks/`, `reports/`, `research/`, `schemas/`). Key source modules include: `notebooks/generate_notebooks.py`, `src/validation/generate_schemas_and_fixtures.py`, `src/validation/traceability_validator.py`, `tests/test_schemas_and_traceability.py`.

## 10. Implementation
- **Implemented Codebase:** 4 Python files, 1 JavaScript/Google Apps Script files, and 8 Jupyter notebooks.
- **Structured Data Assets:** 2 CSV files. Sample verified schemas:
- `kaggle-release-candidate/source-register.csv` (14 rows, 12 columns): `source_id, document_title, issuing_authority, regulation_or_decision_number, publication_date, promulgation_date, effective_date, amendment_status`
- `sources/source-register.csv` (14 rows, 12 columns): `source_id, document_title, issuing_authority, regulation_or_decision_number, publication_date, promulgation_date, effective_date, amendment_status`
- **Version Control Evidence:** Recent commits include `7d286c3 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 122 files audited as of 2026-12-03.
- **Automated Test Execution:** `6 passed in 0.22s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/ds/13599037.

## 13. Discussion
MIT-licensed 12-domain legal literacy pipeline with 6/6 passing tests and Kaggle DOI (10.34740/kaggle/ds/13599037). By coupling code, schemas, and documentation in a public Git repository, `peoples-legal-knowledge-observatory` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `peoples-legal-knowledge-observatory` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Version 0.1.0; plain-language readability requires human legal-literacy user testing.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `peoples-legal-knowledge-observatory` repository provides a concrete, verifiable contribution toward build json-backed domain corpora (74 json files), 8 notebooks, and 6/6 passing pytest validation checks. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Artificial Intelligence and Law / Computer Law & Security Review.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/peoples-legal-knowledge-observatory) and, where linked, via Kaggle (10.34740/kaggle/ds/13599037).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/peoples-legal-knowledge-observatory under license `MIT`.

## 20. Funding Statement
No external commercial funding is claimed; research conducted independently by the author.

## 21. Conflict of Interest Statement
The author declares no competing financial interests.

## 22. Author Contributions
Cecep Mustafa conceived the research, developed the repository software/datasets, and authored the documentation.

## 23. References
- [schulz2018_1] Schulz, Stefan (2018). Faculty Opinions recommendation of The FAIR Guiding Principles for scientific data management and stewardship.. *Faculty Opinions – Post-Publication Peer Review of the Biomedical Literature*. https://doi.org/10.3410/f.726216348.793543848
- [cheng2025_2] Cheng, Kewei; Sun, Yizhou (2025). Incorporating Ontology to Knowledge Graph Reasoning. *Synthesis Lectures on Data, Semantics, and Knowledge*. https://doi.org/10.1007/978-3-031-72008-6_6
- [cheng2025_3] Cheng, Kewei; Sun, Yizhou (2025). Preliminaries on Knowledge Graph and Symbolic Logic. *Synthesis Lectures on Data, Semantics, and Knowledge*. https://doi.org/10.1007/978-3-031-72008-6_2
- [malini2026_4] Malini, A.; Thippa, Subhash; Pai, Tarun Vinod (2026). Harnessing Retrieval‐Augmented Generation for Legal Document Analysis and Case Law Prediction. *Retrieval Augmented Generation for Natural Language Processing*. https://doi.org/10.1002/9781394336128.ch14
- [gravett2024_5] Gravett, Willem H. (2024). Judicial Decision-Making in the Age of Artificial Intelligence. *Law, Governance and Technology Series*. https://doi.org/10.1007/978-3-031-41264-6_15

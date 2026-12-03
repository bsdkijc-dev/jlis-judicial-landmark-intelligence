# JPAIS-IJC Judicial Transparency (Module 09): Automated Ingestion, SQLite Persistence, and Validation for Court Open Data

**Paper ID:** `jpais-ijc-jt-003` | **Category:** Software Paper | **Status:** Manuscript in Preparation

## 1. Title
JPAIS-IJC Judicial Transparency (Module 09): Automated Ingestion, SQLite Persistence, and Validation for Court Open Data

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This software paper examines Court transparency disclosures are often fragmented and lack automated schema validation and reproducible persistence. Grounded directly in the `jpais-ijc-judicial-transparency` repository (93 files; primary language: Python), we address the research question: How can Module 09 of JPAIS-IJC ensure reproducible ingestion, SQL-backed storage, and automated validation of judicial transparency records? The implemented artifact comprises 38 Python modules, 0 JavaScript/Apps Script files, 0 structured CSV datasets, and 0 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 54 passed in 0.60s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Missing CITATION.cff and LICENSE; currently scoped to MVP validation without live production court API feeds.) without extrapolating unverified empirical claims.

## 4. Keywords
Software Paper, Indonesian Judiciary, Judicial Open Data

## 5. Introduction
Court transparency disclosures are often fragmented and lack automated schema validation and reproducible persistence. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Need for a lightweight, fully tested Python/SQL module dedicated to judicial transparency data ingestion and verification.

This software paper documents and evaluates the `jpais-ijc-judicial-transparency` repository (https://github.com/bsdkijc-dev/jpais-ijc-judicial-transparency), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `jpais-ijc-judicial-transparency` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can Module 09 of JPAIS-IJC ensure reproducible ingestion, SQL-backed storage, and automated validation of judicial transparency records?
- **Secondary Objectives:** Deliver a self-contained MVP with SQL schemas, YAML configs, and comprehensive automated test coverage.

## 8. Materials and Methods
- **Repository Scope:** 93 tracked files across directories: `architecture/`, `catalogue/`, `config/`, `dashboard/`, `data_dictionary/`, `database/`, `docs/`, `governance/`, `methodology/`, `reports/`.
- **Primary Language & Tooling:** Python; dependencies declared in: requirements.txt, pyproject.toml.
- **Methodological Approach:** Test-driven software development, relational SQL schema design, and YAML-driven configuration.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `jpais-ijc-judicial-transparency` repository organizes its components into modular directories (`architecture/`, `catalogue/`, `config/`, `dashboard/`, `data_dictionary/`, `database/`, `docs/`, `governance/`, `methodology/`, `reports/`). Key source modules include: `dashboard/app.py`, `scripts/generate_catalogue.py`, `scripts/generate_public_export.py`, `scripts/generate_transparency_report.py`, `scripts/initialise_db.py`, `scripts/validate_publication.py`, `scripts/verify_provenance.py`, `src/__init__.py`.

## 10. Implementation
- **Implemented Codebase:** 38 Python files, 0 JavaScript/Google Apps Script files, and 0 Jupyter notebooks.
- **Structured Data Assets:** 0 CSV files. Sample verified schemas:
- No CSV tabular files are stored directly in this repository; artifacts consist of source code, configurations, or Markdown/JSON documents.
- **Version Control Evidence:** Recent commits include `6f625a5 feat: initial JPAIS-IJC 09-judicial-transparency MVP (54 tests passing)`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 93 files audited as of 2026-12-03.
- **Automated Test Execution:** `54 passed in 0.60s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: None.

## 13. Discussion
38 Python modules with 54/54 passing pytest tests verified in sandbox execution. By coupling code, schemas, and documentation in a public Git repository, `jpais-ijc-judicial-transparency` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `jpais-ijc-judicial-transparency` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Missing CITATION.cff and LICENSE; currently scoped to MVP validation without live production court API feeds.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `jpais-ijc-judicial-transparency` repository provides a concrete, verifiable contribution toward deliver a self-contained mvp with sql schemas, yaml configs, and comprehensive automated test coverage. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to SoftwareX (Elsevier) / Government Information Quarterly.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/jpais-ijc-judicial-transparency) and, where linked, via Kaggle (repository-local).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/jpais-ijc-judicial-transparency under license `Unspecified (human review required)`.

## 20. Funding Statement
No external commercial funding is claimed; research conducted independently by the author.

## 21. Conflict of Interest Statement
The author declares no competing financial interests.

## 22. Author Contributions
Cecep Mustafa conceived the research, developed the repository software/datasets, and authored the documentation.

## 23. References
- [smith2016_1] Smith, Arfon M.; Katz, Daniel S.; Niemeyer, Kyle E. (2016). Software citation principles. *PeerJ Computer Science*. https://doi.org/10.7717/peerj-cs.86
- [schulz2018_2] Schulz, Stefan (2018). Faculty Opinions recommendation of The FAIR Guiding Principles for scientific data management and stewardship.. *Faculty Opinions – Post-Publication Peer Review of the Biomedical Literature*. https://doi.org/10.3410/f.726216348.793543848
- [cheng2025_3] Cheng, Kewei; Sun, Yizhou (2025). Incorporating Ontology to Knowledge Graph Reasoning. *Synthesis Lectures on Data, Semantics, and Knowledge*. https://doi.org/10.1007/978-3-031-72008-6_6
- [cheng2025_4] Cheng, Kewei; Sun, Yizhou (2025). Preliminaries on Knowledge Graph and Symbolic Logic. *Synthesis Lectures on Data, Semantics, and Knowledge*. https://doi.org/10.1007/978-3-031-72008-6_2
- [malini2026_5] Malini, A.; Thippa, Subhash; Pai, Tarun Vinod (2026). Harnessing Retrieval‐Augmented Generation for Legal Document Analysis and Case Law Prediction. *Retrieval Augmented Generation for Natural Language Processing*. https://doi.org/10.1002/9781394336128.ch14
- [gravett2024_6] Gravett, Willem H. (2024). Judicial Decision-Making in the Age of Artificial Intelligence. *Law, Governance and Technology Series*. https://doi.org/10.1007/978-3-031-41264-6_15

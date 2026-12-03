# An Automated Four-Mode Knowledge Engineering Pipeline for Judicial Education, Open Data, and Semantic Graphs

**Paper ID:** `ijc-pipeline-006` | **Category:** Methods Paper | **Status:** Manuscript in Preparation

## 1. Title
An Automated Four-Mode Knowledge Engineering Pipeline for Judicial Education, Open Data, and Semantic Graphs

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This methods paper examines Judicial education materials in spreadsheets remain siloed from open data repositories, wikis, LMS platforms, and knowledge graphs. Grounded directly in the `ijc-pipeline` repository (17 files; primary language: Python), we address the research question: How can a four-mode Python ETL pipeline transform structured judicial workbooks into synchronized multi-target knowledge artifacts with hash integrity? The implemented artifact comprises 7 Python modules, 0 JavaScript/Apps Script files, 0 structured CSV datasets, and 0 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: No automated pytest suite is present in the repository. We document the implemented architecture, data provenance, verified outputs, and explicit limitations (No automated pytest suite included in repository; relies on external Neo4j/Qdrant/MediaWiki instances for downstream target verification.) without extrapolating unverified empirical claims.

## 4. Keywords
etl-pipeline, judicial-education, kaggle, knowledge-graph, mediawiki, moodle

## 5. Introduction
Judicial education materials in spreadsheets remain siloed from open data repositories, wikis, LMS platforms, and knowledge graphs. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Lack of a single deterministic ETL pipeline exporting judicial curricula simultaneously to Kaggle CSVs, MediaWiki, Moodle, Neo4j, and Qdrant.

This methods paper documents and evaluates the `ijc-pipeline` repository (https://github.com/bsdkijc-dev/ijc-pipeline), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `ijc-pipeline` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can a four-mode Python ETL pipeline transform structured judicial workbooks into synchronized multi-target knowledge artifacts with hash integrity?
- **Secondary Objectives:** Design and validate a deterministic multi-format exporter with cryptographic evidence hash verification.

## 8. Materials and Methods
- **Repository Scope:** 17 tracked files across directories: `.github/`, `assets/`, `data/`, `scripts/`.
- **Primary Language & Tooling:** Python; dependencies declared in: requirements.txt.
- **Methodological Approach:** Deterministic ETL pipeline design, SHA-256 evidence hashing, and multi-target serialization.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `ijc-pipeline` repository organizes its components into modular directories (`.github/`, `assets/`, `data/`, `scripts/`). Key source modules include: `scripts/build.py`, `scripts/build_moodle.py`, `scripts/common.py`, `scripts/publish_wiki.py`, `scripts/sync_neo4j.py`, `scripts/sync_qdrant.py`, `scripts/validate.py`.

## 10. Implementation
- **Implemented Codebase:** 7 Python files, 0 JavaScript/Google Apps Script files, and 0 Jupyter notebooks.
- **Structured Data Assets:** 0 CSV files. Sample verified schemas:
- No CSV tabular files are stored directly in this repository; artifacts consist of source code, configurations, or Markdown/JSON documents.
- **Version Control Evidence:** Recent commits include `8ebf927 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 17 files audited as of 2026-12-03.
- **Automated Test Execution:** `No automated pytest suite is present in the repository.` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/ds/12475591.

## 13. Discussion
MIT-licensed Python ETL pipeline with evidence-hash integrity fixes and Kaggle dataset linkage (10.34740/kaggle/ds/12475591). By coupling code, schemas, and documentation in a public Git repository, `ijc-pipeline` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `ijc-pipeline` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
No automated pytest suite included in repository; relies on external Neo4j/Qdrant/MediaWiki instances for downstream target verification.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `ijc-pipeline` repository provides a concrete, verifiable contribution toward design and validate a deterministic multi-format exporter with cryptographic evidence hash verification. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to MethodsX (Elsevier) / Semantic Web Journal.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/ijc-pipeline) and, where linked, via Kaggle (10.34740/kaggle/ds/12475591).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/ijc-pipeline under license `MIT`.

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

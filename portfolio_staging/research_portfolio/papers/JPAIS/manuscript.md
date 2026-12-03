# JPAIS: A Neuro-Symbolic Architecture for Auditable Judicial Policy Analysis Using Structured Retrieval-Augmented Generation

**Paper ID:** `jpais-001` | **Category:** Software Paper | **Status:** Manuscript in Preparation

## 1. Title
JPAIS: A Neuro-Symbolic Architecture for Auditable Judicial Policy Analysis Using Structured Retrieval-Augmented Generation

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This software paper examines Generative LLMs frequently hallucinate statutory citations and lack auditability in judicial policy analysis. Grounded directly in the `JPAIS` repository (287 files; primary language: Python), we address the research question: How can Neo4j statutory knowledge graphs, Qdrant vector search, and local Ollama inference be integrated into an auditable RAG architecture for judicial policy analysis? The implemented artifact comprises 80 Python modules, 0 JavaScript/Apps Script files, 76 structured CSV datasets, and 3 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 5 errors in 1.31s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (5 pytest collection errors in sandbox due to optional external service/package dependencies; requires live Neo4j/Qdrant/Ollama instances for end-to-end inference benchmarks.) without extrapolating unverified empirical claims.

## 4. Keywords
docker, fastapi, judicial-analytics, legal-ai, neo4j, neuro-symbolic-ai

## 5. Introduction
Generative LLMs frequently hallucinate statutory citations and lack auditability in judicial policy analysis. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Lack of open, local-first neuro-symbolic architectures combining deterministic statutory graphs with vector retrieval for Indonesian judicial policy.

This software paper documents and evaluates the `JPAIS` repository (https://github.com/bsdkijc-dev/JPAIS), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `JPAIS` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can Neo4j statutory knowledge graphs, Qdrant vector search, and local Ollama inference be integrated into an auditable RAG architecture for judicial policy analysis?
- **Secondary Objectives:** Design, implement, and document a reproducible neuro-symbolic judicial policy system with traceable evidence provenance.

## 8. Materials and Methods
- **Repository Scope:** 287 tracked files across directories: `app/`, `assets/`, `data/`, `datasets/`, `docker/`, `docs/`, `documentation/`, `notebooks/`, `projects/`, `research-workstreams/`.
- **Primary Language & Tooling:** Python; dependencies declared in: requirements.txt, docker-compose.yml, research-workstreams/brin-contempt-of-court-2026/requirements.txt, research-workstreams/brin-contempt-of-court-2026/pyproject.toml, docker/qdrant/docker-compose.yml, docker/neo4j/docker-compose.yml.
- **Methodological Approach:** Software engineering, knowledge graph modeling, structured RAG, and automated unit testing.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `JPAIS` repository organizes its components into modular directories (`app/`, `assets/`, `data/`, `datasets/`, `docker/`, `docs/`, `documentation/`, `notebooks/`, `projects/`, `research-workstreams/`). Key source modules include: `app/main.py`, `projects/court_transparency/expand_dataset.py`, `projects/court_transparency/notebooks/01_court_transparency_eda.py`, `projects/court_transparency/notebooks/make_eda_nb.py`, `projects/court_transparency/setup_and_ingest.py`, `projects/jpais-core/jpais_stage11/stage11_public_ingest.py`, `projects/jpais-core/jpais_stage11/test_stage11_expansion.py`, `projects/jpais-core/jpais_stages_1_4/jpais_governance_gate.py`.

## 10. Implementation
- **Implemented Codebase:** 80 Python files, 0 JavaScript/Google Apps Script files, and 3 Jupyter notebooks.
- **Structured Data Assets:** 76 CSV files. Sample verified schemas:
- `data/open_data_2025/processed/econometric_forecast_2026_2028.csv` (3 rows, 9 columns): `forecast_year, predicted_ma_inflow, inflow_lower_95ci, inflow_upper_95ci, projected_ma_disposal, projected_ending_backlog, projected_ecourt_filings, model_specification`
- `data/open_data_2025/processed/master_judiciary_caseload_2021.csv` (5 rows, 14 columns): `record_id, reporting_year, jurisdiction_level, court_type, previous_backlog_2020, incoming_filings_2021, total_workload, decisions_rendered`
- `data/open_data_2025/processed/master_judiciary_chambers_performance_2016.csv` (7 rows, 11 columns): `record_id, reporting_year, chamber_name, carryover_2015, incoming_cases, total_caseload, disposed_cases, ending_backlog`
- `data/open_data_2025/processed/master_judiciary_jurisdictions_caseload_2016.csv` (5 rows, 11 columns): `record_id, reporting_year, jurisdiction, carryover_2015, incoming_cases, total_caseload, disposed_cases, withdrawn_cases`
- `data/open_data_2025/processed/master_judiciary_open_data_2013.csv` (21 rows, 8 columns): `record_id, reporting_year, domain, indicator_name, value, baseline_2012, yoy_change, source_reference`
- **Version Control Evidence:** Recent commits include `575948e CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 287 files audited as of 2026-12-03.
- **Automated Test Execution:** `5 errors in 1.31s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: 10.5281/zenodo.24420147; Kaggle DOIs: 10.34740/kaggle/ds/13052358.

## 13. Discussion
Open CC-BY-4.0 neuro-symbolic RAG platform with 80 Python modules, 76 structured CSVs, Dockerized Neo4j/Qdrant services, and BRIN/MA contempt-of-court workstream. By coupling code, schemas, and documentation in a public Git repository, `JPAIS` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `JPAIS` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
5 pytest collection errors in sandbox due to optional external service/package dependencies; requires live Neo4j/Qdrant/Ollama instances for end-to-end inference benchmarks.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `JPAIS` repository provides a concrete, verifiable contribution toward design, implement, and document a reproducible neuro-symbolic judicial policy system with traceable evidence provenance. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Journal of Open Source Software (JOSS) / Artificial Intelligence and Law (Springer).

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/JPAIS) and, where linked, via Kaggle (10.34740/kaggle/ds/13052358).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/JPAIS under license `CC-BY-4.0`.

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
- [mustafa2026_JPAIS] Mustafa, C. (2026). *JPAIS: Judicial Policy and Artificial Intelligence System*. Zenodo / GitHub. https://doi.org/10.5281/zenodo.24420147

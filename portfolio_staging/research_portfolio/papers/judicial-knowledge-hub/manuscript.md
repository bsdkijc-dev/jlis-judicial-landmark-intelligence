# Judicial Knowledge Hub: A Structured 2,004-Article Bilingual Corpus on Indonesian Law, Judicial Education, and Court AI Governance

**Paper ID:** `jkh-026` | **Category:** Data Paper | **Status:** Draft Manuscript

## 1. Title
Judicial Knowledge Hub: A Structured 2,004-Article Bilingual Corpus on Indonesian Law, Judicial Education, and Court AI Governance

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This data paper examines Institutional judicial training knowledge is fragmented across internal wikis and non-portable formats. Grounded directly in the `judicial-knowledge-hub` repository (4029 files; primary language: Python), we address the research question: How can a 2,004-article judicial knowledge wiki be structured into dual Markdown/HTML and JSONL exports for downstream NLP and education? The implemented artifact comprises 5 Python modules, 0 JavaScript/Apps Script files, 0 structured CSV datasets, and 0 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: No automated pytest suite is present in the repository. We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Corpus reflects static snapshot as of 2026-11; requires ongoing editorial curation for statutory amendments.) without extrapolating unverified empirical claims.

## 4. Keywords
ai-governance, cc-by-sa, indonesian-law, judicial-knowledge, mediawiki-export, open-knowledge

## 5. Introduction
Institutional judicial training knowledge is fragmented across internal wikis and non-portable formats. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Lack of a large-scale, openly licensed, static-exported wiki corpus on Indonesian law and judicial AI governance.

This data paper documents and evaluates the `judicial-knowledge-hub` repository (https://github.com/bsdkijc-dev/judicial-knowledge-hub), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `judicial-knowledge-hub` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can a 2,004-article judicial knowledge wiki be structured into dual Markdown/HTML and JSONL exports for downstream NLP and education?
- **Secondary Objectives:** Release 2,004 structured articles with Python export tooling under CC-BY-SA-4.0.

## 8. Materials and Methods
- **Repository Scope:** 4029 tracked files across directories: `assets/`, `data/`, `docs/`, `pages/`.
- **Primary Language & Tooling:** Python; dependencies declared in: none explicitly declared.
- **Methodological Approach:** Wiki corpus extraction, dual Markdown/HTML static rendering, and schema validation.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `judicial-knowledge-hub` repository organizes its components into modular directories (`assets/`, `data/`, `docs/`, `pages/`). Key source modules include: `anon.py`, `anon_map.py`, `build_site.py`, `export.py`, `meta.py`.

## 10. Implementation
- **Implemented Codebase:** 5 Python files, 0 JavaScript/Google Apps Script files, and 0 Jupyter notebooks.
- **Structured Data Assets:** 0 CSV files. Sample verified schemas:
- No CSV tabular files are stored directly in this repository; artifacts consist of source code, configurations, or Markdown/JSON documents.
- **Version Control Evidence:** Recent commits include `bd038f1 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 4029 files audited as of 2026-12-03.
- **Automated Test Execution:** `No automated pytest suite is present in the repository.` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: 10.5281/zenodo.24419995; Kaggle DOIs: 10.34740/kaggle/ds/13530737.

## 13. Discussion
4,029 repository files (2,006 MD, 2,005 HTML), Zenodo DOI (10.5281/zenodo.24419995), and Kaggle DOI (10.34740/kaggle/ds/13530737). By coupling code, schemas, and documentation in a public Git repository, `judicial-knowledge-hub` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `judicial-knowledge-hub` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Corpus reflects static snapshot as of 2026-11; requires ongoing editorial curation for statutory amendments.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `judicial-knowledge-hub` repository provides a concrete, verifiable contribution toward release 2,004 structured articles with python export tooling under cc-by-sa-4.0. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Data in Brief (Elsevier) / Language Resources and Evaluation.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/judicial-knowledge-hub) and, where linked, via Kaggle (10.34740/kaggle/ds/13530737).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/judicial-knowledge-hub under license `CC-BY-SA-4.0`.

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
- [mustafa2026_judicial_knowledge_hub] Mustafa, C. (2026). *Judicial Knowledge Hub (wiki export)*. Zenodo / GitHub. https://doi.org/10.5281/zenodo.24419995

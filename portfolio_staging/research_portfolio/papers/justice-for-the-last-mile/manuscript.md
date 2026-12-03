# Justice for the Last Mile (P06): Preliminary Intervention-Design Schema and Prototype Specification for Underserved Communities

**Paper ID:** `jflm-020` | **Category:** Technical Report / Research Note | **Status:** Research Concept

## 1. Title
Justice for the Last Mile (P06): Preliminary Intervention-Design Schema and Prototype Specification for Underserved Communities

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This technical report / research note examines Remote, island, and low-income communities remain excluded from standard digital court reforms. Grounded directly in the `justice-for-the-last-mile` repository (16 files; primary language: Python), we address the research question: What structured intervention-design metadata schema can guide access-to-justice pilots for last-mile communities? The implemented artifact comprises 1 Python modules, 0 JavaScript/Apps Script files, 0 structured CSV datasets, and 0 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 1 passed in 0.06s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Contains only 16 files (1 Python file, 7 JSONs); insufficient empirical or software depth for a full journal article—flagged as Technical Report.) without extrapolating unverified empirical claims.

## 4. Keywords
access-to-justice, indonesia, intervention-design, last-mile, legal-empowerment, python

## 5. Introduction
Remote, island, and low-income communities remain excluded from standard digital court reforms. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Early-stage intervention-design schemas require formalization before empirical field deployment.

This technical report / research note documents and evaluates the `justice-for-the-last-mile` repository (https://github.com/bsdkijc-dev/justice-for-the-last-mile), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `justice-for-the-last-mile` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** What structured intervention-design metadata schema can guide access-to-justice pilots for last-mile communities?
- **Secondary Objectives:** Document the P06 JSON specification, MIT baseline, and 1/1 passing smoke test.

## 8. Materials and Methods
- **Repository Scope:** 16 tracked files across directories: `assets/`, `data/`, `governance/`, `kaggle-release/`, `schemas/`, `tests/`.
- **Primary Language & Tooling:** Python; dependencies declared in: none explicitly declared.
- **Methodological Approach:** Intervention schema design and minimal smoke testing.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `justice-for-the-last-mile` repository organizes its components into modular directories (`assets/`, `data/`, `governance/`, `kaggle-release/`, `schemas/`, `tests/`). Key source modules include: `tests/test_jlm.py`.

## 10. Implementation
- **Implemented Codebase:** 1 Python files, 0 JavaScript/Google Apps Script files, and 0 Jupyter notebooks.
- **Structured Data Assets:** 0 CSV files. Sample verified schemas:
- No CSV tabular files are stored directly in this repository; artifacts consist of source code, configurations, or Markdown/JSON documents.
- **Version Control Evidence:** Recent commits include `b0696d3 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 16 files audited as of 2026-12-03.
- **Automated Test Execution:** `1 passed in 0.06s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/dsv/22664938.

## 13. Discussion
MIT-licensed P06 specification (v0.1.0) with Kaggle linkage (10.34740/kaggle/dsv/22664938). By coupling code, schemas, and documentation in a public Git repository, `justice-for-the-last-mile` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `justice-for-the-last-mile` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Contains only 16 files (1 Python file, 7 JSONs); insufficient empirical or software depth for a full journal article—flagged as Technical Report.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `justice-for-the-last-mile` repository provides a concrete, verifiable contribution toward document the p06 json specification, mit baseline, and 1/1 passing smoke test. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Zenodo Technical Report / SocArXiv Research Note.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/justice-for-the-last-mile) and, where linked, via Kaggle (10.34740/kaggle/dsv/22664938).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/justice-for-the-last-mile under license `MIT`.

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

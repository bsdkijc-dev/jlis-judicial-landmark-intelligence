# An Interoperable Provenance and Metadata Integration Framework for Indonesian Access-to-Justice Observatories

**Paper ID:** `ma-ojpp-021` | **Category:** Methods Paper | **Status:** Manuscript in Preparation

## 1. Title
An Interoperable Provenance and Metadata Integration Framework for Indonesian Access-to-Justice Observatories

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This methods paper examines Independent access-to-justice observatories risk schema fragmentation and duplicated provenance tracking. Grounded directly in the `ma-open-justice-public-prosperity` repository (79 files; primary language: Jupyter Notebook), we address the research question: How can shared metadata schemas (D01-D16) and provenance registries unify six independent access-to-justice observatories? The implemented artifact comprises 2 Python modules, 0 JavaScript/Apps Script files, 11 structured CSV datasets, and 8 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 9 passed in 0.28s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (License recorded as NOASSERTION; integration relies on upstream observatory data stability.) without extrapolating unverified empirical claims.

## 4. Keywords
access-to-justice, data-interoperability, duckdb, judicial-research, jupyter-notebook, metadata-standards

## 5. Introduction
Independent access-to-justice observatories risk schema fragmentation and duplicated provenance tracking. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Need for a unifying integration framework connecting six thematic observatories via shared D01-D16 schemas.

This methods paper documents and evaluates the `ma-open-justice-public-prosperity` repository (https://github.com/bsdkijc-dev/ma-open-justice-public-prosperity), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `ma-open-justice-public-prosperity` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can shared metadata schemas (D01-D16) and provenance registries unify six independent access-to-justice observatories?
- **Secondary Objectives:** Implement P1 empirical integration notebooks, 11 CSVs, 21 JSONs, and 9/9 passing pytest checks.

## 8. Materials and Methods
- **Repository Scope:** 79 tracked files across directories: `.github/`, `analysis/`, `architecture/`, `assets/`, `dashboard/`, `data/`, `governance/`, `kaggle-release/`, `policy/`, `projects/`.
- **Primary Language & Tooling:** Jupyter Notebook; dependencies declared in: requirements.txt.
- **Methodological Approach:** Schema harmonization, provenance graph modeling, and automated integration testing.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `ma-open-justice-public-prosperity` repository organizes its components into modular directories (`.github/`, `analysis/`, `architecture/`, `assets/`, `dashboard/`, `data/`, `governance/`, `kaggle-release/`, `policy/`, `projects/`). Key source modules include: `analysis/run_empirical_modules.py`, `tests/test_integration_observatory.py`.

## 10. Implementation
- **Implemented Codebase:** 2 Python files, 0 JavaScript/Google Apps Script files, and 8 Jupyter notebooks.
- **Structured Data Assets:** 11 CSV files. Sample verified schemas:
- `data/synthetic/synthetic_integrated_records.csv` (12 rows, 14 columns): `record_id, domain_id, source_project, publication_class, data_origin, observation_period, geographic_level, province_code`
- `kaggle-release/bps_province_district_crosswalk.csv` (34 rows, 6 columns): `bps_province_code, canonical_province_name, in_master_court_registry, in_p02_ds05, in_p03_pilot, source_reference`
- `kaggle-release/common_data_dictionary.csv` (16 rows, 19 columns): `variable_id, variable_name, domain_id, definition, unit, data_type, allowed_values, numerator`
- `kaggle-release/court_institution_crosswalk.csv` (76 rows, 9 columns): `canonical_institution_id, mcr_court_id, official_name_verified, bps_province_code, source_project, local_institution_id, local_court_name, data_origin`
- `kaggle-release/project-registry.csv` (6 rows, 12 columns): `project_id, project_name, short_code, research_focus, status, repo_url, local_path, kaggle_dataset`
- **Version Control Evidence:** Recent commits include `afc5005 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 79 files audited as of 2026-12-03.
- **Automated Test Execution:** `9 passed in 0.28s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/ds/13599933.

## 13. Discussion
Cross-observatory integration framework with 9/9 passing tests and Kaggle DOI (10.34740/kaggle/ds/13599933). By coupling code, schemas, and documentation in a public Git repository, `ma-open-justice-public-prosperity` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `ma-open-justice-public-prosperity` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
License recorded as NOASSERTION; integration relies on upstream observatory data stability.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `ma-open-justice-public-prosperity` repository provides a concrete, verifiable contribution toward implement p1 empirical integration notebooks, 11 csvs, 21 jsons, and 9/9 passing pytest checks. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Data & Policy (Cambridge) / MethodsX (Elsevier).

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/ma-open-justice-public-prosperity) and, where linked, via Kaggle (10.34740/kaggle/ds/13599933).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/ma-open-justice-public-prosperity under license `NOASSERTION`.

## 20. Funding Statement
No external commercial funding is claimed; research conducted independently by the author.

## 21. Conflict of Interest Statement
The author declares no competing financial interests.

## 22. Author Contributions
Cecep Mustafa conceived the research, developed the repository software/datasets, and authored the documentation.

## 23. References
- [smith2016_1] Smith, Arfon M.; Katz, Daniel S.; Niemeyer, Kyle E. (2016). Software citation principles. *PeerJ Computer Science*. https://doi.org/10.7717/peerj-cs.86
- [schulz2018_2] Schulz, Stefan (2018). Faculty Opinions recommendation of The FAIR Guiding Principles for scientific data management and stewardship.. *Faculty Opinions – Post-Publication Peer Review of the Biomedical Literature*. https://doi.org/10.3410/f.726216348.793543848
- [akbari2013_3] Akbari, Anugerah Rizki (2013). RUNTUHNYA INSTITUSI MAHKAMAH AGUNG (THE INDONESIAN SUPREME COURT: A STUDY OF INSTITUTIONAL COLLAPSE). *Indonesia Law Review*. https://doi.org/10.15742/ilrev.v3n3.70
- [tarnama2025_4] Tarnama, Eins Mitchelle; Prasetyo, Boedi (2025). Implications of Disparities in District Court and Supreme Court Decisions in Realizing Justice. *Indonesian Journal of Law and Economics Review*. https://doi.org/10.21070/ijler.v21i1.1406
- [thomas2018_5] Thomas, K.T. (2018). Judicial Review and Parliamentary Power. *Appointment of Judges to the Supreme Court of India*. https://doi.org/10.1093/oso/9780199485079.003.0006
- [ferraz2025_6] Ferraz, Leslie S (2025). Improving Access … Delivering Justice? Insights from Empirical Legal Research on (Rural) Access to Justice. *Global Reflections on Positionality in Rural Access to Justice Research*. https://doi.org/10.5040/9781509972852.ch-004

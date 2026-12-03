# Indonesia Master Court Registry 2026: A Canonical Relational Dataset of 906 Verified Courts Across Four Judicial Environments

**Paper ID:** `imcr-2026-013` | **Category:** Data Paper | **Status:** Draft Manuscript

## 1. Title
Indonesia Master Court Registry 2026: A Canonical Relational Dataset of 906 Verified Courts Across Four Judicial Environments

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This data paper examines Indonesian court identifiers, jurisdictions, and institutional names vary across decrees, statistics, and web portals. Grounded directly in the `indonesia-master-court-registry-2026` repository (104 files; primary language: Python), we address the research question: How can 906 Indonesian courts across General, Religious, Administrative, and Military jurisdictions be canonically reconciled with 2026 PERKUSI data? The implemented artifact comprises 37 Python modules, 0 JavaScript/Apps Script files, 46 structured CSV datasets, and 0 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: No automated pytest suite is present in the repository. We document the implemented architecture, data provenance, verified outputs, and explicit limitations (No automated pytest suite in repository; requires periodic updates upon creation of new appellate or district courts.) without extrapolating unverified empirical claims.

## 4. Keywords
cc-by-4, court-registry, indonesian-courts, judicial-statistics, open-data, perkusi

## 5. Introduction
Indonesian court identifiers, jurisdictions, and institutional names vary across decrees, statistics, and web portals. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Absence of a canonical, relationally normalized registry reconciling all 906 Indonesian courts across four judicial environments.

This data paper documents and evaluates the `indonesia-master-court-registry-2026` repository (https://github.com/bsdkijc-dev/indonesia-master-court-registry-2026), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `indonesia-master-court-registry-2026` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can 906 Indonesian courts across General, Religious, Administrative, and Military jurisdictions be canonically reconciled with 2026 PERKUSI data?
- **Secondary Objectives:** Build and verify a canonical relational CSV registry with Python reconciliation scripts under CC-BY-4.0.

## 8. Materials and Methods
- **Repository Scope:** 104 tracked files across directories: `.github/`, `assets/`, `data/`, `docs/`, `pipelines/`, `scripts/`.
- **Primary Language & Tooling:** Python; dependencies declared in: none explicitly declared.
- **Methodological Approach:** Entity resolution, relational schema normalization, and decree-based verification.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `indonesia-master-court-registry-2026` repository organizes its components into modular directories (`.github/`, `assets/`, `data/`, `docs/`, `pipelines/`, `scripts/`). Key source modules include: `pipelines/build_composite_index_v095.py`, `pipelines/crawl_all_courts_laptah.py`, `pipelines/crawl_miraheze_wiki.py`, `pipelines/crawl_pu_laptah.py`, `pipelines/crawl_public_trust_5pillars.py`, `pipelines/crawlers/auto_ingest_anonymization_compliance.py`, `pipelines/crawlers/auto_ingest_anticorruption_pretrial.py`, `pipelines/crawlers/auto_ingest_arbitration_metrics.py`.

## 10. Implementation
- **Implemented Codebase:** 37 Python files, 0 JavaScript/Google Apps Script files, and 0 Jupyter notebooks.
- **Structured Data Assets:** 46 CSV files. Sample verified schemas:
- `data/analytics/execution_bottleneck_gap_2026.csv` (382 rows, 36 columns): `national_rank, environment_rank, court_id, official_name_verified, court_abbreviation, judicial_environment, court_level, province_code`
- `data/analytics/regional_digital_transparency_gap_2026.csv` (121 rows, 20 columns): `province_code, province_name, judicial_environment, total_courts, courts_with_verified_website, courts_with_laptah, avg_pillars_active_out_of_5, courts_with_ikm_ipak`
- `data/crawler_sources/anonymization_compliance_metrics_2026.csv` (100 rows, 5 columns): `court_id, total_judgments_rendered, properly_anonymized_published, anonymization_compliance_rate_pct, open_access_audit_status`
- `data/crawler_sources/anticorruption_pretrial_metrics_2026.csv` (100 rows, 5 columns): `court_id, total_anticorruption_pretrial, granted_petitions, rejected_petitions, investigative_review_status`
- `data/crawler_sources/arbitration_enforcement_metrics_2026.csv` (100 rows, 5 columns): `court_id, total_arbitration_petitions, executed_petitions, avg_execution_duration_days, enforcement_compliance_status`
- **Version Control Evidence:** Recent commits include `fa2af0e CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 104 files audited as of 2026-12-03.
- **Automated Test Execution:** `No automated pytest suite is present in the repository.` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/ds/13410482.

## 13. Discussion
46 CSVs and 37 Python scripts reconciling 906 courts with Kaggle DOI (10.34740/kaggle/ds/13410482). By coupling code, schemas, and documentation in a public Git repository, `indonesia-master-court-registry-2026` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `indonesia-master-court-registry-2026` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
No automated pytest suite in repository; requires periodic updates upon creation of new appellate or district courts.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `indonesia-master-court-registry-2026` repository provides a concrete, verifiable contribution toward build and verify a canonical relational csv registry with python reconciliation scripts under cc-by-4.0. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Scientific Data (Nature) / Data in Brief (Elsevier).

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/indonesia-master-court-registry-2026) and, where linked, via Kaggle (10.34740/kaggle/ds/13410482).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/indonesia-master-court-registry-2026 under license `CC-BY-4.0`.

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

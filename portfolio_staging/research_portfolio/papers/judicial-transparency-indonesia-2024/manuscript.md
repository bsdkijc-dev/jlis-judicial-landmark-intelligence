# Reproducible Financial Data Extraction and Reconciliation for Judicial Institutional Transparency: FY 2024

**Paper ID:** `jti-2024-011` | **Category:** Data Paper | **Status:** Draft Manuscript

## 1. Title
Reproducible Financial Data Extraction and Reconciliation for Judicial Institutional Transparency: FY 2024

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This data paper examines Annual judicial financial reports lack standardized machine-readable schemas for multi-year institutional transparency audits. Grounded directly in the `judicial-transparency-indonesia-2024` repository (37 files; primary language: Shell), we address the research question: How can FY 2024 Mahkamah Agung RI financial statements be structured and reconciled for reproducible year-on-year comparison? The implemented artifact comprises 0 Python modules, 0 JavaScript/Apps Script files, 20 structured CSV datasets, and 0 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: No automated pytest suite is present in the repository. We document the implemented architecture, data provenance, verified outputs, and explicit limitations (No automated Python pytest suite; cross-year schema alignment depends on source report consistency.) without extrapolating unverified empirical claims.

## 4. Keywords
audit-dataset, cc-by-4, financial-reconciliation, judicial-transparency, mahkamah-agung, open-data

## 5. Introduction
Annual judicial financial reports lack standardized machine-readable schemas for multi-year institutional transparency audits. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Need for an auditable FY 2024 financial dataset with documented FY 2023-2024 comparability.

This data paper documents and evaluates the `judicial-transparency-indonesia-2024` repository (https://github.com/bsdkijc-dev/judicial-transparency-indonesia-2024), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `judicial-transparency-indonesia-2024` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can FY 2024 Mahkamah Agung RI financial statements be structured and reconciled for reproducible year-on-year comparison?
- **Secondary Objectives:** Provide 20 UTF-8 CSVs with pure numeric encoding, provenance metadata, and reconciliation documentation.

## 8. Materials and Methods
- **Repository Scope:** 37 tracked files across directories: `assets/`, `data/`, `metadata/`, `reconciliation/`, `reports/`, `scripts/`.
- **Primary Language & Tooling:** Shell; dependencies declared in: none explicitly declared.
- **Methodological Approach:** Audited financial statement extraction, zero-imputation encoding, and cross-table reconciliation.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `judicial-transparency-indonesia-2024` repository organizes its components into modular directories (`assets/`, `data/`, `metadata/`, `reconciliation/`, `reports/`, `scripts/`). Key source modules include: None.

## 10. Implementation
- **Implemented Codebase:** 0 Python files, 0 JavaScript/Google Apps Script files, and 0 Jupyter notebooks.
- **Structured Data Assets:** 20 CSV files. Sample verified schemas:
- `data/Capex_KDP_Projects/capex_kdp_projects_2024.csv` (6 rows, 30 columns): `Fiscal_Year, Project_ID, Satker_Code, Satker_Name, Project_Name, Project_Location, Historical_Asset_Code, Historical_Asset_Category`
- `data/Capex_KDP_Projects/capex_reconciliation_2024.csv` (13 rows, 6 columns): `Fiscal_Year, Mutation_Code, Description, Amount_IDR, Mutation_Type, Source_Reference`
- `data/Court_Escrows_Uang_Titipan/custodial_funds_by_type_2024.csv` (7 rows, 12 columns): `Fiscal_Year, Fund_Type_Code, Fund_Type, Opening_Balance, Receipts, Disbursements, Closing_Balance, Bank_Balance`
- `data/Court_Escrows_Uang_Titipan/custodial_funds_institutional_breakdown_2024.csv` (5 rows, 17 columns): `Fiscal_Year, Institution_Category, Institution_Name, Opening_Balance, Receipts, Disbursements, Closing_Balance, Bank_Balance`
- `data/Court_Escrows_Uang_Titipan/custodial_funds_monthly_2024.csv` (24 rows, 24 columns): `Fiscal_Year, Month_Number, Month_Name, Institution_Category, Institution_Name, Fund_Type_Code, Fund_Type, Opening_Balance`
- **Version Control Evidence:** Recent commits include `ac306c3 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 37 files audited as of 2026-12-03.
- **Automated Test Execution:** `No automated pytest suite is present in the repository.` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: 10.5281/zenodo.24420270; Kaggle DOIs: 10.34740/kaggle/ds/13383255.

## 13. Discussion
CC-BY-4.0 dataset with Zenodo DOI (10.5281/zenodo.24420270) and Kaggle DOI (10.34740/kaggle/ds/13383255). By coupling code, schemas, and documentation in a public Git repository, `judicial-transparency-indonesia-2024` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `judicial-transparency-indonesia-2024` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
No automated Python pytest suite; cross-year schema alignment depends on source report consistency.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `judicial-transparency-indonesia-2024` repository provides a concrete, verifiable contribution toward provide 20 utf-8 csvs with pure numeric encoding, provenance metadata, and reconciliation documentation. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Data in Brief (Elsevier) / Journal of Open Humanities Data.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/judicial-transparency-indonesia-2024) and, where linked, via Kaggle (10.34740/kaggle/ds/13383255).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/judicial-transparency-indonesia-2024 under license `CC-BY-4.0`.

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
- [mustafa2026_judicial_transparency_indonesia_2024] Mustafa, C. (2026). *Judicial Transparency Indonesia: FY 2024 Mahkamah Agung RI Financial Reconciliation*. Zenodo / GitHub. https://doi.org/10.5281/zenodo.24420270

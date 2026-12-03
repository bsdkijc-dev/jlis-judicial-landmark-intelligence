# Auditable Financial Reconciliation Dataset for the Supreme Court of Indonesia: FY 2023

**Paper ID:** `jti-2023-012` | **Category:** Data Paper | **Status:** Draft Manuscript

## 1. Title
Auditable Financial Reconciliation Dataset for the Supreme Court of Indonesia: FY 2023

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This data paper examines Historical judicial budget and realization data for FY 2023 are inaccessible for automated econometric and governance research. Grounded directly in the `judicial-transparency-indonesia-2023` repository (40 files; primary language: Python), we address the research question: How can FY 2023 Supreme Court financial reports be decomposed into six analytical tables with full provenance? The implemented artifact comprises 1 Python modules, 0 JavaScript/Apps Script files, 20 structured CSV datasets, and 0 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: No automated pytest suite is present in the repository. We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Single-year baseline; no automated pytest suite included.) without extrapolating unverified empirical claims.

## 4. Keywords
audit-dataset, cc-by-4, financial-reconciliation, judicial-transparency, mahkamah-agung, open-data

## 5. Introduction
Historical judicial budget and realization data for FY 2023 are inaccessible for automated econometric and governance research. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Lack of baseline FY 2023 machine-readable financial reconciliation tables for Mahkamah Agung RI.

This data paper documents and evaluates the `judicial-transparency-indonesia-2023` repository (https://github.com/bsdkijc-dev/judicial-transparency-indonesia-2023), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `judicial-transparency-indonesia-2023` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can FY 2023 Supreme Court financial reports be decomposed into six analytical tables with full provenance?
- **Secondary Objectives:** Extract, validate, and publish 20 structured CSVs and Python extraction scripts under CC-BY-4.0.

## 8. Materials and Methods
- **Repository Scope:** 40 tracked files across directories: `.github/`, `assets/`, `data/`, `metadata/`, `reconciliation/`, `reports/`, `scripts/`.
- **Primary Language & Tooling:** Python; dependencies declared in: none explicitly declared.
- **Methodological Approach:** Document extraction, Python tabular normalization, and reconciliation verification.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `judicial-transparency-indonesia-2023` repository organizes its components into modular directories (`.github/`, `assets/`, `data/`, `metadata/`, `reconciliation/`, `reports/`, `scripts/`). Key source modules include: `scripts/validate_dataset.py`.

## 10. Implementation
- **Implemented Codebase:** 1 Python files, 0 JavaScript/Google Apps Script files, and 0 Jupyter notebooks.
- **Structured Data Assets:** 20 CSV files. Sample verified schemas:
- `data/Capex_KDP_Projects/capex_kdp_projects_2023.csv` (36 rows, 8 columns): `Fiscal_Year, Grouping_Level, Unit_Code, Unit_Name, KDP_2023_IDR, KDP_2022_IDR, YoY_Change_IDR, Source_Table`
- `data/Capex_KDP_Projects/capex_reconciliation_2023.csv` (20 rows, 7 columns): `Fiscal_Year, Reconciliation_Category, Transaction_Code, Description, Amount_IDR, Source_Page, Notes`
- `data/Court_Escrows_Uang_Titipan/custodial_funds_by_type_2023.csv` (6 rows, 10 columns): `Fiscal_Year, Fund_Type, Dec_Opening_Balance, Dec_Receipts, Dec_Disbursements, Dec_Closing_Balance, Bank_Balance, Safe_Balance`
- `data/Court_Escrows_Uang_Titipan/custodial_funds_institutional_breakdown_2023.csv` (5 rows, 9 columns): `Fiscal_Year, Jurisdiction_Unit, Jan_Opening_Balance, Dec_Closing_Balance, Bank_Balance, Safe_Balance, Unaccounted_Variance, Share_of_Total_Pct`
- `data/Court_Escrows_Uang_Titipan/custodial_funds_monthly_2023.csv` (72 rows, 16 columns): `Fiscal_Year, Month_Num, Month_Name, Institutional_Unit, Fund_Scope, Opening_Balance, Opening_Correction, Receipts`
- **Version Control Evidence:** Recent commits include `838c41e CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 40 files audited as of 2026-12-03.
- **Automated Test Execution:** `No automated pytest suite is present in the repository.` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: 10.5281/zenodo.24420001; Kaggle DOIs: 10.34740/kaggle/ds/13384135.

## 13. Discussion
Baseline FY 2023 financial dataset with Zenodo DOI (10.5281/zenodo.24420001) and Kaggle DOI (10.34740/kaggle/ds/13384135). By coupling code, schemas, and documentation in a public Git repository, `judicial-transparency-indonesia-2023` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `judicial-transparency-indonesia-2023` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Single-year baseline; no automated pytest suite included.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `judicial-transparency-indonesia-2023` repository provides a concrete, verifiable contribution toward extract, validate, and publish 20 structured csvs and python extraction scripts under cc-by-4.0. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Data in Brief (Elsevier) / Scientific Data (Nature).

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/judicial-transparency-indonesia-2023) and, where linked, via Kaggle (10.34740/kaggle/ds/13384135).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/judicial-transparency-indonesia-2023 under license `CC-BY-4.0`.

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
- [mustafa2026_judicial_transparency_indonesia_2023] Mustafa, C. (2026). *Judicial Transparency Indonesia: FY 2023 Mahkamah Agung RI Financial Reconciliation*. Zenodo / GitHub. https://doi.org/10.5281/zenodo.24420001

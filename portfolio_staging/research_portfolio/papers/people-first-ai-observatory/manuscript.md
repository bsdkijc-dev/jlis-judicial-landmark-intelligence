# PEOPLE FIRST AI: Sub-Provincial Food Poverty and District Minimum Wage (UMK) Economic Justice Observatory Across 514 Indonesian Regions

**Paper ID:** `pfao-024` | **Category:** Empirical Research Paper | **Status:** Manuscript in Preparation

## 1. Title
PEOPLE FIRST AI: Sub-Provincial Food Poverty and District Minimum Wage (UMK) Economic Justice Observatory Across 514 Indonesian Regions

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This empirical research paper examines National poverty and wage statistics obscure sub-provincial disparities across Indonesia's 514 districts/municipalities. Grounded directly in the `people-first-ai-observatory` repository (35 files; primary language: HTML), we address the research question: What sub-provincial disparities emerge when 514 Kabupaten/Kota food poverty and 2026 district minimum wage (UMK) datasets are integrated? The implemented artifact comprises 2 Python modules, 0 JavaScript/Apps Script files, 16 structured CSV datasets, and 0 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 5 passed in 0.01s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Missing CITATION.cff and formal OSI license (NOASSERTION); relies on official regional statistical releases.) without extrapolating unverified empirical claims.

## 4. Keywords
Empirical Research Paper, Indonesian Judiciary, Judicial Open Data

## 5. Introduction
National poverty and wage statistics obscure sub-provincial disparities across Indonesia's 514 districts/municipalities. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Need for an open, interactive sub-provincial observatory integrating 2026 district UMK data with food poverty indicators.

This empirical research paper documents and evaluates the `people-first-ai-observatory` repository (https://github.com/bsdkijc-dev/people-first-ai-observatory), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `people-first-ai-observatory` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** What sub-provincial disparities emerge when 514 Kabupaten/Kota food poverty and 2026 district minimum wage (UMK) datasets are integrated?
- **Secondary Objectives:** Publish 16 verified CSVs, 2 PDF briefs, 5/5 passing pytest checks, and an interactive HTML drill-down UI (v2.1.0).

## 8. Materials and Methods
- **Repository Scope:** 35 tracked files across directories: `.github/`, `data/`, `docs/`, `kaggle/`, `scripts/`, `tests/`.
- **Primary Language & Tooling:** HTML; dependencies declared in: none explicitly declared.
- **Methodological Approach:** Sub-provincial empirical data integration, automated validation, and interactive web visualization.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `people-first-ai-observatory` repository organizes its components into modular directories (`.github/`, `data/`, `docs/`, `kaggle/`, `scripts/`, `tests/`). Key source modules include: `scripts/generate_early_warning_report.py`, `tests/test_observatory.py`.

## 10. Implementation
- **Implemented Codebase:** 2 Python files, 0 JavaScript/Google Apps Script files, and 0 Jupyter notebooks.
- **Structured Data Assets:** 16 CSV files. Sample verified schemas:
- `data/indonesia-514-kabupaten-kota-registry-2026.csv` (514 rows, 13 columns): `kemendagri_prov_code, province, kemendagri_regency_code, regency_name, regency_type, bapanas_het_zone, wage_floor_2026_idr, wage_granularity_flag`
- `data/indonesia-rice-affordability-index-2026.csv` (27 rows, 12 columns): `province, bapanas_het_zone, ump_2026_idr, poverty_rate_mar2026_pct, het_medium_idr_kg, het_premium_idr_kg, observed_rice_price_idr_kg, benchmark_price_idr_kg`
- `data/indonesia-rice-affordability-index-38prov-2026.csv` (38 rows, 13 columns): `poverty_rank_mar2026, province, bapanas_het_zone, ump_2026_idr, poverty_rate_mar2026_pct, het_medium_idr_kg, het_premium_idr_kg, observed_rice_price_idr_kg`
- `data/intervention-fiscal-costing-2027.csv` (4 rows, 7 columns): `intervention_code, description, target_units, unit_cost_idr, months_or_cycles, annual_fiscal_cost_idr, justice_level`
- `data/performance-indicators-scorecard-2026.csv` (7 rows, 5 columns): `indicator_tier, indicator_name, baseline_2026, target_2027_2045, verification_source`
- **Version Control Evidence:** Recent commits include `de7c89b Release v2.1.0: 113 Java & Banten District UMK 2026 integration`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 35 files audited as of 2026-12-03.
- **Automated Test Execution:** `5 passed in 0.01s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: None.

## 13. Discussion
514-Kabupaten/Kota registry and 113 Java & Banten District UMK 2026 integration with 5/5 passing tests. By coupling code, schemas, and documentation in a public Git repository, `people-first-ai-observatory` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `people-first-ai-observatory` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Missing CITATION.cff and formal OSI license (NOASSERTION); relies on official regional statistical releases.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `people-first-ai-observatory` repository provides a concrete, verifiable contribution toward publish 16 verified csvs, 2 pdf briefs, 5/5 passing pytest checks, and an interactive html drill-down ui (v2.1.0). Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to World Development / Bulletin of Indonesian Economic Studies.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/people-first-ai-observatory) and, where linked, via Kaggle (repository-local).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/people-first-ai-observatory under license `NOASSERTION`.

## 20. Funding Statement
No external commercial funding is claimed; research conducted independently by the author.

## 21. Conflict of Interest Statement
The author declares no competing financial interests.

## 22. Author Contributions
Cecep Mustafa conceived the research, developed the repository software/datasets, and authored the documentation.

## 23. References
- [schulz2018_1] Schulz, Stefan (2018). Faculty Opinions recommendation of The FAIR Guiding Principles for scientific data management and stewardship.. *Faculty Opinions – Post-Publication Peer Review of the Biomedical Literature*. https://doi.org/10.3410/f.726216348.793543848
- [ferraz2025_2] Ferraz, Leslie S (2025). Improving Access … Delivering Justice? Insights from Empirical Legal Research on (Rural) Access to Justice. *Global Reflections on Positionality in Rural Access to Justice Research*. https://doi.org/10.5040/9781509972852.ch-004
- [marsden2018_3] Marsden, Sarah; Buhler, Sarah (2018). LAWYER COMPETENCIES FOR ACCESS TO JUSTICE: TWO EMPIRICAL STUDIES. *Windsor Yearbook of Access to Justice*. https://doi.org/10.22329/wyaj.v34i2.5043
- [akbari2013_4] Akbari, Anugerah Rizki (2013). RUNTUHNYA INSTITUSI MAHKAMAH AGUNG (THE INDONESIAN SUPREME COURT: A STUDY OF INSTITUTIONAL COLLAPSE). *Indonesia Law Review*. https://doi.org/10.15742/ilrev.v3n3.70

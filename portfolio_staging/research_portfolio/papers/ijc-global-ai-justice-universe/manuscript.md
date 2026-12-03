# Mapping the Global AI and Justice Innovation Landscape: A Multi-Phase Benchmark and Taxonomic Corpus

**Paper ID:** `ijc-global-008` | **Category:** Computational Legal Research Paper | **Status:** Manuscript in Preparation

## 1. Title
Mapping the Global AI and Justice Innovation Landscape: A Multi-Phase Benchmark and Taxonomic Corpus

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This computational legal research paper examines Global judicial AI initiatives are dispersed across jurisdictions without a unified, machine-readable taxonomic benchmark. Grounded directly in the `ijc-global-ai-justice-universe` repository (245 files; primary language: Python), we address the research question: How can global AI and justice initiatives be systematically catalogued, normalized, and benchmarked across Phases 1-3? The implemented artifact comprises 38 Python modules, 0 JavaScript/Apps Script files, 47 structured CSV datasets, and 10 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: 1 failed, 20 passed in 8.76s We document the implemented architecture, data provenance, verified outputs, and explicit limitations (1 of 21 pytest tests failed in sandbox execution (requires inspection/fix before submission).) without extrapolating unverified empirical claims.

## 4. Keywords
Computational Legal Research Paper, Indonesian Judiciary, Judicial Open Data

## 5. Introduction
Global judicial AI initiatives are dispersed across jurisdictions without a unified, machine-readable taxonomic benchmark. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Need for an open, multi-phase computational corpus indexing global AI and justice innovations across standardized schemas.

This computational legal research paper documents and evaluates the `ijc-global-ai-justice-universe` repository (https://github.com/bsdkijc-dev/ijc-global-ai-justice-universe), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `ijc-global-ai-justice-universe` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can global AI and justice initiatives be systematically catalogued, normalized, and benchmarked across Phases 1-3?
- **Secondary Objectives:** Construct a reproducible multi-format corpus (CSV, JSON, Parquet) with automated validation tests.

## 8. Materials and Methods
- **Repository Scope:** 245 tracked files across directories: `.github/`, `architecture/`, `data/`, `docs/`, `notebooks/`, `reports/`, `schemas/`, `sources/`, `src/`, `tests/`.
- **Primary Language & Tooling:** Python; dependencies declared in: pyproject.toml.
- **Methodological Approach:** Taxonomic corpus engineering, Parquet/CSV normalization, and automated schema testing.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `ijc-global-ai-justice-universe` repository organizes its components into modular directories (`.github/`, `architecture/`, `data/`, `docs/`, `notebooks/`, `reports/`, `schemas/`, `sources/`, `src/`, `tests/`). Key source modules include: `sources/build_registry.py`, `src/evidence/jurisdiction_atlas.py`, `src/evidence/provenance.py`, `src/export/build_pages_portal.py`, `src/export/exporter.py`, `src/export/release_packager.py`, `src/generator/curate_portfolio.py`, `src/generator/program_generator.py`.

## 10. Implementation
- **Implemented Codebase:** 38 Python files, 0 JavaScript/Google Apps Script files, and 10 Jupyter notebooks.
- **Structured Data Assets:** 47 CSV files. Sample verified schemas:
- `data/curated/jurisdiction_atlas_46.csv` (46 rows, 13 columns): `jurisdiction_code, jurisdiction_name, region_archetype, legal_system_family, source_ids, verification_status, evidence_label, has_hallucination_cases`
- `data/curated/multilingual_glossary_50.csv` (50 rows, 6 columns): `term_id, en, id_ms, es, fr, ar`
- `data/curated/pillar_coverage_30.csv` (30 rows, 5 columns): `pillar_id, pillar_title, programs_10k_count, mean_quality_score, high_risk_or_prohibited_pct`
- `data/curated/programs_curated_1000.csv` (1000 rows, 26 columns): `program_id, title, epistemic_label, verification_status, maturity_state, human_rights_risk_tier, quality_score, originality_score`
- `data/curated/top10_pilot_prototypes.csv` (10 rows, 26 columns): `program_id, title, epistemic_label, verification_status, maturity_state, human_rights_risk_tier, quality_score, originality_score`
- **Version Control Evidence:** Recent commits include `9bfa1cc CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 245 files audited as of 2026-12-03.
- **Automated Test Execution:** `1 failed, 20 passed in 8.76s` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/ds/13686570.

## 13. Discussion
38 Python scripts, 47 CSVs, 14 Parquet files, 10 notebooks, 16 test files (20 passed, 1 failed in sandbox), and Kaggle DOI (10.34740/kaggle/ds/13686570). By coupling code, schemas, and documentation in a public Git repository, `ijc-global-ai-justice-universe` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `ijc-global-ai-justice-universe` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
1 of 21 pytest tests failed in sandbox execution (requires inspection/fix before submission).

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `ijc-global-ai-justice-universe` repository provides a concrete, verifiable contribution toward construct a reproducible multi-format corpus (csv, json, parquet) with automated validation tests. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Artificial Intelligence and Law (Springer) / Data & Policy (Cambridge).

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/ijc-global-ai-justice-universe) and, where linked, via Kaggle (10.34740/kaggle/ds/13686570).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/ijc-global-ai-justice-universe under license `MIT`.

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

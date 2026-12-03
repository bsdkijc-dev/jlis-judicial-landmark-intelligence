# JDCL: A Reproducible, Zero-Cost Benchmark and Fairness Evaluation Lab for the Justice for the Last Mile Challenge 2027

**Paper ID:** `jdcl-025` | **Category:** Software Paper | **Status:** Manuscript in Preparation

## 1. Title
JDCL: A Reproducible, Zero-Cost Benchmark and Fairness Evaluation Lab for the Justice for the Last Mile Challenge 2027

## 2. Authors and Affiliations
**Cecep Mustafa, Ph.D.**  
Judicial Policy Analyst & Legal Researcher; Indonesian Judicial College (IJC) / Independent Research Portfolio  
ORCID: [0000-0003-0037-497X](https://orcid.org/0000-0003-0037-497X)

## 3. Abstract
This software paper examines Legal AI benchmarks often require costly cloud GPUs and lack built-in fairness checks for underserved populations. Grounded directly in the `jdcl` repository (111 files; primary language: Python), we address the research question: How can a deterministic, zero-cost Python competition lab evaluate accuracy and fairness across Challenges 01-03? The implemented artifact comprises 45 Python modules, 0 JavaScript/Apps Script files, 6 structured CSV datasets, and 9 Jupyter notebooks. Technical verification in a clean sandbox environment recorded: ============================== 17 passed in 0.69s ============================== We document the implemented architecture, data provenance, verified outputs, and explicit limitations (Missing LICENSE file on GitHub; benchmarks use deterministic synthetic datasets rather than live court records.) without extrapolating unverified empirical claims.

## 4. Keywords
access-to-justice, benchmark, fairness, github-actions, open-source-competition, python

## 5. Introduction
Legal AI benchmarks often require costly cloud GPUs and lack built-in fairness checks for underserved populations. Within the Indonesian judicial reform and legal-informatics ecosystem, addressing this challenge requires transparent, reproducible, and auditable research infrastructure. Lack of a zero-cost, deterministic Python benchmark lab with integrated fairness auditing for access-to-justice challenges.

This software paper documents and evaluates the `jdcl` repository (https://github.com/bsdkijc-dev/jdcl), establishing a direct, verifiable link between the research question, implemented codebase/datasets, and reproducible outputs.

## 6. Background and Related Work
Prior scholarship on legal artificial intelligence, judicial transparency, and empirical access to justice underscores the necessity of ontology-grounded reasoning, standardized metadata, and FAIR data stewardship. Recent work highlights both the promise of retrieval-augmented generation and knowledge graphs for legal corpora and the persistent governance risks of unverified outputs. Building on software citation principles and FAIR data governance standards, this study positions `jdcl` within the broader Indonesian judicial open-data and legal-AI research portfolio.

## 7. Research Questions
- **Primary Research Question:** How can a deterministic, zero-cost Python competition lab evaluate accuracy and fairness across Challenges 01-03?
- **Secondary Objectives:** Implement 45 Python modules, 15 test files, 9 notebooks, and deterministic synthetic benchmarks.

## 8. Materials and Methods
- **Repository Scope:** 111 tracked files across directories: `.github/`, `app/`, `assets/`, `challenges/`, `config/`, `data/`, `docs/`, `kaggle/`, `notebooks/`, `reports/`.
- **Primary Language & Tooling:** Python; dependencies declared in: requirements.txt, pyproject.toml.
- **Methodological Approach:** Benchmark software engineering, deterministic synthetic data generation, and fairness metric testing.
- **Integrity Controls:** All claims in this manuscript are strictly bounded to verified repository artifacts, commit history, and observed sandbox test execution. Proposed future extensions are explicitly separated from implemented functionality.

## 9. System Architecture or Research Framework
The `jdcl` repository organizes its components into modular directories (`.github/`, `app/`, `assets/`, `challenges/`, `config/`, `data/`, `docs/`, `kaggle/`, `notebooks/`, `reports/`). Key source modules include: `app/dashboard.py`, `challenges/01-legal-ai/baseline/evaluate_citations.py`, `challenges/01-legal-ai/baseline/run_baseline.py`, `challenges/01-legal-ai/scripts/generate_legal_ai_benchmark.py`, `challenges/01-legal-ai/tests/test_legal_ai_scaffold.py`, `challenges/01-legal-ai/tests/test_week2_benchmark.py`, `challenges/02-umkm-justice/baseline/run_umkm_analysis.py`, `challenges/02-umkm-justice/baseline/umkm_baseline.py`.

## 10. Implementation
- **Implemented Codebase:** 45 Python files, 0 JavaScript/Google Apps Script files, and 9 Jupyter notebooks.
- **Structured Data Assets:** 6 CSV files. Sample verified schemas:
- `challenges/01-legal-ai/kaggle/data/benchmark_queries.csv` (1000 rows, 4 columns): `query_id, question, query_category, seed_tag`
- `challenges/01-legal-ai/kaggle/data/corpus_perma.csv` (12 rows, 8 columns): `doc_id, doc_type, year, number, title, subject_cluster, verification_status, dataset_tag`
- `challenges/01-legal-ai/kaggle/data/ground_truth.csv` (1000 rows, 3 columns): `query_id, expected_doc_id, is_trap`
- `challenges/02-umkm-justice/kaggle/data/umkm_justice_pilot.csv` (60 rows, 8 columns): `district_id, province_code, province_name, umkm_count, survival_rate_pct, avg_dispute_days, procedural_clarity_score, dataset_tag`
- `challenges/03-open-metadata/kaggle/data/satker_registry_sample.csv` (80 rows, 7 columns): `satker_id, court_name, branch, province_code, dipa_code, verification_status, dataset_tag`
- **Version Control Evidence:** Recent commits include `efd9f16 CITATION.cff: Cecep Mustafa with ORCID, add DOIs`.

## 11. Experimental Design or Data Collection
Data collection and validation procedures follow the repository's documented pipeline. Where external web sources (such as `putusan3.mahkamahagung.go.id`) impose automated WAF restrictions (HTTP 403), automated scraping is halted in favor of synthetic pilot validation or formal institutional releases, preserving strict provenance separation.

## 12. Results
- **Verified Artifact Inventory:** 111 files audited as of 2026-12-03.
- **Automated Test Execution:** `============================== 17 passed in 0.69s ==============================` (executed in an isolated Python 3 sandbox without fabricating or altering test outcomes).
- **Persistent Identifiers:** Zenodo DOIs: None; Kaggle DOIs: 10.34740/kaggle/ds/13626072, 10.34740/kaggle/dsv/22717577, 10.34740/kaggle/dsv/22717582.

## 13. Discussion
17/17 passing pytest tests verified in sandbox, deterministic synthetic datasets, and Kaggle DOIs. By coupling code, schemas, and documentation in a public Git repository, `jdcl` advances reproducibility in judicial policy and legal informatics. However, distinguishing between implemented MVP/pilot functionality and full-scale empirical validation remains essential for scholarly rigor.

## 14. Implications for Judicial Policy and Practice
For judicial policymakers, court administrators, and legal technologists, `jdcl` demonstrates how open-source workflows and auditable data pipelines can strengthen institutional accountability, legal literacy, and evidence-based reform in Indonesia.

## 15. Limitations
Missing LICENSE file on GitHub; benchmarks use deterministic synthetic datasets rather than live court records.

## 16. Ethical and Legal Considerations
This research adheres to strict data hygiene and privacy principles: no non-public judicial case files or personally identifiable information (PII) of judges, litigants, or court staff are published. Where source portals enforce access controls, automated collection is suspended in compliance with source governance.

## 17. Conclusion
The `jdcl` repository provides a concrete, verifiable contribution toward implement 45 python modules, 15 test files, 9 notebooks, and deterministic synthetic benchmarks. Further peer review, licensing/metadata completion where noted, and targeted empirical expansion will prepare this work for formal submission to Journal of Open Source Software (JOSS) / ACM JCSS.

## 18. Data Availability Statement
Structured datasets and schemas are available in the repository (https://github.com/bsdkijc-dev/jdcl) and, where linked, via Kaggle (10.34740/kaggle/ds/13626072, 10.34740/kaggle/dsv/22717577, 10.34740/kaggle/dsv/22717582).

## 19. Code Availability Statement
Source code is publicly accessible at https://github.com/bsdkijc-dev/jdcl under license `Unspecified (human review required)`.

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

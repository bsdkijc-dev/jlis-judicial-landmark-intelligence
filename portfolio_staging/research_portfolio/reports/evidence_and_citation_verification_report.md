# Evidence and Citation Verification Report

- **Audit Scope:** All 29 public repositories under `https://github.com/bsdkijc-dev` cloned and inspected on 2026-12-03.
- **Zero-Fabrication Compliance:** Every file count, CSV schema, test result, and DOI in the 27 manuscript packages is derived from local repository clones, live sandbox `pytest` execution, `CITATION.cff` records, and Crossref API queries.
- **Bibliographic Verification:** All external academic references in `references.bib` were retrieved and verified against the Crossref REST API (`https://api.crossref.org/works`) with exact DOIs, authors, years, and venues.
- **Internal Identifier Verification:** Zenodo DOIs (`10.5281/zenodo.*`) and Kaggle DOIs (`10.34740/kaggle/*`) were extracted verbatim from each repository's `CITATION.cff`. Repositories lacking `CITATION.cff` (`jpais-ijc`, `jpais-ijc-judicial-transparency`, `cecep-mustafa-website`) have `doi: null` in `metadata.yaml`.

# Research-to-Journal Automation Workflow

## Scripts
1. `audit_repositories.py` — Queries GitHub API for `bsdkijc-dev` and updates inventory metrics.
2. `generate_publications_yml.py` — Rebuilds `_data/publications.yml` from `papers/*/metadata.yaml`.
3. `validate_links_and_metadata.py` — Checks schema completeness, null DOI integrity, and URL formatting.

## Mandatory Human-Approval Gates
Automated scripts **must never** execute without explicit owner approval:
- Marking `manuscript_status` as `Submitted`, `Accepted`, or `Published`
- Registering new DOIs (Zenodo / Crossref)
- Submitting manuscripts or paying APCs/submission fees
- Publishing sensitive or non-public datasets

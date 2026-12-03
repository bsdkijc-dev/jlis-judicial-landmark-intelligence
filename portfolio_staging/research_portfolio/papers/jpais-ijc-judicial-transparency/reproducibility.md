# Reproducibility Package: `jpais-ijc-judicial-transparency`

- **Repository:** https://github.com/bsdkijc-dev/jpais-ijc-judicial-transparency
- **Verification Date:** 2026-12-03
- **Dependency Files Detected:** requirements.txt, pyproject.toml

## Reproduction Steps
```bash
git clone https://github.com/bsdkijc-dev/jpais-ijc-judicial-transparency.git
cd jpais-ijc-judicial-transparency
python3 -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt
python3 -m pytest -q
```

## Observed Sandbox Execution Result
- **Test Runner Output:** `54 passed in 0.60s`
- **Notes:** Missing CITATION.cff and LICENSE; currently scoped to MVP validation without live production court API feeds.

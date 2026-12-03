# Reproducibility Package: `indonesia-labour-justice-observatory`

- **Repository:** https://github.com/bsdkijc-dev/indonesia-labour-justice-observatory
- **Verification Date:** 2026-12-03
- **Dependency Files Detected:** requirements.txt

## Reproduction Steps
```bash
git clone https://github.com/bsdkijc-dev/indonesia-labour-justice-observatory.git
cd indonesia-labour-justice-observatory
python3 -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt
python3 -m pytest -q
```

## Observed Sandbox Execution Result
- **Test Runner Output:** `5 passed in 1.01s`
- **Notes:** Currently operates on synthetic pilot data only due to HTTP 403 WAF on putusan3.mahkamahagung.go.id; no real PHI empirical findings yet.

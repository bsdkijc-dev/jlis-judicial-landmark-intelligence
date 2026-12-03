# Reproducibility Package: `indonesia-open-justice-observatory`

- **Repository:** https://github.com/bsdkijc-dev/indonesia-open-justice-observatory
- **Verification Date:** 2026-12-03
- **Dependency Files Detected:** requirements.txt

## Reproduction Steps
```bash
git clone https://github.com/bsdkijc-dev/indonesia-open-justice-observatory.git
cd indonesia-open-justice-observatory
python3 -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt
python3 -m pytest -q
```

## Observed Sandbox Execution Result
- **Test Runner Output:** `5 passed, 1 warning in 0.45s`
- **Notes:** License flagged as NOASSERTION on GitHub; Landmark Decisions coverage is at pilot stage.

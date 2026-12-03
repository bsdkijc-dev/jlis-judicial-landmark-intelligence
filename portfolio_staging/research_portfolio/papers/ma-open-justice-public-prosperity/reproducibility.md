# Reproducibility Package: `ma-open-justice-public-prosperity`

- **Repository:** https://github.com/bsdkijc-dev/ma-open-justice-public-prosperity
- **Verification Date:** 2026-12-03
- **Dependency Files Detected:** requirements.txt

## Reproduction Steps
```bash
git clone https://github.com/bsdkijc-dev/ma-open-justice-public-prosperity.git
cd ma-open-justice-public-prosperity
python3 -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt
python3 -m pytest -q
```

## Observed Sandbox Execution Result
- **Test Runner Output:** `9 passed in 0.28s`
- **Notes:** License recorded as NOASSERTION; integration relies on upstream observatory data stability.

# Reproducibility Package: `jdcl`

- **Repository:** https://github.com/bsdkijc-dev/jdcl
- **Verification Date:** 2026-12-03
- **Dependency Files Detected:** requirements.txt, pyproject.toml

## Reproduction Steps
```bash
git clone https://github.com/bsdkijc-dev/jdcl.git
cd jdcl
python3 -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt
python3 -m pytest -q
```

## Observed Sandbox Execution Result
- **Test Runner Output:** `============================== 17 passed in 0.69s ==============================`
- **Notes:** Missing LICENSE file on GitHub; benchmarks use deterministic synthetic datasets rather than live court records.

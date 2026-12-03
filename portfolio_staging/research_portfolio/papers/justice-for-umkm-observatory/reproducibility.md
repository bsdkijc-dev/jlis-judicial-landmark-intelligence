# Reproducibility Package: `justice-for-umkm-observatory`

- **Repository:** https://github.com/bsdkijc-dev/justice-for-umkm-observatory
- **Verification Date:** 2026-12-03
- **Dependency Files Detected:** None detected

## Reproduction Steps
```bash
git clone https://github.com/bsdkijc-dev/justice-for-umkm-observatory.git
cd justice-for-umkm-observatory
python3 -m pytest -q
```

## Observed Sandbox Execution Result
- **Test Runner Output:** `9 passed in 1.84s`
- **Notes:** Relies on macro/regional proxy indicators rather than firm-level longitudinal court docket linkage.

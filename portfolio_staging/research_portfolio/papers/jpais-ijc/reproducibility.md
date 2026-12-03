# Reproducibility Package: `jpais-ijc`

- **Repository:** https://github.com/bsdkijc-dev/jpais-ijc
- **Verification Date:** 2026-12-03
- **Dependency Files Detected:** 08-ai-evaluation/requirements.txt, 08-ai-evaluation/pyproject.toml, 06-legal-knowledge-graph/requirements.txt, 06-legal-knowledge-graph/docker/docker-compose.yml, 06-legal-knowledge-graph/docker/Dockerfile, 05-case-classification/requirements.txt, 05-case-classification/pyproject.toml

## Reproduction Steps
```bash
git clone https://github.com/bsdkijc-dev/jpais-ijc.git
cd jpais-ijc
python3 -m pytest -q
```

## Observed Sandbox Execution Result
- **Test Runner Output:** `14 errors in 0.32s`
- **Notes:** Missing CITATION.cff and LICENSE file; 14 pytest collection errors in sandbox without module-specific virtual environments.

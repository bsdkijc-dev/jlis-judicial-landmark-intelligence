# Reproducibility Package: `JPAIS`

- **Repository:** https://github.com/bsdkijc-dev/JPAIS
- **Verification Date:** 2026-12-03
- **Dependency Files Detected:** requirements.txt, docker-compose.yml, research-workstreams/brin-contempt-of-court-2026/requirements.txt, research-workstreams/brin-contempt-of-court-2026/pyproject.toml, docker/qdrant/docker-compose.yml, docker/neo4j/docker-compose.yml

## Reproduction Steps
```bash
git clone https://github.com/bsdkijc-dev/JPAIS.git
cd JPAIS
python3 -m venv .venv && source .venv/bin/activate && pip install -r requirements.txt
python3 -m pytest -q
```

## Observed Sandbox Execution Result
- **Test Runner Output:** `5 errors in 1.31s`
- **Notes:** 5 pytest collection errors in sandbox due to optional external service/package dependencies; requires live Neo4j/Qdrant/Ollama instances for end-to-end inference benchmarks.

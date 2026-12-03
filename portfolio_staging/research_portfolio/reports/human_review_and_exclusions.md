# Manuscripts Requiring Human Review & Excluded Repositories

## Excluded Repositories (2)
1. **`cecep-mustafa-website`** — Excluded (Jekyll personal academic website infrastructure; serves as the target publication portal rather than an original research paper).
2. **`bsdkijc-dev`** — Excluded (GitHub profile README and Pages portfolio index; serves as the top-level research portal).

## Manuscripts Requiring Priority Human Review
1. **Missing `LICENSE` or `NOASSERTION`:** `jpais-ijc`, `jpais-ijc-judicial-transparency`, `judiciary-policy-briefs`, `jdcl`, `people-first-ai-observatory`, `indonesia-open-justice-observatory`, `indonesia-labour-justice-observatory`, `indonesia-judicial-regulatory-impact-observatory`, `justice-for-rural-communities-observatory`, `ma-open-justice-public-prosperity`, `japan-judicial-knowledge-audio-series`.
2. **Missing `CITATION.cff`:** `jpais-ijc`, `jpais-ijc-judicial-transparency` (templates generated in `automation/citation_templates/`).
3. **Sandbox Test Failures/Errors Requiring Environment Setup:** `ijc-global-ai-justice-universe` (1 failed, 20 passed), `JPAIS` (5 collection errors without full Docker/Ollama stack), `jpais-ijc` (14 collection errors without module-specific venvs).
4. **Technical Reports Flagged for Further Empirical/Code Work:** `legal-ai-platform` (48/100), `jpais-opai` (52/100), `justice-for-the-last-mile` (42/100).
5. **Synthetic-Only Pilot Data:** `indonesia-labour-justice-observatory` (halted real scraping due to `putusan3.mahkamahagung.go.id` HTTP 403 WAF; runs on synthetic pilot data).

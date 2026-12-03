import glob, yaml

req_keys = ["paper_id", "repository_name", "repository_url", "title", "authors", "year",
            "paper_type", "keywords", "abstract", "manuscript_status", "journal_target",
            "doi", "publication_url", "code_url", "dataset_url", "last_verified"]
errors = 0
for path in sorted(glob.glob("papers/*/metadata.yaml")):
    with open(path, encoding="utf-8") as f:
        m = yaml.safe_load(f)
    for k in req_keys:
        if k not in m:
            print(f"MISSING KEY {k} in {path}")
            errors += 1
    if m.get("manuscript_status") in ("Submitted", "Accepted", "Published") and not m.get("publication_url"):
        print(f"UNVERIFIED PUBLICATION STATUS in {path}")
        errors += 1
print(f"Validation complete: {errors} errors.")

import glob, yaml, os

pubs = []
for path in sorted(glob.glob("papers/*/metadata.yaml")):
    with open(path, encoding="utf-8") as f:
        m = yaml.safe_load(f)
    pubs.append({
        "id": m["paper_id"],
        "repository": m["repository_name"],
        "title": m["title"],
        "authors": m["authors"],
        "year": m["year"],
        "type": m["paper_type"],
        "status": m["manuscript_status"],
        "venue": m["journal_target"],
        "doi": m["doi"],
        "abstract": m["abstract"],
        "paper_url": m["publication_url"],
        "code_url": m["code_url"],
        "dataset_url": m["dataset_url"],
        "keywords": m["keywords"],
    })

os.makedirs("_data", exist_ok=True)
with open("_data/publications.yml", "w", encoding="utf-8") as f:
    yaml.safe_dump(pubs, f, sort_keys=False, allow_unicode=True)
print(f"Updated _data/publications.yml with {len(pubs)} records.")

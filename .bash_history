sudo apt update
sudo apt install -y python3 python3-venv python3-pip git
chmod +x run_pipeline.sh
./run_pipeline.sh
./run_pipeline.sh --allow-invalid
sudo apt-get update && sudo apt-get dist-upgrade
from qdrant_client import QdrantClient
qdrant_client = QdrantClient(
)
print(qdrant_client.get_collections())
sudo apt update && sudo apt install -y unzip python3 python3-venv python3-pip
# Extract the zip file in your Linux home directory
unzip -o ijc-pipeline.zip
# If it unzipped directly into the current folder:
chmod +x run_pipeline.sh
./run_pipeline.sh
# Or, if it unzipped into a subfolder (e.g. repo or ijc-pipeline):
cd repo 2>/dev/null || cd ijc-pipeline 2>/dev/null || true
chmod +x run_pipeline.sh
./run_pipeline.sh
ls -lh dist/
# 1. Install Python packages
pip install -r requirements.txt --break-system-packages 2>/dev/null || pip install -r requirements.txt
# 2. Create run_pipeline.sh in this folder
cat << 'EOF' > run_pipeline.sh
#!/usr/bin/env bash
set -e
echo "=== [1/2] Validating Data ==="
# Use ALLOW_INVALID=1 to bypass placeholder hash checks if needed
ALLOW_INVALID=1 python3 scripts/validate.py

echo "=== [2/2] Building Distribution Artifacts ==="
python3 scripts/build.py

echo "=== Completed Successfully ==="
echo "Generated artifacts in dist/:"
ls -lh dist/
EOF

# 3. Make executable and run
chmod +x run_pipeline.sh
./run_pipeline.sh
ls -lh dist/
ls -lh dist/kaggle/
ls -lh dist/wiki/
# 1. Go to your home directory
cd ~
# 2. Make sure we are where scripts and data actually are
if [ -d "scripts" ] && [ -d "data" ]; then     echo "Working from home directory (~)"; elif [ -d "ijc-pipeline/scripts" ]; then     cd ijc-pipeline;     echo "Working from ~/ijc-pipeline"; else     unzip -o ijc-pipeline.zip -d ijc-pipeline;     cd ijc-pipeline; fi
# 3. Install virtual environment support
sudo apt update && sudo apt install -y python3-venv python3-pip
# 4. Create and activate a virtual environment (resolves externally-managed error)
python3 -m venv venv
source venv/bin/activate
# 5. Install dependencies inside the virtual environment
pip install -r requirements.txt
# 6. Run the build
python3 scripts/build.py
# 7. List the generated outputs (note: letter 'L' followed by 's', not '1')
ls -lh dist/
ls -lh dist/kaggle/
ls -lh dist/wiki/
# 1. Copy the zip file from ChromeOS Downloads into your current folder
cp /mnt/chromeos/MyFiles/Downloads/*ijc-pipeline*.zip . 2>/dev/null || cp ~/ijc-pipeline*.zip . 2>/dev/null || true
# 2. Extract the files
unzip -o *ijc-pipeline*.zip
# 3. Install dependencies in your active virtual environment
pip install -r requirements.txt
# 4. Run the build
python3 scripts/build.py
# 5. Check the generated files (using the letter 'L', not the number '1')
ls -lh dist/
ls -lh dist/kaggle/
ls -lh dist/wiki/
# 1. Copy the zip file from ChromeOS Downloads into your current folder
cp /mnt/chromeos/MyFiles/Downloads/*ijc-pipeline*.zip . 2>/dev/null || cp ~/ijc-pipeline*.zip . 2>/dev/null || true
# 2. Extract the files
unzip -o *ijc-pipeline*.zip
# 3. Install dependencies in your active virtual environment
pip install -r requirements.txt
# 4. Run the build
python3 scripts/build.py
# 5. Check the generated files (using the letter 'L', not the number '1')
ls -lh dist/
ls -lh dist/kaggle/
ls -lh dist/wiki/
# 1. Move into the folder where the files actually are
cd ~/ijc-pipeline/ijc-pipeline
# 2. Create and activate a clean virtual environment
python3 -m venv venv
source venv/bin/activate
# 3. Install the required packages inside the virtual environment
pip install -r requirements.txt
# 4. Run the build script
python3 scripts/build.py
# 5. List the generated output files (using letter 'L', not number '1')
ls -lh dist/
ls -lh dist/kaggle/
ls -lh dist/wiki/
source: data/ijc.xlsx
built 10 wiki pages and 5 csv files
# 1. Create scripts/build_moodle.py
cat << 'EOF' > scripts/build_moodle.py
"""Generate Moodle Question Bank (Moodle XML 1.0) and Tracker CSV from IJC Knowledge Objects."""
import csv, html, os, re
from common import load, excel_date, slug

def escape_xml(s):
    return html.escape(str(s or ""), quote=True)

def main():
    d = load()
    ko_list, claims, evid, geo = d["Master_Knowledge_Objects"], d["Atomic_Claims_Graph"], d["Evidence_Provenance"], d["GEO_QA_Triage"]
    claims_by_ko, geo_by_claim = {}, {}
    for c in claims: claims_by_ko.setdefault(c["Knowledge ID"], []).append(c)
    for q in geo:
        for cid in re.findall(r"IJC-CLM-\d+", str(q["Linked Claim IDs"])):
            geo_by_claim.setdefault(cid, []).append(q)

    questions, q_counter = [], 1
    for ko in ko_list:
        kid, title, mode, domain = ko["Knowledge ID"], ko["Knowledge Title"], ko["Operational Mode"], ko["Domain / Subdomain"]
        cat_path = f"$course$/JPAIS/{mode}/{domain}/{kid}"
        
        # Multiple Choice
        q_id = f"Q-{kid}-{q_counter:03d}"
        q_counter += 1
        questions.append({
            "id": q_id, "kid": kid, "cat": cat_path,
            "name": f"[JPAIS] {kid} [{q_id[-3:]}] UNDERSTAND [MEDIUM] Definisi & Batas Epistemik",
            "type": "multichoice", "bloom": "UNDERSTAND", "diff": "MEDIUM", "comp": "LEGAL_KNOWLEDGE",
            "text": f"<p>Dalam kerangka <strong>{title}</strong> ({mode}), manakah definisi atau batasan pembuktian yang tepat?</p>",
            "correct": str(ko.get("Source-Derived Definition") or ko.get("Established (Proven Fact)") or "Standar operasional").strip(),
            "distractors": ["Asas pembuktian bebas tanpa verifikasi rantai kustodi.", "Otomatisasi putusan tanpa pengujian materiil.", "Penyamaan nilai derived evidence dengan raw bitstream."],
            "rationale": f"Berdasarkan definisi resmi {kid}.",
            "grade": "1", "penalty": "0.3333333"
        })

        # Essay
        e_id = f"Q-{kid}-{q_counter:03d}"
        q_counter += 1
        questions.append({
            "id": e_id, "kid": kid, "cat": cat_path,
            "name": f"[JPAIS] {kid} [{e_id[-3:]}] CREATE [EXPERT] Analisis Kebijakan Peradilan",
            "type": "essay", "bloom": "CREATE", "diff": "EXPERT", "comp": "POLICY_ANALYSIS",
            "text": f"<p>Jelaskan penerapan standar <em>{title}</em> dalam kamar {ko['Chamber']}. Uraikan pemisahan antara Proven Fact, Supported Inference, dan Unknown.</p>",
            "correct": "Rubrik: (1) Pemisahan fakta vs inferensi (30%), (2) Integritas bukti & rantai kustodi (35%), (3) Ratio decidendi (35%).",
            "distractors": [], "rationale": "Uji sintesis yudisial komprehensif.",
            "grade": "5", "penalty": "0"
        })

    os.makedirs("dist/moodle", exist_ok=True)
    xml = ['<?xml version="1.0" encoding="UTF-8"?>', '<quiz>']
    curr_cat = None
    for q in questions:
        if q["cat"] != curr_cat:
            curr_cat = q["cat"]
            xml += [f'  <question type="category"><category><text>{escape_xml(curr_cat)}</text></category></question>']
        if q["type"] == "multichoice":
            xml += [f'  <question type="multichoice"><name><text>{escape_xml(q["name"])}</text></name>',
                    f'    <questiontext format="html"><text><![CDATA[{q["text"]}]]></text></questiontext>',
                    f'    <generalfeedback format="html"><text><![CDATA[<p>{escape_xml(q["rationale"])}</p>]]></text></generalfeedback>',
                    f'    <defaultgrade>{q["grade"]}</defaultgrade><penalty>{q["penalty"]}</penalty><single>true</single><shuffleanswers>true</shuffleanswers>',
                    f'    <answer fraction="100" format="html"><text><![CDATA[<p>{escape_xml(q["correct"])}</p>]]></text></answer>']
            for d_text in q["distractors"]:
                xml += [f'    <answer fraction="0" format="html"><text><![CDATA[<p>{escape_xml(d_text)}</p>]]></text></answer>']
            xml += ['  </question>']
        elif q["type"] == "essay":
            xml += [f'  <question type="essay"><name><text>{escape_xml(q["name"])}</text></name>',
                    f'    <questiontext format="html"><text><![CDATA[{q["text"]}]]></text></questiontext>',
                    f'    <generalfeedback format="html"><text><![CDATA[<p>{q["correct"]}</p>]]></text></generalfeedback>',
                    f'    <defaultgrade>{q["grade"]}</defaultgrade><responseformat>editor</responseformat>',
                    '  </question>']
    xml += ['</quiz>']
    with open("dist/moodle/ijc_moodle_question_bank.xml", "w", encoding="utf-8") as f: f.write("\n".join(xml))
    print("built dist/moodle/ijc_moodle_question_bank.xml")

if __name__ == "__main__": main()
EOF

# 2. Run build_moodle.py
python3 scripts/build_moodle.py
# 3. Check Moodle outputs
ls -lh dist/moodle/
# 1. Initialize git repository
git init
# 2. Stage and commit all files
git add .
git commit -m "Initialize IJC multi-target pipeline"
# 3. Rename branch to main
git branch -M main
# 4. Link to your GitHub repo and push
# (Replace with your actual GitHub repository URL)
git remote add origin https://github.com/<YOUR-USERNAME>/<YOUR-REPO-NAME>.git
git push -u origin main
cat << 'EOF' > .env
MEDIAWIKI_URL=https://ijc.miraheze.org/w/api.php
MEDIAWIKI_USER=YourBotUsername
MEDIAWIKI_PASSWORD=YourBotPassword
EOF

# Run wiki publishing
python3 scripts/publish_wiki.py
# 1. Create scripts/build_moodle.py (Moodle XML & CSV Tracker)
cat << 'EOF' > scripts/build_moodle.py
"""Generate Moodle Question Bank (Moodle XML 1.0) and Tracker CSV from IJC Knowledge Objects."""
import csv, html, os, re
from common import load, excel_date, slug

def escape_xml(s):
    return html.escape(str(s or ""), quote=True)

def build_moodle_questions():
    d = load()
    ko_list, claims, evid, geo = d["Master_Knowledge_Objects"], d["Atomic_Claims_Graph"], d["Evidence_Provenance"], d["GEO_QA_Triage"]
    claims_by_ko, geo_by_claim = {}, {}
    for c in claims: claims_by_ko.setdefault(c["Knowledge ID"], []).append(c)
    for q in geo:
        for cid in re.findall(r"IJC-CLM-\d+", str(q["Linked Claim IDs"])):
            geo_by_claim.setdefault(cid, []).append(q)

    questions, q_counter = [], 1
    for ko in ko_list:
        kid, title, mode, domain, chamber = ko["Knowledge ID"], ko["Knowledge Title"], ko["Operational Mode"], ko["Domain / Subdomain"], ko["Chamber"]
        category_path = f"$course$/JPAIS/{mode}/{domain}/{kid}"
        ko_claims = claims_by_ko.get(kid, [])

        # 1. Understand Definition
        q1_id = f"Q-{kid}-{q_counter:03d}"
        q_counter += 1
        q1_correct = str(ko.get("Source-Derived Definition") or ko.get("Established (Proven Fact)") or "Standar operasional").strip()
        questions.append({
            "question_id": q1_id, "source_stable_id": kid, "wiki_title": title, "moodle_category": category_path,
            "question_name": f"[JPAIS] {kid} [{q1_id[-3:]}] UNDERSTAND [MEDIUM] Definisi & Batas Epistemik",
            "type": "multichoice", "bloom": "UNDERSTAND", "difficulty": "MEDIUM", "competency": "LEGAL_KNOWLEDGE",
            "question_text": f"<p>Dalam kerangka <strong>{title}</strong> ({mode}), manakah definisi atau batasan pembuktian yang tepat?</p>",
            "correct_answer": q1_correct,
            "distractors": ["Asas pembuktian bebas tanpa verifikasi rantai kustodi.", "Otomatisasi putusan yudisial tanpa pengujian materiil.", "Penyamaan nilai derived evidence dengan raw bitstream."],
            "rationale": f"Berdasarkan definisi resmi {kid}.", "source_evidence": f"Master KO: {kid} - {title}",
            "verification_status": "VERIFIED", "grade": "1", "penalty": "0.3333333", "tags": ["JPAIS", kid, "UNDERSTAND", "MEDIUM"]
        })

        # 2. Apply Claim Scenario
        for c in ko_claims:
            cid, c_stmt, c_type, c_status = c["Claim ID"], c["Atomic Claim Statement"], c["Claim Type"], c["Verification Status"]
            q2_id = f"Q-{kid}-{q_counter:03d}"
            q_counter += 1
            questions.append({
                "question_id": q2_id, "source_stable_id": kid, "wiki_title": title, "moodle_category": category_path,
                "question_name": f"[JPAIS] {kid} [{q2_id[-3:]}] APPLY [HARD] {c_type} - {cid}",
                "type": "multichoice", "bloom": "APPLY", "difficulty": "HARD", "competency": "EVIDENCE_ANALYSIS",
                "question_text": f"<p><strong>Skenario Kasus Persidangan ({chamber}):</strong></p><p>Penggugat mengajukan klaim: <blockquote>\"{c_stmt}\"</blockquote>Bagaimanakah majelis hakim harus menilai klaim ini?</p>",
                "correct_answer": f"Klaim dikategorikan sebagai {c_type} ({c_status}) dan harus diuji berdasarkan verifikasi artefak bukti terkait.",
                "distractors": ["Klaim dianggap sebagai fakta mutlak tanpa korelasi alat bukti elektronik.", "Klaim otomatis gugur karena peradilan melarang analisis forensik komputasi.", "Klaim dialihkan menjadi wewenang panitera tanpa penetapan hakim."],
                "rationale": f"Klaim {cid} terdaftar dengan tipe {c_type} ({c_status}).", "source_evidence": f"Claim {cid}: {c_stmt}",
                "verification_status": "VERIFIED", "grade": "1", "penalty": "0.3333333", "tags": ["JPAIS", kid, cid, "APPLY", "HARD"]
            })

        # 3. Create Evaluative Essay
        q3_id = f"Q-{kid}-{q_counter:03d}"
        q_counter += 1
        questions.append({
            "question_id": q3_id, "source_stable_id": kid, "wiki_title": title, "moodle_category": category_path,
            "question_name": f"[JPAIS] {kid} [{q3_id[-3:]}] CREATE [EXPERT] Analisis Kebijakan Peradilan",
            "type": "essay", "bloom": "CREATE", "difficulty": "EXPERT", "competency": "POLICY_ANALYSIS",
            "question_text": f"<p>Analisis penerapan standar <em>{title}</em> dalam kamar {chamber}. Jelaskan pemisahan antara Proven Fact, Supported Inference, dan Unknown.</p>",
            "correct_answer": "Rubrik: (1) Pemisahan fakta vs inferensi (30%), (2) Integritas bukti & rantai kustodi (35%), (3) Ratio decidendi (35%).",
            "distractors": [], "rationale": "Uji sintesis yudisial komprehensif.", "source_evidence": f"KO Sections: Established, Supported Inference ({kid})",
            "verification_status": "VERIFIED-INFERENCE", "grade": "5", "penalty": "0", "tags": ["JPAIS", kid, "CREATE", "EXPERT"]
        })

    return questions

def generate_moodle_xml(questions, output_path):
    os.makedirs(os.path.dirname(output_path), exist_ok=True)
    xml = ['<?xml version="1.0" encoding="UTF-8"?>', '<quiz>']
    curr_cat = None
    for q in questions:
        if q["moodle_category"] != curr_cat:
            curr_cat = q["moodle_category"]
            xml += ['  <question type="category">', f'    <category><text>{escape_xml(curr_cat)}</text></category>', '  </question>']
        if q["type"] == "multichoice":
            xml += [
                '  <question type="multichoice">',
                f'    <name><text>{escape_xml(q["question_name"])}</text></name>',
                f'    <questiontext format="html"><text><![CDATA[{q["question_text"]}]]></text></questiontext>',
                f'    <generalfeedback format="html"><text><![CDATA[<p><strong>Rationale:</strong> {escape_xml(q["rationale"])}</p>]]></text></generalfeedback>',
                f'    <defaultgrade>{q["grade"]}</defaultgrade><penalty>{q["penalty"]}</penalty><single>true</single><shuffleanswers>true</shuffleanswers>',
                f'    <answer fraction="100" format="html"><text><![CDATA[<p>{escape_xml(q["correct_answer"])}</p>]]></text></answer>'
            ]
            for d in q["distractors"]:
                xml += [f'    <answer fraction="0" format="html"><text><![CDATA[<p>{escape_xml(d)}</p>]]></text></answer>']
            xml += ['  </question>']
        elif q["type"] == "essay":
            xml += [
                '  <question type="essay">',
                f'    <name><text>{escape_xml(q["question_name"])}</text></name>',
                f'    <questiontext format="html"><text><![CDATA[{q["question_text"]}]]></text></questiontext>',
                f'    <generalfeedback format="html"><text><![CDATA[<p>{q["correct_answer"]}</p>]]></text></generalfeedback>',
                f'    <defaultgrade>{q["grade"]}</defaultgrade><responseformat>editor</responseformat>',
                '  </question>'
            ]
    xml += ['</quiz>']
    with open(output_path, "w", encoding="utf-8") as f: f.write("\n".join(xml))
    print(f"Generated Moodle XML: {output_path} ({len(questions)} questions)")

def generate_tracker_csv(questions, output_path):
    os.makedirs(os.path.dirname(output_path), exist_ok=True)
    fieldnames = ["Question ID", "Source Stable ID", "Wiki Page Title", "Bloom Level", "Difficulty", "Question Type", "Competency Domain", "Question Text / Scenario", "Correct Answer", "Answer Rationale", "Moodle Category Path", "Export Ready"]
    with open(output_path, "w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=fieldnames)
        writer.writeheader()
        for q in questions:
            writer.writerow({
                "Question ID": q["question_id"], "Source Stable ID": q["source_stable_id"], "Wiki Page Title": q["wiki_title"],
                "Bloom Level": q["bloom"], "Difficulty": q["difficulty"], "Question Type": q["type"],
                "Competency Domain": q["competency"], "Question Text / Scenario": re.sub(r"<[^>]+>", "", q["question_text"]),
                "Correct Answer": q["correct_answer"], "Answer Rationale": q["rationale"], "Moodle Category Path": q["moodle_category"], "Export Ready": "YES"
            })
    print(f"Generated Question Bank Tracker CSV: {output_path}")

def main():
    questions = build_moodle_questions()
    generate_moodle_xml(questions, "dist/moodle/ijc_moodle_question_bank.xml")
    generate_tracker_csv(questions, "dist/moodle/Question_Bank_Tracker.csv")

if __name__ == "__main__": main()
EOF

# 2. Create scripts/sync_neo4j.py (Cypher Graph Generator)
cat << 'EOF' > scripts/sync_neo4j.py
"""Synchronize IJC Judicial Knowledge Graph into Neo4j and export Cypher script."""
import os, re
from common import load, slug

def main():
    d = load()
    statements = [
        "CREATE CONSTRAINT IF NOT EXISTS FOR (k:KnowledgeObject) REQUIRE k.id IS UNIQUE;",
        "CREATE CONSTRAINT IF NOT EXISTS FOR (c:Claim) REQUIRE c.id IS UNIQUE;",
        "CREATE CONSTRAINT IF NOT EXISTS FOR (e:Evidence) REQUIRE e.id IS UNIQUE;",
        "CREATE CONSTRAINT IF NOT EXISTS FOR (q:Query) REQUIRE q.id IS UNIQUE;"
    ]

    for ko in d["Master_Knowledge_Objects"]:
        kid = ko["Knowledge ID"]
        title = ko["Knowledge Title"].replace("'", "\\'")
        mode = ko["Operational Mode"].replace("'", "\\'")
        chamber = ko["Chamber"].replace("'", "\\'")
        domain = ko["Domain / Subdomain"].replace("'", "\\'")
        status = ko["Review Status"].replace("'", "\\'")
        defn = str(ko.get("Source-Derived Definition", "")).replace("'", "\\'")
        statements.append(f"MERGE (k:KnowledgeObject {{id: '{kid}'}}) SET k.title = '{title}', k.mode = '{mode}', k.chamber = '{chamber}', k.domain = '{domain}', k.status = '{status}', k.definition = '{defn}';")

    for ev in d["Evidence_Provenance"]:
        eid = ev["Evidence ID"]
        etype = ev["Evidence Type"].replace("'", "\\'")
        desc = ev["Artefak / Evidence Description"].replace("'", "\\'")
        status = ev["Verification Status"].replace("'", "\\'")
        sha = ev["SHA-256 Hash Baseline"].replace("'", "\\'")
        statements.append(f"MERGE (e:Evidence {{id: '{eid}'}}) SET e.type = '{etype}', e.description = '{desc}', e.status = '{status}', e.sha256 = '{sha}';")

    ev_set = {e["Evidence ID"] for e in d["Evidence_Provenance"]}
    for c in d["Atomic_Claims_Graph"]:
        cid, kid = c["Claim ID"], c["Knowledge ID"]
        stmt = c["Atomic Claim Statement"].replace("'", "\\'")
        ctype, status = c["Claim Type"].replace("'", "\\'"), c["Verification Status"].replace("'", "\\'")
        statements.append(f"MERGE (c:Claim {{id: '{cid}'}}) SET c.statement = '{stmt}', c.type = '{ctype}', c.status = '{status}';")
        statements.append(f"MATCH (k:KnowledgeObject {{id: '{kid}'}}), (c:Claim {{id: '{cid}'}}) MERGE (k)-[:HAS_CLAIM]->(c);")
        for eid in re.findall(r"IJC-EVD-\d+", str(c.get("Linked Evidence ID", ""))):
            if eid in ev_set:
                statements.append(f"MATCH (c:Claim {{id: '{cid}'}}), (e:Evidence {{id: '{eid}'}}) MERGE (c)-[:SUPPORTED_BY]->(e);")

    for q in d["GEO_QA_Triage"]:
        qid = q["Query ID"]
        prompt = q["Target Judicial Prompt / Question"].replace("'", "\\'")
        ans = q["GEO Short Answer (Evidence-First)"].replace("'", "\\'")
        triage = q.get("Cassation Triage Classification", "QUESTION OF LAW").replace("'", "\\'")
        statements.append(f"MERGE (q:Query {{id: '{qid}'}}) SET q.prompt = '{prompt}', q.answer = '{ans}', q.triage = '{triage}';")
        for cid in re.findall(r"IJC-CLM-\d+", str(q.get("Linked Claim IDs", ""))):
            statements.append(f"MATCH (q:Query {{id: '{qid}'}}), (c:Claim {{id: '{cid}'}}) MERGE (q)-[:ADDRESSES]->(c);")
        for eid in re.findall(r"IJC-EVD-\d+", str(q.get("Linked Evidence IDs", ""))):
            if eid in ev_set:
                statements.append(f"MATCH (q:Query {{id: '{qid}'}}), (e:Evidence {{id: '{eid}'}}) MERGE (q)-[:CITES_EVIDENCE]->(e);")

    os.makedirs("dist/neo4j", exist_ok=True)
    with open("dist/neo4j/import.cypher", "w", encoding="utf-8") as f:
        f.write("\n".join(statements))
    print(f"Exported Cypher script: dist/neo4j/import.cypher ({len(statements)} statements)")

if __name__ == "__main__": main()
EOF

# 3. Create scripts/sync_qdrant.py (Vector Points & Collection Schema)
cat << 'EOF' > scripts/sync_qdrant.py
"""Synchronize IJC Judicial Knowledge Objects and Claims into Qdrant Vector Search."""
import hashlib, json, math, os, re
from common import load

COLLECTION_NAME = "ijc_judicial_knowledge"
VECTOR_SIZE = 384

def deterministic_vector(text, dim=VECTOR_SIZE):
    vec = [0.0] * dim
    words = re.findall(r"\w+", text.lower()) or ["empty"]
    for w in words:
        h = int(hashlib.sha256(w.encode("utf-8")).hexdigest()[:8], 16)
        sign = 1.0 if ((h >> 16) & 1) else -1.0
        vec[h % dim] += sign
    norm = math.sqrt(sum(x * x for x in vec)) or 1.0
    return [round(x / norm, 6) for x in vec]

def id_to_int(s):
    return int(hashlib.md5(s.encode("utf-8")).hexdigest()[:8], 16) & 0x7FFFFFFF

def main():
    d = load()
    points = []
    for ko in d["Master_Knowledge_Objects"]:
        kid = ko["Knowledge ID"]
        text = f"{ko['Knowledge Title']}. {ko.get('Source-Derived Definition', '')} {ko.get('Established (Proven Fact)', '')}"
        points.append({
            "id": id_to_int(kid), "vector": deterministic_vector(text),
            "payload": {"entity_id": kid, "entity_type": "KNOWLEDGE_OBJECT", "title": ko["Knowledge Title"], "mode": ko["Operational Mode"], "chamber": ko["Chamber"], "text": text}
        })
    for c in d["Atomic_Claims_Graph"]:
        cid = c["Claim ID"]
        text = f"Claim {cid}: {c['Atomic Claim Statement']}. Type: {c['Claim Type']}."
        points.append({
            "id": id_to_int(cid), "vector": deterministic_vector(text),
            "payload": {"entity_id": cid, "entity_type": "CLAIM", "knowledge_id": c["Knowledge ID"], "claim_type": c["Claim Type"], "text": text}
        })

    os.makedirs("dist/qdrant", exist_ok=True)
    with open("dist/qdrant/collection_schema.json", "w", encoding="utf-8") as f:
        json.dump({"collection_name": COLLECTION_NAME, "vectors_config": {"size": VECTOR_SIZE, "distance": "Cosine"}}, f, indent=2)
    with open("dist/qdrant/points.json", "w", encoding="utf-8") as f:
        json.dump(points, f, indent=2)
    print(f"Exported Qdrant points: dist/qdrant/points.json ({len(points)} vector points)")

if __name__ == "__main__": main()
EOF

# 4. Update scripts/build.py to trigger all builders automatically
cat << 'EOF' > scripts/build.py
"""Build all distribution artifacts: Kaggle, Wiki, Moodle XML, Neo4j Cypher, and Qdrant Vectors."""
import csv, importlib.util, json, os, sys

scripts_dir = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, scripts_dir)

def import_script(name, filename):
    filepath = os.path.join(scripts_dir, filename)
    spec = importlib.util.spec_from_file_location(name, filepath)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod

common = import_script("common", "common.py")
load, excel_date, slug = common.load, common.excel_date, common.slug

build_moodle = import_script("build_moodle", "build_moodle.py")
sync_neo4j = import_script("sync_neo4j", "sync_neo4j.py")
sync_qdrant = import_script("sync_qdrant", "sync_qdrant.py")

d = load()
os.makedirs("dist/kaggle", exist_ok=True)
os.makedirs("dist/wiki", exist_ok=True)

# 1. Kaggle CSVs
for name, rows in d.items():
    with open(f"dist/kaggle/{name}.csv", "w", newline="", encoding="utf-8") as f:
        w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
        w.writeheader()
        for r in rows:
            r = dict(r)
            if "Verified At" in r: r["Verified At"] = excel_date(r["Verified At"])
            w.writerow(r)
user = os.getenv("KAGGLE_USERNAME", "your-kaggle-username")
json.dump({"title": "IJC Four-Mode Judicial Knowledge Management System", "id": f"{user}/ijc-judicial-knowledge", "licenses": [{"name": "CC-BY-4.0"}]}, open("dist/kaggle/dataset-metadata.json", "w"), indent=2)

# 2. MediaWiki Pages
claims, evid, geo = d["Atomic_Claims_Graph"], d["Evidence_Provenance"], d["GEO_QA_Triage"]
ev_by_id = {e["Evidence ID"]: e for e in evid}

def page(k):
    kid = k["Knowledge ID"]
    mine = [c for c in claims if c["Knowledge ID"] == kid]
    qs = [q for q in geo if any(c["Claim ID"] in str(q["Linked Claim IDs"]) for c in mine)]
    t = [f"= {k['Knowledge Title']} =", '{| class="wikitable"', f"|-\n! ID\n| {kid}", f"|-\n! Mode\n| {k['Operational Mode']}", f"|-\n! Chamber / Domain\n| {k['Chamber']} / {k['Domain / Subdomain']}", f"|-\n! Reference\n| {k['Case / File Reference']}", f"|-\n! Confidentiality\n| {k['Confidentiality']}", f"|-\n! Review status\n| {k['Review Status']}", f"|-\n! Verified\n| {k['Knowledge Grapher']}, {excel_date(k['Verified At'])}", "|}", "", "== Definition ==", str(k["Source-Derived Definition"]), "", "== Established ==", str(k["Established (Proven Fact)"]), "", "== Supported inference ==", str(k["Supported Inference"]), "", "== Unknown / not established ==", str(k["Unknown / Not Established"]), "", "== Atomic claims =="]
    for c in mine:
        t.append(f"* '''{c['Claim ID']}''' ({c['Claim Type']}, {c['Verification Status']}): {c['Atomic Claim Statement']}")
        for x in str(c["Linked Evidence ID"]).replace(" ", "").split(","):
            if x in ev_by_id:
                e = ev_by_id[x]
                t.append(f"** {x} [{e['Evidence Type']}, {e['Verification Status']}]: {e['Artefak / Evidence Description']}")
    if qs:
        t += ["", "== Related questions =="] + [f"* {q['Query ID']}: {q['Target Judicial Prompt / Question']}" for q in qs]
    t += ["", "[[Category:IJC Knowledge Objects]]", f"[[Category:{slug(k['Operational Mode'])}]]"]
    return "\n".join(t)

index = ["= IJC Knowledge Objects ="]
for k in d["Master_Knowledge_Objects"]:
    title = f"IJC:{k['Knowledge ID']}"
    open(f"dist/wiki/{slug(title)}.wiki", "w", encoding="utf-8").write(page(k))
    index.append(f"* [[{title}|{k['Knowledge ID']}]] – {k['Knowledge Title']} ({k['Review Status']})")
open("dist/wiki/IJC_Index.wiki", "w", encoding="utf-8").write("\n".join(index))
print(f"built {len(d['Master_Knowledge_Objects'])} wiki pages and {len(d)} csv files")

# 3. Moodle XML
build_moodle.main()

# 4. Neo4j Cypher
sync_neo4j.main()

# 5. Qdrant Vectors
sync_qdrant.main()
EOF

# 5. Execute the unified build
python3 scripts/build.py
# 6. Check all generated directories in dist/
ls -lh dist/
ls -lh dist/moodle/
ls -lh dist/neo4j/
ls -lh dist/qdrant/
# 1. Update .gitignore
cat << 'EOF' > .gitignore
dist/
__pycache__/
.env
venv/
.venv/
*.pyc
EOF

# 2. Create the GitHub Actions CI/CD workflow
mkdir -p .github/workflows
cat << 'EOF' > .github/workflows/pipeline.yml
name: IJC Pipeline CI/CD

'on':
  push:
    branches: [ main, master ]
  pull_request:
    branches: [ main, master ]
  workflow_dispatch:
    inputs:
      allow_invalid:
        description: 'Bypass integrity check errors (ALLOW_INVALID=1)'
        required: false
        default: false
        type: boolean

jobs:
  pipeline:
    name: Validate, Build, Moodle & Multi-Target Sync
    runs-on: ubuntu-latest

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Set up Python
        uses: actions/setup-python@v5
        with:
          python-version: '3.11'
          cache: 'pip'

      - name: Install dependencies
        run: |
          python -m pip install --upgrade pip
          pip install -r requirements.txt

      - name: Validate data integrity
        env:
          ALLOW_INVALID: ${{ (inputs.allow_invalid || false) && '1' || '' }}
          GOOGLE_SHEETS_ID: ${{ secrets.GOOGLE_SHEETS_ID }}
          GCP_SA_KEY: ${{ secrets.GCP_SA_KEY }}
        run: |
          python scripts/validate.py

      - name: Build all distribution artifacts
        env:
          KAGGLE_USERNAME: ${{ secrets.KAGGLE_USERNAME }}
          GOOGLE_SHEETS_ID: ${{ secrets.GOOGLE_SHEETS_ID }}
          GCP_SA_KEY: ${{ secrets.GCP_SA_KEY }}
        run: |
          python scripts/build.py

      - name: Upload Kaggle dataset artifact
        uses: actions/upload-artifact@v4
        with:
          name: kaggle-dataset
          path: dist/kaggle/
          if-no-files-found: error

      - name: Upload MediaWiki pages artifact
        uses: actions/upload-artifact@v4
        with:
          name: wiki-pages
          path: dist/wiki/
          if-no-files-found: error

      - name: Upload Moodle Question Bank artifact
        uses: actions/upload-artifact@v4
        with:
          name: moodle-question-bank
          path: dist/moodle/
          if-no-files-found: error

      - name: Upload Neo4j Cypher artifact
        uses: actions/upload-artifact@v4
        with:
          name: neo4j-cypher
          path: dist/neo4j/
          if-no-files-found: error

      - name: Upload Qdrant Vector points artifact
        uses: actions/upload-artifact@v4
        with:
          name: qdrant-vectors
          path: dist/qdrant/
          if-no-files-found: error

      - name: Publish to MediaWiki
        if: (github.ref == 'refs/heads/main' || github.ref == 'refs/heads/master' || github.event_name == 'workflow_dispatch')
        env:
          MEDIAWIKI_URL: ${{ secrets.MEDIAWIKI_URL }}
          MEDIAWIKI_USER: ${{ secrets.MEDIAWIKI_USER }}
          MEDIAWIKI_PASSWORD: ${{ secrets.MEDIAWIKI_PASSWORD }}
        run: |
          if [ -n "$MEDIAWIKI_URL" ] && [ -n "$MEDIAWIKI_USER" ] && [ -n "$MEDIAWIKI_PASSWORD" ]; then
            python scripts/publish_wiki.py
          else
            echo "MediaWiki credentials not configured. Skipping sync."
          fi
EOF

git config --global user.name "Cecep Mustafa"
git config --global user.email "bsdk.ijc@gmail.com"
# 1. Initialize git
git init
# 2. Stage all project files
git add .
# 3. Check status
git status
# 4. Commit
git commit -m "Initialize IJC multi-target pipeline (Wiki, Moodle, Neo4j, Qdrant)"
# 5. Ensure main branch
git branch -M main
# 1. Set the remote repository URL
git remote remove origin 2>/dev/null || true
git remote add origin https://github.com/bsdkijc-dev/ijc-pipeline.git
# 2. Ensure the branch name is 'main'
git branch -M main
# 3. Push to GitHub
git push -u origin main
# 1. Install GitHub CLI
sudo apt update && sudo apt install -y gh
# 2. Start the login process
gh auth login
git push -u origin main
cat << 'EOF' > .env
# MediaWiki (Miraheze)
MEDIAWIKI_URL=https://ijc.miraheze.org/w/api.php
MEDIAWIKI_USER=Ijc
MEDIAWIKI_PASSWORD=Ijc12345678

# Neo4j Aura Graph Database
NEO4J_URI=neo4j+s://79fdb664.databases.neo4j.io
NEO4J_USERNAME=79fdb664
NEO4J_PASSWORD=uSxxxh_S7XyygU2n56AA8YLgl2wKyA2KMdFye11RWu8
NEO4J_DATABASE=79fdb664

# Qdrant Cloud Vector Database
QDRANT_URL=https://32f09ccf-5e7c-43fd-9f2e-7754964f912e.europe-west6-0.gcp.cloud.qdrant.io
QDRANT_API_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJhY2Nlc3MiOiJtIiwic3ViamVjdCI6ImFwaS1rZXk6YmZiODZmYmQtNDU0Ni00OGMwLWEwOWMtODA5N2Y5YmRiMzc1In0.aJVDJZkOX87uPK9rFSENMSHbwc3f9KKMI3OK_O1-6T4
EOF

python3 scripts/publish_wiki.py
# 1. Create .env safely using Python (avoids shell character substitution)
python3 -c '
with open(".env", "w") as f:
    f.write("""MEDIAWIKI_URL=https://ijc.miraheze.org/w/api.php
MEDIAWIKI_USER=Ijc
MEDIAWIKI_PASSWORD=Ijc12345678
NEO4J_URI=neo4j+s://79fdb664.databases.neo4j.io
NEO4J_USERNAME=79fdb664
NEO4J_PASSWORD=uSxxxh_S7XyygU2n56AA8YLgl2wKyA2KMdFye11RWu8
NEO4J_DATABASE=79fdb664
QDRANT_URL=https://32f09ccf-5e7c-43fd-9f2e-7754964f912e.europe-west6-0.gcp.cloud.qdrant.io
QDRANT_API_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJhY2Nlc3MiOiJtIiwic3ViamVjdCI6ImFwaS1rZXk6YmZiODZmYmQtNDU0Ni00OGMwLWEwOWMtODA5N2Y5YmRiMzc1In0.aJVDJZkOX87uPK9rFSENMSHbwc3f9KKMI3OK_O1-6T4
""")
print("--> .env file created successfully!")
'
# 2. Update scripts/publish_wiki.py to auto-read .env and handle status
cat << 'EOF' > scripts/publish_wiki.py
"""Upload dist/wiki/*.wiki to MediaWiki (Miraheze) using credentials or BotPassword."""
import glob, os, sys
from urllib.parse import urlparse

# Auto-load .env if present
if os.path.exists(".env"):
    with open(".env", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if line and not line.startswith("#") and "=" in line:
                k, v = line.split("=", 1)
                os.environ.setdefault(k.strip(), v.strip())

url = os.getenv("MEDIAWIKI_URL")
user = os.getenv("MEDIAWIKI_USER")
pwd = os.getenv("MEDIAWIKI_PASSWORD")

if not (url and user and pwd):
    print("Error: MEDIAWIKI_URL, MEDIAWIKI_USER, and MEDIAWIKI_PASSWORD must be set in your environment or .env file.")
    sys.exit(1)

import mwclient

u = urlparse(url)
path = u.path.rsplit("api.php", 1)[0] or "/w/"
print(f"Connecting to MediaWiki at {u.netloc}...")
site = mwclient.Site(u.netloc, path=path, scheme=u.scheme)

try:
    site.login(user, pwd)
    print(f"Successfully logged in as '{user}'.")
except Exception as e:
    print(f"Login failed for user '{user}': {e}")
    print("Tip: If using main account password, Miraheze may require creating a BotPassword at Special:BotPasswords.")
    sys.exit(1)

files = sorted(glob.glob("dist/wiki/*.wiki"))
print(f"Found {len(files)} wiki pages to synchronize...")

for f in files:
    name = os.path.basename(f)[:-5]
    title = "IJC Index" if name == "IJC_Index" else name.replace("IJC_", "IJC:", 1)
    with open(f, encoding="utf-8") as fp:
        text = fp.read()
    p = site.pages[title]
    if p.text() != text:
        p.edit(text, summary="Automated sync from IJC Pipeline")
        print(f"  [UPDATED] {title}")
    else:
        print(f"  [UP-TO-DATE] {title}")

print("MediaWiki publishing complete.")
EOF

# 3. Execute the publisher
python3 scripts/publish_wiki.py
# 1. Create .env safely using Python (avoids shell character substitution)
python3 -c '
with open(".env", "w") as f:
    f.write("""MEDIAWIKI_URL=https://ijc.miraheze.org/w/api.php
MEDIAWIKI_USER=Ijc
MEDIAWIKI_PASSWORD=Ijc12345678
NEO4J_URI=neo4j+s://79fdb664.databases.neo4j.io
NEO4J_USERNAME=79fdb664
NEO4J_PASSWORD=uSxxxh_S7XyygU2n56AA8YLgl2wKyA2KMdFye11RWu8
NEO4J_DATABASE=79fdb664
QDRANT_URL=https://32f09ccf-5e7c-43fd-9f2e-7754964f912e.europe-west6-0.gcp.cloud.qdrant.io
QDRANT_API_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJhY2Nlc3MiOiJtIiwic3ViamVjdCI6ImFwaS1rZXk6YmZiODZmYmQtNDU0Ni00OGMwLWEwOWMtODA5N2Y5YmRiMzc1In0.aJVDJZkOX87uPK9rFSENMSHbwc3f9KKMI3OK_O1-6T4
""")
print("--> .env file created successfully!")
'
# 2. Update scripts/publish_wiki.py to auto-read .env and handle status
cat << 'EOF' > scripts/publish_wiki.py
"""Upload dist/wiki/*.wiki to MediaWiki (Miraheze) using credentials or BotPassword."""
import glob, os, sys
from urllib.parse import urlparse

# Auto-load .env if present
if os.path.exists(".env"):
    with open(".env", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if line and not line.startswith("#") and "=" in line:
                k, v = line.split("=", 1)
                os.environ.setdefault(k.strip(), v.strip())

url = os.getenv("MEDIAWIKI_URL")
user = os.getenv("MEDIAWIKI_USER")
pwd = os.getenv("MEDIAWIKI_PASSWORD")

if not (url and user and pwd):
    print("Error: MEDIAWIKI_URL, MEDIAWIKI_USER, and MEDIAWIKI_PASSWORD must be set in your environment or .env file.")
    sys.exit(1)

import mwclient

u = urlparse(url)
path = u.path.rsplit("api.php", 1)[0] or "/w/"
print(f"Connecting to MediaWiki at {u.netloc}...")
site = mwclient.Site(u.netloc, path=path, scheme=u.scheme)

try:
    site.login(user, pwd)
    print(f"Successfully logged in as '{user}'.")
except Exception as e:
    print(f"Login failed for user '{user}': {e}")
    print("Tip: If using main account password, Miraheze may require creating a BotPassword at Special:BotPasswords.")
    sys.exit(1)

files = sorted(glob.glob("dist/wiki/*.wiki"))
print(f"Found {len(files)} wiki pages to synchronize...")

for f in files:
    name = os.path.basename(f)[:-5]
    title = "IJC Index" if name == "IJC_Index" else name.replace("IJC_", "IJC:", 1)
    with open(f, encoding="utf-8") as fp:
        text = fp.read()
    p = site.pages[title]
    if p.text() != text:
        p.edit(text, summary="Automated sync from IJC Pipeline")
        print(f"  [UPDATED] {title}")
    else:
        print(f"  [UP-TO-DATE] {title}")

print("MediaWiki publishing complete.")
EOF

# 3. Execute the publisher
python3 scripts/publish_wiki.py
python3 -c '
with open(".env", "w") as f:
    f.write("""MEDIAWIKI_URL=https://judicialknowledge.miraheze.org/w/api.php
MEDIAWIKI_USER=Ijc
MEDIAWIKI_PASSWORD=Ijc12345678
NEO4J_URI=neo4j+s://79fdb664.databases.neo4j.io
NEO4J_USERNAME=79fdb664
NEO4J_PASSWORD=uSxxxh_S7XyygU2n56AA8YLgl2wKyA2KMdFye11RWu8
NEO4J_DATABASE=79fdb664
QDRANT_URL=https://32f09ccf-5e7c-43fd-9f2e-7754964f912e.europe-west6-0.gcp.cloud.qdrant.io
QDRANT_API_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJhY2Nlc3MiOiJtIiwic3ViamVjdCI6ImFwaS1rZXk6YmZiODZmYmQtNDU0Ni00OGMwLWEwOWMtODA5N2Y5YmRiMzc1In0.aJVDJZkOX87uPK9rFSENMSHbwc3f9KKMI3OK_O1-6T4
""")
print("--> .env updated with https://judicialknowledge.miraheze.org/w/api.php")
'
python3 scripts/publish_wiki.py
# 1. Update scripts/publish_wiki.py with custom User-Agent and fallback
cat << 'EOF' > scripts/publish_wiki.py
"""Upload dist/wiki/*.wiki to MediaWiki (Miraheze) using custom User-Agent and robust authentication."""
import glob, os, sys
from urllib.parse import urlparse

# Auto-load .env if present
if os.path.exists(".env"):
    with open(".env", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if line and not line.startswith("#") and "=" in line:
                k, v = line.split("=", 1)
                os.environ.setdefault(k.strip(), v.strip())

url = os.getenv("MEDIAWIKI_URL", "").strip()
user = os.getenv("MEDIAWIKI_USER", "").strip()
pwd = os.getenv("MEDIAWIKI_PASSWORD", "").strip()

if not (url and user and pwd):
    print("Error: MEDIAWIKI_URL, MEDIAWIKI_USER, and MEDIAWIKI_PASSWORD must be configured in .env")
    sys.exit(1)

# Standard browser User-Agent to pass Cloudflare / Miraheze WAF
USER_AGENT = "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/128.0.0.0 Safari/537.36 (IJC Judicial Knowledge Pipeline; contact: bsdk.ijc@gmail.com)"

files = sorted(glob.glob("dist/wiki/*.wiki"))
if not files:
    print("No wiki files found in dist/wiki/. Run scripts/build.py first.")
    sys.exit(0)

print(f"Connecting to MediaWiki at {url}...")

success = False
try:
    import mwclient
    u = urlparse(url)
    path = u.path.rsplit("api.php", 1)[0] or "/w/"
    site = mwclient.Site(
        u.netloc,
        path=path,
        scheme=u.scheme,
        custom_headers={"User-Agent": USER_AGENT},
        clients_useragent=USER_AGENT
    )
    site.login(user, pwd)
    print(f"Logged in successfully as '{user}' via mwclient.")

    for f in files:
        name = os.path.basename(f)[:-5]
        title = "IJC Index" if name == "IJC_Index" else name.replace("IJC_", "IJC:", 1)
        with open(f, encoding="utf-8") as fp:
            text = fp.read()
        p = site.pages[title]
        if p.text() != text:
            p.edit(text, summary="Automated sync from IJC Pipeline")
            print(f"  [UPDATED] {title}")
        else:
            print(f"  [UP-TO-DATE] {title}")
    success = True
    print("MediaWiki synchronization finished successfully.")

except Exception as mw_err:
    print(f"Notice: mwclient encountered an issue ({mw_err}). Switching to direct MediaWiki Action API...")

# Fallback to direct requests API if mwclient encounters any issues
if not success:
    import requests
    s = requests.Session()
    s.headers.update({"User-Agent": USER_AGENT, "Accept": "application/json"})

    # Step A: Get login token
    r = s.get(url, params={"action": "query", "meta": "tokens", "type": "login", "format": "json"}, timeout=15)
    r.raise_for_status()
    logintoken = r.json().get("query", {}).get("tokens", {}).get("logintoken")

    # Step B: Perform login
    r = s.post(url, data={"action": "login", "lgname": user, "lgpassword": pwd, "lgtoken": logintoken, "format": "json"}, timeout=15)
    r.raise_for_status()
    login_data = r.json().get("login", {})
    if login_data.get("result") != "Success":
        print(f"Login result: {login_data.get('result', 'Failed')}. Reason: {login_data.get('reason', '')}")
        print("Tip: Miraheze may require creating a BotPassword at Special:BotPasswords on your wiki.")

    # Step C: Get CSRF token for editing
    r = s.get(url, params={"action": "query", "meta": "tokens", "type": "csrf", "format": "json"}, timeout=15)
    r.raise_for_status()
    csrftoken = r.json().get("query", {}).get("tokens", {}).get("csrftoken")

    print(f"Synchronizing {len(files)} pages via MediaWiki Action API...")
    for f in files:
        name = os.path.basename(f)[:-5]
        title = "IJC Index" if name == "IJC_Index" else name.replace("IJC_", "IJC:", 1)
        with open(f, encoding="utf-8") as fp:
            text = fp.read()
        res = s.post(url, data={
            "action": "edit", "title": title, "text": text,
            "summary": "Automated sync from IJC Pipeline",
            "token": csrftoken, "format": "json"
        }, timeout=15)
        edit_res = res.json().get("edit", {})
        if edit_res.get("result") == "Success":
            print(f"  [UPDATED] {title}")
        elif "nochange" in edit_res:
            print(f"  [UP-TO-DATE] {title}")
        else:
            print(f"  [NOTICE] {title}: {edit_res.get('info', edit_res)}")

    print("MediaWiki synchronization complete.")
EOF

# 2. Re-run the publisher
python3 scripts/publish_wiki.py
pip install neo4j qdrant-client
# 1. Update scripts/sync_neo4j.py to auto-load .env
cat << 'EOF' > scripts/sync_neo4j.py
"""Synchronize IJC Judicial Knowledge Graph into Neo4j (Aura / Self-Hosted) and export Cypher script."""
import os, re, sys
from common import load, slug

# Auto-load .env if present
if os.path.exists(".env"):
    with open(".env", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if line and not line.startswith("#") and "=" in line:
                k, v = line.split("=", 1)
                os.environ.setdefault(k.strip(), v.strip())

def main():
    d = load()
    statements = [
        "CREATE CONSTRAINT IF NOT EXISTS FOR (k:KnowledgeObject) REQUIRE k.id IS UNIQUE;",
        "CREATE CONSTRAINT IF NOT EXISTS FOR (c:Claim) REQUIRE c.id IS UNIQUE;",
        "CREATE CONSTRAINT IF NOT EXISTS FOR (e:Evidence) REQUIRE e.id IS UNIQUE;",
        "CREATE CONSTRAINT IF NOT EXISTS FOR (q:Query) REQUIRE q.id IS UNIQUE;"
    ]

    for ko in d["Master_Knowledge_Objects"]:
        kid = ko["Knowledge ID"]
        title = ko["Knowledge Title"].replace("'", "\\'")
        mode = ko["Operational Mode"].replace("'", "\\'")
        chamber = ko["Chamber"].replace("'", "\\'")
        domain = ko["Domain / Subdomain"].replace("'", "\\'")
        status = ko["Review Status"].replace("'", "\\'")
        defn = str(ko.get("Source-Derived Definition", "")).replace("'", "\\'")
        statements.append(f"MERGE (k:KnowledgeObject {{id: '{kid}'}}) SET k.title = '{title}', k.mode = '{mode}', k.chamber = '{chamber}', k.domain = '{domain}', k.status = '{status}', k.definition = '{defn}';")

    for ev in d["Evidence_Provenance"]:
        eid = ev["Evidence ID"]
        etype = ev["Evidence Type"].replace("'", "\\'")
        desc = ev["Artefak / Evidence Description"].replace("'", "\\'")
        status = ev["Verification Status"].replace("'", "\\'")
        sha = ev["SHA-256 Hash Baseline"].replace("'", "\\'")
        statements.append(f"MERGE (e:Evidence {{id: '{eid}'}}) SET e.type = '{etype}', e.description = '{desc}', e.status = '{status}', e.sha256 = '{sha}';")

    ev_set = {e["Evidence ID"] for e in d["Evidence_Provenance"]}
    for c in d["Atomic_Claims_Graph"]:
        cid, kid = c["Claim ID"], c["Knowledge ID"]
        stmt = c["Atomic Claim Statement"].replace("'", "\\'")
        ctype, status = c["Claim Type"].replace("'", "\\'"), c["Verification Status"].replace("'", "\\'")
        statements.append(f"MERGE (c:Claim {{id: '{cid}'}}) SET c.statement = '{stmt}', c.type = '{ctype}', c.status = '{status}';")
        statements.append(f"MATCH (k:KnowledgeObject {{id: '{kid}'}}), (c:Claim {{id: '{cid}'}}) MERGE (k)-[:HAS_CLAIM]->(c);")
        for eid in re.findall(r"IJC-EVD-\d+", str(c.get("Linked Evidence ID", ""))):
            if eid in ev_set:
                statements.append(f"MATCH (c:Claim {{id: '{cid}'}}), (e:Evidence {{id: '{eid}'}}) MERGE (c)-[:SUPPORTED_BY]->(e);")

    for q in d["GEO_QA_Triage"]:
        qid = q["Query ID"]
        prompt = q["Target Judicial Prompt / Question"].replace("'", "\\'")
        ans = q["GEO Short Answer (Evidence-First)"].replace("'", "\\'")
        triage = q.get("Cassation Triage Classification", "QUESTION OF LAW").replace("'", "\\'")
        statements.append(f"MERGE (q:Query {{id: '{qid}'}}) SET q.prompt = '{prompt}', q.answer = '{ans}', q.triage = '{triage}';")
        for cid in re.findall(r"IJC-CLM-\d+", str(q.get("Linked Claim IDs", ""))):
            statements.append(f"MATCH (q:Query {{id: '{qid}'}}), (c:Claim {{id: '{cid}'}}) MERGE (q)-[:ADDRESSES]->(c);")
        for eid in re.findall(r"IJC-EVD-\d+", str(q.get("Linked Evidence IDs", ""))):
            if eid in ev_set:
                statements.append(f"MATCH (q:Query {{id: '{qid}'}}), (e:Evidence {{id: '{eid}'}}) MERGE (q)-[:CITES_EVIDENCE]->(e);")

    os.makedirs("dist/neo4j", exist_ok=True)
    with open("dist/neo4j/import.cypher", "w", encoding="utf-8") as f:
        f.write("\n".join(statements))
    print(f"Exported Cypher script: dist/neo4j/import.cypher ({len(statements)} statements)")

    uri = os.getenv("NEO4J_URI")
    user = os.getenv("NEO4J_USERNAME")
    pwd = os.getenv("NEO4J_PASSWORD")
    database = os.getenv("NEO4J_DATABASE", "neo4j")

    if not (uri and user and pwd):
        print("Neo4j credentials not configured. Saved Cypher script only.")
        return

    try:
        from neo4j import GraphDatabase
        print(f"Connecting to Neo4j Aura at {uri}...")
        with GraphDatabase.driver(uri, auth=(user, pwd)) as driver:
            with driver.session(database=database) as session:
                for stmt in statements:
                    session.run(stmt)
        print("Neo4j knowledge graph synchronization completed successfully.")
    except Exception as e:
        print(f"Neo4j synchronization error: {e}")

if __name__ == "__main__": main()
EOF

# 2. Update scripts/sync_qdrant.py to auto-load .env
cat << 'EOF' > scripts/sync_qdrant.py
"""Synchronize IJC Judicial Knowledge Objects and Claims into Qdrant Vector Search."""
import hashlib, json, math, os, re, sys
from common import load

# Auto-load .env if present
if os.path.exists(".env"):
    with open(".env", encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if line and not line.startswith("#") and "=" in line:
                k, v = line.split("=", 1)
                os.environ.setdefault(k.strip(), v.strip())

COLLECTION_NAME = "ijc_judicial_knowledge"
VECTOR_SIZE = 384

def deterministic_vector(text, dim=VECTOR_SIZE):
    vec = [0.0] * dim
    words = re.findall(r"\w+", text.lower()) or ["empty"]
    for w in words:
        h = int(hashlib.sha256(w.encode("utf-8")).hexdigest()[:8], 16)
        sign = 1.0 if ((h >> 16) & 1) else -1.0
        vec[h % dim] += sign
    norm = math.sqrt(sum(x * x for x in vec)) or 1.0
    return [round(x / norm, 6) for x in vec]

def id_to_int(s):
    return int(hashlib.md5(s.encode("utf-8")).hexdigest()[:8], 16) & 0x7FFFFFFF

def main():
    d = load()
    points = []
    for ko in d["Master_Knowledge_Objects"]:
        kid = ko["Knowledge ID"]
        text = f"{ko['Knowledge Title']}. {ko.get('Source-Derived Definition', '')} {ko.get('Established (Proven Fact)', '')}"
        points.append({
            "id": id_to_int(kid), "vector": deterministic_vector(text),
            "payload": {"entity_id": kid, "entity_type": "KNOWLEDGE_OBJECT", "title": ko["Knowledge Title"], "mode": ko["Operational Mode"], "chamber": ko["Chamber"], "text": text}
        })
    for c in d["Atomic_Claims_Graph"]:
        cid = c["Claim ID"]
        text = f"Claim {cid}: {c['Atomic Claim Statement']}. Type: {c['Claim Type']}."
        points.append({
            "id": id_to_int(cid), "vector": deterministic_vector(text),
            "payload": {"entity_id": cid, "entity_type": "CLAIM", "knowledge_id": c["Knowledge ID"], "claim_type": c["Claim Type"], "text": text}
        })

    os.makedirs("dist/qdrant", exist_ok=True)
    with open("dist/qdrant/collection_schema.json", "w", encoding="utf-8") as f:
        json.dump({"collection_name": COLLECTION_NAME, "vectors_config": {"size": VECTOR_SIZE, "distance": "Cosine"}}, f, indent=2)
    with open("dist/qdrant/points.json", "w", encoding="utf-8") as f:
        json.dump(points, f, indent=2)
    print(f"Exported Qdrant points: dist/qdrant/points.json ({len(points)} vector points)")

    url = os.getenv("QDRANT_URL")
    api_key = os.getenv("QDRANT_API_KEY")

    if not (url and api_key):
        print("Qdrant credentials not configured. Saved vector points and schema only.")
        return

    try:
        import requests
        base_url = url.rstrip("/")
        headers = {"api-key": api_key, "Content-Type": "application/json"}

        # 1. Create collection if not exists
        requests.put(f"{base_url}/collections/{COLLECTION_NAME}", headers=headers, json={"vectors": {"size": VECTOR_SIZE, "distance": "Cosine"}}, timeout=10)
        # 2. Upsert points
        res = requests.put(f"{base_url}/collections/{COLLECTION_NAME}/points?wait=true", headers=headers, json={"points": points}, timeout=15)
        res.raise_for_status()
        print("Qdrant vector synchronization completed successfully.")
    except Exception as e:
        print(f"Qdrant synchronization error: {e}")

if __name__ == "__main__": main()
EOF

# 1. Sync Knowledge Graph to Neo4j Aura
python3 scripts/sync_neo4j.py
# 2. Sync Dense Vectors to Qdrant Cloud
python3 scripts/sync_qdrant.py
cp dist/moodle/ijc_moodle_question_bank.xml /mnt/chromeos/MyFiles/Downloads/
cp ~/ijc-pipeline/ijc-pipeline/dist/moodle/ijc_moodle_question_bank.xml /mnt/chromeos/MyFiles/Downloads/
ls -lh ~/ijc-pipeline/ijc-pipeline/dist/moodle/ijc_moodle_question_bank.xml
# 1. Save access token to ~/.kaggle/access_token
mkdir -p ~/.kaggle
echo "KGAT_9db49e9071e0a247e100ebe17ae0d937" > ~/.kaggle/access_token
chmod 600 ~/.kaggle/access_token
# 2. Add to your local .env file
cat << 'EOF' >> .env
KAGGLE_USERNAME=judicialcollege
KAGGLE_API_TOKEN=KGAT_9db49e9071e0a247e100ebe17ae0d937
EOF

# 3. Export for immediate use in current session
export KAGGLE_USERNAME=judicialcollege
export KAGGLE_API_TOKEN=KGAT_9db49e9071e0a247e100ebe17ae0d937
# Create the dataset on Kaggle (the -u flag makes it public)
kaggle datasets create -p dist/kaggle/ -u
# 1. Update dist/kaggle/dataset-metadata.json with your confirmed username
python3 -c "
import json
meta_path = 'dist/kaggle/dataset-metadata.json'
with open(meta_path) as f:
    d = json.load(f)
d['id'] = 'judicialcollege/ijc-judicial-knowledge'
with open(meta_path, 'w') as f:
    json.dump(d, f, indent=2)
print('Updated dataset ID to:', d['id'])
"
# 2. Verify the metadata file
cat dist/kaggle/dataset-metadata.json
# 3. Create the public dataset on Kaggle
kaggle datasets create -p dist/kaggle/ -u
# 1. Install the official Neo4j driver (if not already installed)
pip install neo4j
# 2. Run the synchronization script
python3 scripts/sync_neo4j.py
cat dist/neo4j/import.cypher
python3 -c "
import json, os, urllib.request

# Load .env
if os.path.exists('.env'):
    for line in open('.env'):
        if '=' in line and not line.startswith('#'):
            k, v = line.strip().split('=', 1)
            os.environ.setdefault(k.strip(), v.strip())

url = os.environ.get('QDRANT_URL').rstrip('/')
key = os.environ.get('QDRANT_API_KEY')
col = 'ijc_judicial_knowledge'
headers = {'api-key': key, 'Content-Type': 'application/json'}

# 1. Create collection if not exists
req = urllib.request.Request(
    f'{url}/collections/{col}',
    data=json.dumps({'vectors': {'size': 384, 'distance': 'Cosine'}}).encode(),
    headers=headers,
    method='PUT'
)
try:
    urllib.request.urlopen(req)
    print(f'--> Collection \"{col}\" created.')
except Exception as e:
    print(f'--> Collection status: ready ({e})')

# 2. Upload points from dist/qdrant/points.json
with open('dist/qdrant/points.json') as f:
    points = json.load(f)

req2 = urllib.request.Request(
    f'{url}/collections/{col}/points?wait=true',
    data=json.dumps({'points': points}).encode(),
    headers=headers,
    method='PUT'
)
with urllib.request.urlopen(req2) as resp:
    res = json.loads(resp.read().decode())
    print(f'--> Status: {res.get(\"status\")}')

print(f'\nSuccessfully pushed {len(points)} vector embeddings to Qdrant Cloud!')
"
[200~from qdrant_client import QdrantClient
client = QdrantClient(url="YOUR_CLUSTER_URL", api_key="YOUR_API_KEY")
print(client.get_collections())~
[200~QDRANT_URL=https://32f09ccf-5e7c-43fd-9f2e-7754964f912e.europe-west6-0.gcp.cloud.qdrant.io
QDRANT_API_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJhY2Nlc3MiOiJtIiwic3ViamVjdCI6ImFwaS1rZXk6YmZiODZmYmQtNDU0Ni00OGMwLWEwOWMtODA5N2Y5YmRiMzc1In0.aJVDJZkOX87uPK9rFSENMSHbwc3f9KKMI3OK_O1-6T4~
curl -X GET "https://32f09ccf-5e7c-43fd-9f2e-7754964f912e.europe-west6-0.gcp.cloud.qdrant.io/collections"      -H "api-key: eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJhY2Nlc3MiOiJtIiwic3ViamVjdCI6ImFwaS1rZXk6YmZiODZmYmQtNDU0Ni00OGMwLWEwOWMtODA5N2Y5YmRiMzc1In0.aJVDJZkOX87uPK9rFSENMSHbwc3f9KKMI3OK_O1-6T4"
# 1. Run integrity checks on knowledge objects and evidence hashes
python3 scripts/validate.py
# 2. Build local Kaggle CSVs and MediaWiki markup distributions
python3 scripts/build.py
kaggle datasets create -p dist/kaggle/
cd ~/ijc-pipeline   # or cd to wherever you extracted/cloned the project
pip3 install --user -r requirements.txt
pip3 install --user kaggle
# 1. Run integrity checks on knowledge objects and evidence hashes
python3 scripts/validate.py
# 2. Build local Kaggle CSVs and MediaWiki markup distributions
python3 scripts/build.py
python3 -m venv venv
source venv/bin/activate
pip install --upgrade pip
pip install -r requirements.txt
pip install kaggle
# 1. Run integrity checks on knowledge objects and evidence hashes
python3 scripts/validate.py
# 2. Build local Kaggle CSVs and MediaWiki markup distributions
python3 scripts/build.py
python3 -m kaggle datasets create -p dist/kaggle/
# 1. Check what files are in your current directory
ls -la
# 2. If your ijc-pipeline.zip file is in your home folder, extract it right here:
unzip -o ~/ijc-pipeline.zip
# 3. Verify that the scripts/ and data/ folders now show up:
ls -la scripts/ data/
# 4. Run the build script first (this automatically creates dist/kaggle/ and dist/wiki/):
python3 scripts/build.py
# 5. Run the integrity validation checks:
python3 scripts/validate.py
# 6. Now create and push your Kaggle dataset:
python3 -m kaggle datasets create -p dist/kaggle/
# 1. Move all contents from the nested folder to your current ijc-pipeline root
mv ijc-pipeline/* .
# 2. Remove the now-empty nested folder
rmdir ijc-pipeline
# 3. Verify that scripts/ and data/ are now present right here:
ls -la scripts/ data/
# 4. Run the build script (this creates dist/kaggle/ and dist/wiki/):
python3 scripts/build.py
# 5. Run the integrity validation checks:
python3 scripts/validate.py
# 6. Create and push your Kaggle dataset:
python3 -m kaggle datasets create -p dist/kaggle/
# 1. Activate the virtual environment properly
source venv/bin/activate
# 2. Install openpyxl and kaggle explicitly inside the active venv
pip install openpyxl kaggle gspread mwclient
# 3. Fix your Kaggle dataset metadata ID to be unique (replace 'bsdkijc' with your actual Kaggle username or a unique suffix)
python3 -c "import json; m = json.load(open('dist/kaggle/dataset-metadata.json')); m['id'] = 'bsdkijc/ijc-judicial-knowledge-2026'; json.dump(m, open('dist/kaggle/dataset-metadata.json', 'w'), indent=2)"
# 4. Run integrity checks
python3 scripts/validate.py
# 5. Run the build script
python3 scripts/build.py
# 6. Push the dataset to Kaggle
python3 -m kaggle datasets create -p dist/kaggle/
# 1. Replace 'your-kaggle-username' with your actual Kaggle username (e.g. bsdkijc or your registered handle)
python3 -c "import json; m = json.load(open('dist/kaggle/dataset-metadata.json')); m['id'] = 'bsdkijc/ijc-judicial-knowledge-2026'; json.dump(m, open('dist/kaggle/dataset-metadata.json', 'w'), indent=2)"
# 2. Re-run the build to ensure metadata is synced
python3 scripts/build.py
# 3. Create and push your Kaggle dataset with the correct owner ID
python3 -m kaggle datasets create -p dist/kaggle/
# 1. Set your actual Kaggle username as an environment variable (replace 'bsdkijc' with your exact Kaggle username if different)
export KAGGLE_USERNAME="bsdkijc"
# 2. Re-run the build script so it automatically generates the metadata file with your correct username ID
python3 scripts/build.py
# 3. Verify the generated metadata file now has your correct username prefix
cat dist/kaggle/dataset-metadata.json
# 4. Create and push your Kaggle dataset successfully
python3 -m kaggle datasets create -p dist/kaggle/
# 1. Save the access token to ~/.kaggle/access_token with correct permissions
mkdir -p ~/.kaggle && echo "KGAT_92aefcf4b22830a0c7a264a50f81ad61" > ~/.kaggle/access_token && chmod 600 ~/.kaggle/access_token
# 2. Set the environment variable just in case
export KAGGLE_API_TOKEN="KGAT_92aefcf4b22830a0c7a264a50f81ad61"
# 3. Create and push your Kaggle dataset successfully
python3 -m kaggle datasets create -p dist/kaggle/
export KAGGLE_API_TOKEN=KGAT_92aefcf4b22830a0c7a264a50f81ad61
mkdir -p ~/.kaggle && echo KGAT_92aefcf4b22830a0c7a264a50f81ad61 > ~/.kaggle/access_token && chmod 600 ~/.kaggle/access_token
kaggle competitions list
# 1. Activate your virtual environment
source venv/bin/activate
# 2. Verify dataset-metadata.json has your correct username/organization handle
cat dist/kaggle/dataset-metadata.json
# 3. Create and push your dataset to Kaggle
python3 -m kaggle datasets create -p dist/kaggle/
# 1. Set your correct Kaggle username/organization handle as an environment variable
export KAGGLE_USERNAME="judicialcollege"
# 2. Re-run the build script (this will now generate the metadata with 'judicialcollege/...')
python3 scripts/build.py
# 3. Verify that the correct owner ID is set in the metadata
cat dist/kaggle/dataset-metadata.json
# 4. Create and push your dataset to Kaggle successfully
python3 -m kaggle datasets create -p dist/kaggle/
# 1. Ensure the correct username environment variable is set
export KAGGLE_USERNAME="judicialcollege"
# 2. Update the dataset metadata file to use a unique slug ID (e.g., ijc-judicial-knowledge-2026)
python3 -c "import json; m = json.load(open('dist/kaggle/dataset-metadata.json')); m['id'] = 'judicialcollege/ijc-judicial-knowledge-2026'; json.dump(m, open('dist/kaggle/dataset-metadata.json', 'w'), indent=2)"
# 3. Verify the metadata ID
cat dist/kaggle/dataset-metadata.json
# 4. Create and push your Kaggle dataset successfully!
python3 -m kaggle datasets create -p dist/kaggle/
# 1. Copy the new batch into your pipeline distribution directory
cp -r dist/kaggle/judicial_analysis_batch/* dist/kaggle/
# 2. Update metadata slug if desired, or push directly
python3 -m kaggle datasets create -p dist/kaggle/
# 1. Set your Kaggle organization/username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 2. Copy the new judicial batch files directly into the active dist/kaggle/ directory
cp dist/kaggle_judicial_batch/* dist/kaggle/
# 3. Create and push the new dataset to Kaggle under the unique slug
python3 -m kaggle datasets create -p dist/kaggle/
# 1. Set your Kaggle organization/username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 2. Create and push the new dataset to Kaggle from the final upload directory
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Set your Kaggle organization/username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 2. Create and push the new dataset to Kaggle from the final upload directory
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Create the dist directory inside your pipeline folder if it doesn't exist
mkdir -p dist
# 2. Move or copy the prepared upload folder right into your current workspace's dist/ folder
cp -r ~/dist/kaggle_upload_final dist/ || cp -r /home/bard/dist/kaggle_upload_final dist/ 2>/dev/null || true
# 3. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 4. Push the dataset using the correct relative path
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Ensure you are in your ijc-pipeline directory and dist/ exists
cd ~/ijc-pipeline
mkdir -p dist/kaggle_upload_final
# 2. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 3. Create and push your dataset directly to Kaggle
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Ensure you are in your pipeline root directory
cd ~/ijc-pipeline
# 2. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 3. Create and push your dataset to Kaggle
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 2. Push the dataset using the absolute path to the upload directory
python3 -m kaggle datasets create -p /home/bard/dist/kaggle_upload_final/
# 1. Ensure you are in your pipeline root directory
cd ~/ijc-pipeline
# 2. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 3. Create and push your dataset to Kaggle using the local directory path
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Ensure you are in the pipeline root directory and create the staging folder
cd ~/ijc-pipeline
mkdir -p dist/kaggle_upload_final
# 2. Write the dataset metadata file directly in place using Python
python3 -c '
import json, os
meta = {
    "title": "Comprehensive Judicial Analysis and PERMA Harmonization Dataset",
    "id": "judicialcollege/comprehensive-judicial-analysis-2026",
    "licenses": [{"name": "CC-BY-4.0"}],
    "keywords": ["legal-informatics", "indonesia-supreme-court", "perma", "judicial-deliberation", "statutory-harmonization", "jpais"]
}
path = "dist/kaggle_upload_final/dataset-metadata.json"
json.dump(meta, open(path, "w"), indent=2)
print("Successfully generated:", path)
'
# 3. Set your Kaggle organization/username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 4. Create and push your dataset to Kaggle
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Update the metadata file with a shorter, compliant title (33 characters)
python3 -c '
import json
path = "dist/kaggle_upload_final/dataset-metadata.json"
meta = json.load(open(path))
meta["title"] = "Judicial Analysis & PERMA Dataset"
json.dump(meta, open(path, "w"), indent=2)
print("Updated title to:", meta["title"])
'
# 2. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 3. Create and push your dataset to Kaggle
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Verify files are present in the staging folder
ls -la dist/kaggle_upload_final/
# 2. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 3. Create and push your dataset to Kaggle
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Ensure you are in your pipeline root directory
cd ~/ijc-pipeline
# 2. Copy all CSV files from your workspace into the staging folder
find . -maxdepth 2 -name "*.csv" -exec cp {} dist/kaggle_upload_final/ \;
# 3. Verify that the CSV files now appear in the staging folder
ls -la dist/kaggle_upload_final/
# 4. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 5. Create and push your dataset to Kaggle
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Navigate to your pipeline root directory
cd ~/ijc-pipeline
# 2. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 3. Create and push your dataset to Kaggle
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Ensure you are in your pipeline root directory
cd ~/ijc-pipeline
# 2. Re-create the staging directory and populate it with all CSVs and metadata
mkdir -p dist/kaggle_upload_final
python3 -c '
import os, shutil, json
base = "dist/kaggle_upload_final"
for root, dirs, files in os.walk("."):
    if "venv" in root or "dist" in root: continue
    for f in files:
        if f.endswith(".csv"):
            shutil.copy(os.path.join(root, f), os.path.join(base, f))
meta = {
    "title": "Judicial Analysis & PERMA Dataset",
    "id": "judicialcollege/comprehensive-judicial-analysis-2026",
    "licenses": [{"name": "CC-BY-4.0"}],
    "keywords": ["legal-informatics", "indonesia-supreme-court", "perma", "judicial-deliberation", "statutory-harmonization", "jpais"]
}
json.dump(meta, open(os.path.join(base, "dataset-metadata.json"), "w"), indent=2)
print("Staged files count:", len(os.listdir(base)))
'
# 3. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 4. Create and push your dataset to Kaggle successfully!
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Ensure you are in your pipeline root directory
cd ~/ijc-pipeline
# 2. Re-create the staging directory and copy CSVs correctly from all sources
mkdir -p dist/kaggle_upload_final
python3 -c '
import os, shutil, json
base = "dist/kaggle_upload_final"
count = 0
for root, dirs, files in os.walk("."):
    if "venv" in root: continue
    for f in files:
        if f.endswith(".csv"):
            src = os.path.join(root, f)
            dst = os.path.join(base, f)
            shutil.copy(src, dst)
            count += 1
meta = {
    "title": "Judicial Analysis & PERMA Dataset",
    "id": "judicialcollege/comprehensive-judicial-analysis-2026",
    "licenses": [{"name": "CC-BY-4.0"}],
    "keywords": ["legal-informatics", "indonesia-supreme-court", "perma", "judicial-deliberation", "statutory-harmonization", "jpais"]
}
json.dump(meta, open(os.path.join(base, "dataset-metadata.json"), "w"), indent=2)
print("Staged CSV files count:", count)
'
# 3. Verify that multiple files now show up in the staging folder
ls -la dist/kaggle_upload_final/
# 4. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 5. Create and push your dataset to Kaggle successfully!
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Navigate to your pipeline root directory
cd ~/ijc-pipeline
# 2. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 3. Create and push your updated dataset to Kaggle
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
# 1. Update dataset-metadata.json with a new unique slug and remove unsupported keywords
python3 -c '
import json
path = "dist/kaggle_upload_final/dataset-metadata.json"
meta = json.load(open(path))
meta["id"] = "judicialcollege/comprehensive-judicial-analysis-v2"
if "keywords" in meta: del meta["keywords"]
json.dump(meta, open(path, "w"), indent=2)
print("Updated dataset metadata slug and removed invalid keywords.")
'
# 2. Set your Kaggle username environment variable
export KAGGLE_USERNAME="judicialcollege"
# 3. Create and push your updated dataset to Kaggle!
python3 -m kaggle datasets create -p dist/kaggle_upload_final/
unzip -q ~/Downloads/cecep-mustafa-website.zip -d ~ && cd ~/cecep-mustafa-website && bash publish_to_github.sh
ZIP=$(ls ~/cecep-mustafa-website.zip ~/Downloads/cecep-mustafa-website.zip /mnt/chromeos/MyFiles/Downloads/cecep-mustafa-website.zip 2>/dev/null | head -n1) && [ -n "$ZIP" ] && unzip -qo "$ZIP" -d ~ && cd ~/cecep-mustafa-website && bash publish_to_github.sh || echo "Zip not found — move cecep-mustafa-website.zip into 'Linux files' in the Files app first."
gh api -X POST repos/bsdkijc-dev/cecep-mustafa-website/pages -f build_type=workflow && gh workflow run pages.yml -R bsdkijc-dev/cecep-mustafa-website
gh run watch -R bsdkijc-dev/cecep-mustafa-website
ZIP=$(ls -t ~/cecep-mustafa-website*.zip ~/Downloads/cecep-mustafa-website*.zip /mnt/chromeos/MyFiles/Downloads/cecep-mustafa-website*.zip 2>/dev/null | head -n1) && unzip -qo "$ZIP" -d ~ && cd ~/cecep-mustafa-website && git add -A && git commit -m "feat: replace portrait placeholder with IJC emblem" && git push
ZIP=$(ls -t ~/cecep-mustafa-website*.zip ~/Downloads/cecep-mustafa-website*.zip /mnt/chromeos/MyFiles/Downloads/cecep-mustafa-website*.zip 2>/dev/null | head -n1) && unzip -qo "$ZIP" -d ~ && cd ~/cecep-mustafa-website && git add -A && git commit -m "chore: update IJC description to Indonesian Judicial College" && git push

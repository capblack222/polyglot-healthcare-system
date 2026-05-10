"""
neo4j_loader.py
---------------
Loads the medical knowledge graph into Neo4j using the official Python driver.
Useful if you want to run the seed from Python (e.g., in a Docker-based setup
or a FastAPI startup routine) instead of copy-pasting Cypher into Neo4j Browser.

Usage:
    pip install neo4j
    python neo4j_loader.py

Environment variables (override defaults as needed):
    NEO4J_URI      — bolt://localhost:7687
    NEO4J_USER     — neo4j
    NEO4J_PASSWORD — your password
"""

import os
from neo4j import GraphDatabase

URI      = os.getenv("NEO4J_URI",      "bolt://localhost:7687")
USER     = os.getenv("NEO4J_USER",     "neo4j")
PASSWORD = os.getenv("NEO4J_PASSWORD", "password")

# ----------------------------------------------------------------
# All Cypher statements — same logic as neo4j_seed.cypher, split
# into discrete transactions so errors are easier to diagnose.
# ----------------------------------------------------------------

SYMPTOMS = [
    ("s1",  "Fever"),
    ("s2",  "Cough"),
    ("s3",  "Shortness of Breath"),
    ("s4",  "Chest Pain"),
    ("s5",  "Fatigue"),
    ("s6",  "Headache"),
    ("s7",  "Wheezing"),
    ("s8",  "Frequent Urination"),
    ("s9",  "Excessive Thirst"),
    ("s10", "Joint Pain"),
    ("s11", "Rash"),
    ("s12", "Nausea"),
    ("s13", "Confusion"),
    ("s14", "Palpitations"),
    ("s15", "Swollen Lymph Nodes"),
]

LAB_TESTS = [
    ("l1", "Complete Blood Count",          "CBC"),
    ("l2", "Basic Metabolic Panel",          "BMP"),
    ("l3", "Hemoglobin A1c",                 "HbA1c"),
    ("l4", "Chest X-Ray",                    "CXR"),
    ("l5", "Spirometry",                     "PFT"),
    ("l6", "Lipid Panel",                    "LP"),
    ("l7", "Thyroid Stimulating Hormone",    "TSH"),
    ("l8", "Electrocardiogram",              "ECG"),
]

MEDICATIONS = [
    ("m1",  "Lisinopril",      "ACE Inhibitor",             "oral"),
    ("m2",  "Metformin",       "Biguanide",                 "oral"),
    ("m3",  "Atorvastatin",    "Statin",                    "oral"),
    ("m4",  "Albuterol",       "Beta-2 Agonist",            "inhaled"),
    ("m5",  "Warfarin",        "Anticoagulant",             "oral"),
    ("m6",  "Amoxicillin",     "Penicillin Antibiotic",     "oral"),
    ("m7",  "Ibuprofen",       "NSAID",                     "oral"),
    ("m8",  "Prednisone",      "Corticosteroid",            "oral"),
    ("m9",  "Metoprolol",      "Beta Blocker",              "oral"),
    ("m10", "Amlodipine",      "Calcium Channel Blocker",   "oral"),
    ("m11", "Levothyroxine",   "Thyroid Hormone",           "oral"),
    ("m12", "Aspirin",         "NSAID / Antiplatelet",      "oral"),
    ("m13", "Insulin Glargine","Long-Acting Insulin",       "injection"),
    ("m14", "Fluticasone",     "Inhaled Corticosteroid",    "inhaled"),
    ("m15", "Ciprofloxacin",   "Fluoroquinolone",           "oral"),
    ("m16", "Simvastatin",     "Statin",                    "oral"),
    ("m17", "Furosemide",      "Loop Diuretic",             "oral"),
    ("m18", "Clopidogrel",     "Antiplatelet",              "oral"),
]

DISEASES = [
    ("d1",  "Hypertension",          "I10",  "Cardiovascular"),
    ("d2",  "Type 2 Diabetes",       "E11",  "Endocrine"),
    ("d3",  "Asthma",                "J45",  "Respiratory"),
    ("d4",  "Pneumonia",             "J18",  "Respiratory"),
    ("d5",  "Atrial Fibrillation",   "I48",  "Cardiovascular"),
    ("d6",  "Heart Failure",         "I50",  "Cardiovascular"),
    ("d7",  "Hypothyroidism",        "E03",  "Endocrine"),
    ("d8",  "Rheumatoid Arthritis",  "M06",  "Autoimmune"),
    ("d9",  "Coronary Artery Disease","I25", "Cardiovascular"),
    ("d10", "COPD",                  "J44",  "Respiratory"),
    ("d11", "Urinary Tract Infection","N39", "Infectious"),
    ("d12", "Sepsis",                "A41",  "Infectious"),
    ("d13", "Lupus",                 "M32",  "Autoimmune"),
    ("d14", "Hyperlipidemia",        "E78",  "Metabolic"),
    ("d15", "Migraine",              "G43",  "Neurological"),
]

PRESENTS_WITH = [
    ("d1","s6"),("d1","s14"),("d1","s5"),
    ("d2","s8"),("d2","s9"),("d2","s5"),
    ("d3","s7"),("d3","s2"),("d3","s3"),
    ("d4","s1"),("d4","s2"),("d4","s3"),("d4","s4"),
    ("d5","s14"),("d5","s3"),("d5","s5"),
    ("d6","s3"),("d6","s5"),("d6","s4"),
    ("d7","s5"),("d7","s6"),
    ("d8","s10"),("d8","s5"),("d8","s11"),
    ("d9","s4"),("d9","s3"),("d9","s5"),
    ("d10","s2"),("d10","s3"),("d10","s7"),
    ("d11","s8"),("d11","s1"),("d11","s12"),
    ("d12","s1"),("d12","s13"),("d12","s3"),("d12","s12"),
    ("d13","s11"),("d13","s10"),("d13","s5"),("d13","s15"),
    ("d15","s6"),("d15","s12"),
]

TREATED_BY = [
    ("d1","m1"),("d1","m9"),("d1","m10"),("d1","m17"),
    ("d2","m2"),("d2","m13"),
    ("d3","m4"),("d3","m14"),("d3","m8"),
    ("d4","m6"),("d4","m15"),
    ("d5","m5"),("d5","m9"),
    ("d6","m1"),("d6","m9"),("d6","m17"),
    ("d7","m11"),
    ("d8","m7"),("d8","m8"),
    ("d9","m12"),("d9","m3"),("d9","m9"),
    ("d10","m4"),("d10","m8"),
    ("d11","m15"),("d11","m6"),
    ("d14","m3"),("d14","m16"),
]

REQUIRES_TEST = [
    ("d1","l2"),("d1","l8"),
    ("d2","l3"),("d2","l2"),
    ("d3","l5"),
    ("d4","l4"),("d4","l1"),
    ("d5","l8"),
    ("d6","l8"),("d6","l1"),
    ("d7","l7"),
    ("d9","l6"),("d9","l8"),
    ("d10","l5"),("d10","l4"),
    ("d12","l1"),("d12","l2"),
    ("d14","l6"),
]

INTERACTS_WITH = [
    ("m5","m12","major",   "Concurrent use significantly increases bleeding risk; avoid unless benefits outweigh risks"),
    ("m5","m7", "major",   "NSAIDs inhibit platelet function and displace warfarin from plasma proteins, raising INR unpredictably"),
    ("m5","m15","major",   "Ciprofloxacin inhibits warfarin metabolism, leading to supratherapeutic INR and hemorrhage risk"),
    ("m9","m10","moderate","Additive blood-pressure lowering effect; monitor for symptomatic hypotension"),
    ("m12","m18","moderate","Dual antiplatelet therapy increases bleeding risk; indicated post-ACS but requires close monitoring"),
    ("m16","m15","moderate","Fluoroquinolones inhibit statin metabolism, raising myopathy and rhabdomyolysis risk"),
    ("m1","m17","moderate","Combined ACE inhibitor and loop diuretic can cause acute hypotension, especially on initiation"),
]

CONTRAINDICATED_IN = [
    ("m7","d6","NSAIDs promote sodium and water retention, reducing diuretic efficacy and worsening cardiac output"),
    ("m7","d1","NSAIDs antagonize antihypertensive therapy and directly elevate blood pressure"),
    ("m2","d12","Impaired perfusion in sepsis increases lactic acidosis risk with metformin; hold immediately"),
    ("m12","d3","Aspirin inhibits COX-1, shunting arachidonic acid toward leukotrienes, triggering bronchospasm in susceptible patients"),
    ("m8","d2","Corticosteroids antagonize insulin action and promote hepatic gluconeogenesis, causing steroid-induced hyperglycemia"),
    ("m17","d2","Loop diuretics can impair insulin secretion and worsen glycemic control"),
]


def load_graph(driver):
    with driver.session() as session:

        print("Clearing existing graph...")
        session.run("MATCH (n) DETACH DELETE n")

        print("Creating Symptom nodes...")
        for sid, name in SYMPTOMS:
            session.run("CREATE (:Symptom {id:$id, name:$name})", id=sid, name=name)

        print("Creating LabTest nodes...")
        for lid, name, abbr in LAB_TESTS:
            session.run("CREATE (:LabTest {id:$id, name:$name, abbreviation:$abbr})",
                        id=lid, name=name, abbr=abbr)

        print("Creating Medication nodes...")
        for mid, name, cls, form in MEDICATIONS:
            session.run("CREATE (:Medication {id:$id, name:$name, class:$cls, form:$form})",
                        id=mid, name=name, cls=cls, form=form)

        print("Creating Disease nodes...")
        for did, name, icd, cat in DISEASES:
            session.run("CREATE (:Disease {id:$id, name:$name, icd10:$icd, category:$cat})",
                        id=did, name=name, icd=icd, cat=cat)

        print("Creating PRESENTS_WITH relationships...")
        for did, sid in PRESENTS_WITH:
            session.run("""
                MATCH (d:Disease {id:$did}), (s:Symptom {id:$sid})
                CREATE (d)-[:PRESENTS_WITH]->(s)
            """, did=did, sid=sid)

        print("Creating TREATED_BY relationships...")
        for did, mid in TREATED_BY:
            session.run("""
                MATCH (d:Disease {id:$did}), (m:Medication {id:$mid})
                CREATE (d)-[:TREATED_BY]->(m)
            """, did=did, mid=mid)

        print("Creating REQUIRES_TEST relationships...")
        for did, lid in REQUIRES_TEST:
            session.run("""
                MATCH (d:Disease {id:$did}), (l:LabTest {id:$lid})
                CREATE (d)-[:REQUIRES_TEST]->(l)
            """, did=did, lid=lid)

        print("Creating INTERACTS_WITH relationships...")
        for m1, m2, severity, desc in INTERACTS_WITH:
            session.run("""
                MATCH (m1:Medication {id:$m1}), (m2:Medication {id:$m2})
                CREATE (m1)-[:INTERACTS_WITH {severity:$severity, description:$desc}]->(m2)
            """, m1=m1, m2=m2, severity=severity, desc=desc)

        print("Creating CONTRAINDICATED_IN relationships...")
        for mid, did, reason in CONTRAINDICATED_IN:
            session.run("""
                MATCH (m:Medication {id:$mid}), (d:Disease {id:$did})
                CREATE (m)-[:CONTRAINDICATED_IN {reason:$reason}]->(d)
            """, mid=mid, did=did, reason=reason)

        print("\nDone. Graph summary:")
        for label in ["Disease", "Medication", "Symptom", "LabTest"]:
            count = session.run(f"MATCH (n:{label}) RETURN count(n) AS c").single()["c"]
            print(f"  {label}: {count}")

        rel_count = session.run("MATCH ()-[r]->() RETURN count(r) AS c").single()["c"]
        print(f"  Total relationships: {rel_count}")


if __name__ == "__main__":
    driver = GraphDatabase.driver(URI, auth=(USER, PASSWORD))
    try:
        load_graph(driver)
    finally:
        driver.close()
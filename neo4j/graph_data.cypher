// graph_data.cypher

// -------------------------
// 1) Constraints
// -------------------------
CREATE CONSTRAINT disease_icd10 IF NOT EXISTS
FOR (d:Disease) REQUIRE d.icd10_code IS UNIQUE;

CREATE CONSTRAINT medication_rxnorm IF NOT EXISTS
FOR (m:Medication) REQUIRE m.rxnorm_code IS UNIQUE;

CREATE CONSTRAINT symptom_name IF NOT EXISTS
FOR (s:Symptom) REQUIRE s.name IS UNIQUE;

CREATE CONSTRAINT labtest_loinc IF NOT EXISTS
FOR (l:LabTest) REQUIRE l.loinc_code IS UNIQUE;

// Optional cleanup
MATCH (n)
DETACH DELETE n;

// Recreate constraints after cleanup if needed
CREATE CONSTRAINT disease_icd10 IF NOT EXISTS
FOR (d:Disease) REQUIRE d.icd10_code IS UNIQUE;

CREATE CONSTRAINT medication_rxnorm IF NOT EXISTS
FOR (m:Medication) REQUIRE m.rxnorm_code IS UNIQUE;

CREATE CONSTRAINT symptom_name IF NOT EXISTS
FOR (s:Symptom) REQUIRE s.name IS UNIQUE;

CREATE CONSTRAINT labtest_loinc IF NOT EXISTS
FOR (l:LabTest) REQUIRE l.loinc_code IS UNIQUE;

// -------------------------
// 2) Disease nodes
// -------------------------
UNWIND [
  {
    icd10_code: "I10",
    name: "Essential (primary) hypertension",
    category: "Circulatory system",
    course: "chronic",
    description: "Persistent elevated blood pressure"
  },
  {
    icd10_code: "E11",
    name: "Type 2 diabetes mellitus",
    category: "Endocrine",
    course: "chronic",
    description: "Insulin resistance with hyperglycemia"
  },
  {
    icd10_code: "J18.9",
    name: "Pneumonia, unspecified organism",
    category: "Respiratory",
    course: "acute",
    description: "Acute lower respiratory infection"
  }
] AS row
MERGE (d:Disease {icd10_code: row.icd10_code})
SET d.name = row.name,
    d.category = row.category,
    d.course = row.course,
    d.description = row.description;

// -------------------------
// 3) Medication nodes
// -------------------------
UNWIND [
  {
    rxnorm_code: "29046",
    name: "Lisinopril",
    drug_class: "ACE inhibitor",
    dosage_forms: ["tablet"],
    controlled_schedule: "none"
  },
  {
    rxnorm_code: "860975",
    name: "Metformin",
    drug_class: "Biguanide",
    dosage_forms: ["tablet", "extended release tablet"],
    controlled_schedule: "none"
  },
  {
    rxnorm_code: "197361",
    name: "Atorvastatin",
    drug_class: "NSAID",
    dosage_forms: ["tablet", "capsule", "suspension"],
    controlled_schedule: "none"
  },
  {
    rxnorm_code: "7980",
    name: "Ondansetron",
    drug_class: "Anticoagulant",
    dosage_forms: ["tablet"],
    controlled_schedule: "none"
  }
] AS row
MERGE (m:Medication {rxnorm_code: row.rxnorm_code})
SET m.name = row.name,
    m.drug_class = row.drug_class,
    m.dosage_forms = row.dosage_forms,
    m.controlled_schedule = row.controlled_schedule;

// -------------------------
// 4) Symptom nodes
// -------------------------
UNWIND [
  {
    name: "Headache",
    body_system: "Neurologic",
    severity_min: 1,
    severity_max: 10
  },
  {
    name: "Dyspnea",
    body_system: "Respiratory",
    severity_min: 1,
    severity_max: 10
  },
  {
    name: "Polyuria",
    body_system: "Genitourinary",
    severity_min: 1,
    severity_max: 10
  }
] AS row
MERGE (s:Symptom {name: row.name})
SET s.body_system = row.body_system,
    s.severity_min = row.severity_min,
    s.severity_max = row.severity_max;

// -------------------------
// 5) LabTest nodes
// -------------------------
UNWIND [
  {
    loinc_code: "4548-4",
    name: "Hemoglobin A1c",
    specimen: "Blood",
    normal_unit: "%"
  },
  {
    loinc_code: "8480-6",
    name: "Systolic blood pressure",
    specimen: "Arterial pressure",
    normal_unit: "mmHg"
  },
  {
    loinc_code: "8462-4",
    name: "Diastolic blood pressure",
    specimen: "Arterial pressure",
    normal_unit: "mmHg"
  }
] AS row
MERGE (l:LabTest {loinc_code: row.loinc_code})
SET l.name = row.name,
    l.specimen = row.specimen,
    l.normal_unit = row.normal_unit;

// -------------------------
// 6) INTERACTS_WITH
// -------------------------
UNWIND [
  {
    rx1: "197361",
    rx2: "7980",
    severity: "major",
    description: "Ibuprofen may increase bleeding risk when combined with warfarin"
  },
  {
    rx1: "7980",
    rx2: "197361",
    severity: "major",
    description: "Warfarin interaction with ibuprofen"
  }
] AS row
MATCH (m1:Medication {rxnorm_code: row.rx1})
MATCH (m2:Medication {rxnorm_code: row.rx2})
MERGE (m1)-[r:INTERACTS_WITH]->(m2)
SET r.severity = row.severity,
    r.description = row.description;

// -------------------------
// 7) TREATED_BY
// -------------------------
UNWIND [
  { icd10: "I10", rx: "29046", evidence_level: "high" },
  { icd10: "E11", rx: "860975", evidence_level: "high" },
  { icd10: "J18.9", rx: "197361", evidence_level: "moderate" }
] AS row
MATCH (d:Disease {icd10_code: row.icd10})
MATCH (m:Medication {rxnorm_code: row.rx})
MERGE (d)-[r:TREATED_BY]->(m)
SET r.evidence_level = row.evidence_level;

// -------------------------
// 8) CONTRAINDICATED_IN
// -------------------------
UNWIND [
  { rx: "197361", icd10: "I10", reason: "Use caution in uncontrolled hypertension" }
] AS row
MATCH (m:Medication {rxnorm_code: row.rx})
MATCH (d:Disease {icd10_code: row.icd10})
MERGE (m)-[r:CONTRAINDICATED_IN]->(d)
SET r.reason = row.reason;

// -------------------------
// 9) PRESENTS_WITH
// -------------------------
UNWIND [
  { icd10: "I10", symptom: "Headache", frequency: "common" },
  { icd10: "E11", symptom: "Polyuria", frequency: "common" },
  { icd10: "J18.9", symptom: "Dyspnea", frequency: "very_common" }
] AS row
MATCH (d:Disease {icd10_code: row.icd10})
MATCH (s:Symptom {name: row.symptom})
MERGE (d)-[r:PRESENTS_WITH]->(s)
SET r.frequency = row.frequency;

// -------------------------
// 10) EVALUATED_BY
// -------------------------
UNWIND [
  { icd10: "I10", loinc: "8480-6", purpose: "Monitor systolic blood pressure" },
  { icd10: "I10", loinc: "8462-4", purpose: "Monitor diastolic blood pressure" },
  { icd10: "E11", loinc: "4548-4", purpose: "Monitor glycemic control" }
] AS row
MATCH (d:Disease {icd10_code: row.icd10})
MATCH (l:LabTest {loinc_code: row.loinc})
MERGE (d)-[r:EVALUATED_BY]->(l)
SET r.purpose = row.purpose;
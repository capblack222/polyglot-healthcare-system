/* =========
   Nodes
   ========= */
MERGE (d1:Disease {icd10_code: "I10"})
  SET d1.name = "Essential (primary) hypertension",
      d1.category = "Circulatory system",
      d1.course = "chronic",
      d1.description = "Persistent elevated blood pressure";

MERGE (d2:Disease {icd10_code: "E11"})
  SET d2.name = "Type 2 diabetes mellitus",
      d2.category = "Endocrine",
      d2.course = "chronic",
      d2.description = "Insulin resistance with hyperglycemia";

MERGE (d3:Disease {icd10_code: "J18.9"})
  SET d3.name = "Pneumonia, unspecified organism",
      d3.category = "Respiratory",
      d3.course = "acute",
      d3.description = "Acute lower respiratory infection";

MERGE (m1:Medication {rxnorm_code: "29046"})
  SET m1.name = "Lisinopril",
      m1.drug_class = "ACE inhibitor",
      m1.dosage_forms = ["tablet"],
      m1.controlled_schedule = "none";

MERGE (m2:Medication {rxnorm_code: "860975"})
  SET m2.name = "Metformin",
      m2.drug_class = "Biguanide",
      m2.dosage_forms = ["tablet", "extended release tablet"],
      m2.controlled_schedule = "none";

MERGE (m3:Medication {rxnorm_code: "197361"})
  SET m3.name = "Ibuprofen",
      m3.drug_class = "NSAID",
      m3.dosage_forms = ["tablet", "capsule", "suspension"],
      m3.controlled_schedule = "none";

MERGE (m4:Medication {rxnorm_code: "7980"})
  SET m4.name = "Warfarin",
      m4.drug_class = "Anticoagulant",
      m4.dosage_forms = ["tablet"],
      m4.controlled_schedule = "none";

MERGE (s1:Symptom {name: "Headache"})
  SET s1.body_system = "Neurologic",
      s1.severity_min = 1,
      s1.severity_max = 10;

MERGE (s2:Symptom {name: "Dyspnea"})
  SET s2.body_system = "Respiratory",
      s2.severity_min = 1,
      s2.severity_max = 10;

MERGE (s3:Symptom {name: "Polyuria"})
  SET s3.body_system = "Genitourinary",
      s3.severity_min = 1,
      s3.severity_max = 10;

MERGE (l1:LabTest {loinc_code: "4548-4"})
  SET l1.name = "Hemoglobin A1c",
      l1.specimen = "Blood",
      l1.normal_unit = "%";

MERGE (l2:LabTest {loinc_code: "8480-6"})
  SET l2.name = "Systolic blood pressure",
      l2.specimen = "Arterial pressure",
      l2.normal_unit = "mmHg";

/* =========
   Required relationships
   ========= */
MERGE (m3)-[r1:INTERACTS_WITH]->(m4)
  SET r1.severity = "major",
      r1.description = "NSAIDs may increase bleeding risk with warfarin";

MERGE (m4)-[r2:INTERACTS_WITH]->(m3)
  SET r2.severity = "major",
      r2.description = "Warfarin interaction with ibuprofen";

MERGE (d1)-[r3:TREATED_BY]->(m1)
  SET r3.evidence_level = "high";

MERGE (d2)-[r4:TREATED_BY]->(m2)
  SET r4.evidence_level = "high";

MERGE (m3)-[r5:CONTRAINDICATED_IN]->(d1)
  SET r5.reason = "Use caution in uncontrolled hypertension";

MERGE (d1)-[r6:PRESENTS_WITH]->(s1)
  SET r6.frequency = "common";

MERGE (d2)-[r7:PRESENTS_WITH]->(s3)
  SET r7.frequency = "common";

MERGE (d3)-[r8:PRESENTS_WITH]->(s2)
  SET r8.frequency = "very_common";

MERGE (d1)-[r9:EVALUATED_BY]->(l2)
  SET r9.purpose = "monitor blood pressure";

MERGE (d2)-[r10:EVALUATED_BY]->(l1)
  SET r10.purpose = "monitor glycemic control";
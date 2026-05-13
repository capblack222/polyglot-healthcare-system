// =============================================================
// Neo4j Clinical Decision Support Queries
// File: neo4j/cypher_queries_final.cypher
//
// Written for the current graph_data.cypher schema.
// Required GP3 categories covered:
//   1. Drug interaction checking
//   2. Patient medication list interaction checking
//   3. Disease pathway / contraindication checking
//   4. Free-choice clinical traversal
// =============================================================


// -------------------------------------------------------------
// Query #1: Drug Interaction Checking for Warfarin
// Clinical Context: Warfarin is a high-risk anticoagulant. Clinicians
// need to identify medications that can cause major bleeding or INR
// changes before prescribing or renewing it.
// Graph Pattern: (:Medication)-[:INTERACTS_WITH]->(:Medication)
// Nodes Used: Medication
// Relationships Used: INTERACTS_WITH
// -------------------------------------------------------------
MATCH (m1:Medication {name: 'Warfarin'})
      -[i:INTERACTS_WITH]->(m2:Medication)
RETURN
    m1.name AS medication,
    m2.name AS interacts_with,
    i.severity AS severity,
    i.evidence_level AS evidence_level,
    i.description AS interaction_description
ORDER BY
    CASE i.severity
        WHEN 'contraindicated' THEN 1
        WHEN 'major' THEN 2
        WHEN 'moderate' THEN 3
        WHEN 'minor' THEN 4
        ELSE 5
    END,
    m2.name;

// Expected Output:
// One row per medication that interacts with Warfarin.
// Clinical Use Case:
// Supports medication safety review before ordering or renewing Warfarin.


// -------------------------------------------------------------
// Query #2: Patient Medication List Pairwise Interaction Check
// Clinical Context: A patient may have several active medications.
// This checks every pair in the medication list and returns only
// known interactions. Duplicate bidirectional matches are removed
// using medication_id ordering.
// Graph Pattern: (:Medication)-[:INTERACTS_WITH]->(:Medication)
// Nodes Used: Medication
// Relationships Used: INTERACTS_WITH
// -------------------------------------------------------------
WITH [
    'Warfarin',
    'Aspirin',
    'Ibuprofen',
    'Ciprofloxacin',
    'Metoprolol succinate',
    'Amlodipine',
    'Lisinopril',
    'Furosemide',
    'Prednisone'
] AS active_medications
MATCH (m1:Medication)-[i:INTERACTS_WITH]->(m2:Medication)
WHERE m1.name IN active_medications
  AND m2.name IN active_medications
  AND m1.medication_id < m2.medication_id
RETURN
    m1.name AS medication_1,
    m2.name AS medication_2,
    i.severity AS severity,
    i.evidence_level AS evidence_level,
    i.description AS interaction_description
ORDER BY
    CASE i.severity
        WHEN 'contraindicated' THEN 1
        WHEN 'major' THEN 2
        WHEN 'moderate' THEN 3
        WHEN 'minor' THEN 4
        ELSE 5
    END,
    medication_1,
    medication_2;

// Expected Output:
// One row per interacting medication pair from the active medication list.
// Clinical Use Case:
// This is the graph query behind a prescription safety workflow.


// -------------------------------------------------------------
// Query #3: Treatment Options for Type 2 Diabetes with Contraindications
// Clinical Context: Treatment options should show whether a medication
// is first-line and whether it has contraindications for other diseases.
// Graph Pattern:
// (:Disease)-[:TREATED_BY]->(:Medication)
// (:Medication)-[:CONTRAINDICATED_IN]->(:Disease)
// (:Medication)-[:MONITORS]->(:LabTest)
// Nodes Used: Disease, Medication, LabTest
// Relationships Used: TREATED_BY, CONTRAINDICATED_IN, MONITORS
// -------------------------------------------------------------
MATCH (d:Disease {name: 'Type 2 Diabetes'})
      -[t:TREATED_BY]->(m:Medication)
OPTIONAL MATCH (m)-[c:CONTRAINDICATED_IN]->(contra:Disease)
OPTIONAL MATCH (m)-[monitor:MONITORS]->(lab:LabTest)
RETURN
    d.name AS disease,
    d.icd10_code AS icd10_code,
    m.name AS treatment_option,
    m.drug_class AS drug_class,
    m.common_dosage AS common_dosage,
    t.evidence_level AS evidence_level,
    t.recommendation_strength AS recommendation_strength,
    t.first_line AS first_line,
    t.notes AS treatment_notes,
    collect(DISTINCT {
        contraindicated_condition: contra.name,
        warning_level: c.severity,
        reason: c.reason
    }) AS contraindication_warnings,
    collect(DISTINCT {
        test: lab.name,
        monitoring_frequency: monitor.monitoring_frequency,
        reason: monitor.reason
    }) AS monitoring_plan
ORDER BY
    first_line DESC,
    treatment_option;

// Expected Output:
// One row per treatment option for Type 2 Diabetes, including
// contraindication warnings and monitoring tests.
// Clinical Use Case:
// Helps compare treatment options while considering safety and monitoring.


// -------------------------------------------------------------
// Query #4: Proposed Medication Contraindication Check
// Clinical Context: Before prescribing a medication, clinicians should
// check whether it is contraindicated or requires caution for conditions
// already on the patient's problem list.
// Graph Pattern: (:Medication)-[:CONTRAINDICATED_IN]->(:Disease)
// Nodes Used: Medication, Disease
// Relationships Used: CONTRAINDICATED_IN
// -------------------------------------------------------------
WITH
    'Ibuprofen' AS proposed_medication,
    ['Heart Failure', 'Hypertension', 'Type 2 Diabetes'] AS patient_conditions
MATCH (m:Medication {name: proposed_medication})
      -[c:CONTRAINDICATED_IN]->(d:Disease)
WHERE d.name IN patient_conditions
RETURN
    m.name AS proposed_medication,
    d.name AS patient_condition,
    d.icd10_code AS icd10_code,
    c.severity AS warning_level,
    c.evidence_level AS evidence_level,
    c.reason AS reason
ORDER BY
    CASE c.severity
        WHEN 'contraindicated' THEN 1
        WHEN 'caution' THEN 2
        ELSE 3
    END,
    patient_condition;

// Expected Output:
// One row per patient condition that conflicts with the proposed medication.
// Clinical Use Case:
// Used during order entry to block or warn about unsafe medication choices.


// -------------------------------------------------------------
// Query #5: Symptom-Based Differential Diagnosis with Recommended Tests
// Clinical Context: When a patient reports symptoms, clinicians need
// a ranked list of possible diseases plus suggested diagnostic tests.
// Graph Pattern:
// (:Disease)-[:PRESENTS_WITH]->(:Symptom)
// (:Disease)-[:REQUIRES_TEST]->(:LabTest)
// (:Disease)-[:TREATED_BY]->(:Medication)
// Nodes Used: Disease, Symptom, LabTest, Medication
// Relationships Used: PRESENTS_WITH, REQUIRES_TEST, TREATED_BY
// -------------------------------------------------------------
WITH ['Chest Pain', 'Shortness of Breath', 'Fatigue'] AS reported_symptoms
MATCH (d:Disease)-[p:PRESENTS_WITH]->(s:Symptom)
WHERE s.name IN reported_symptoms
WITH
    d,
    collect(DISTINCT s.name) AS matched_symptoms,
    count(DISTINCT s) AS symptom_match_count
OPTIONAL MATCH (d)-[r:REQUIRES_TEST]->(l:LabTest)
OPTIONAL MATCH (d)-[t:TREATED_BY]->(m:Medication)
WHERE t.first_line = true
RETURN
    d.name AS possible_disease,
    d.icd10_code AS icd10_code,
    d.category AS category,
    d.chronicity AS chronicity,
    symptom_match_count,
    matched_symptoms,
    collect(DISTINCT {
        test: l.name,
        test_type: l.test_type,
        diagnostic_priority: r.diagnostic_priority,
        usage: r.usage
    }) AS recommended_tests,
    collect(DISTINCT {
        medication: m.name,
        drug_class: m.drug_class,
        evidence_level: t.evidence_level
    }) AS first_line_treatments
ORDER BY
    symptom_match_count DESC,
    possible_disease
LIMIT 10;

// Expected Output:
// Ranked possible diseases based on symptom overlap, with diagnostic tests
// and first-line treatments.
// Clinical Use Case:
// Demonstrates graph traversal for differential diagnosis support.


// -------------------------------------------------------------
// Query #6: Monitoring Requirements for a Medication
// Clinical Context: Some medications require lab monitoring for safety
// or effectiveness. This query returns recommended monitoring tests.
// Graph Pattern: (:Medication)-[:MONITORS]->(:LabTest)
// Nodes Used: Medication, LabTest
// Relationships Used: MONITORS
// -------------------------------------------------------------
MATCH (m:Medication {name: 'Metformin'})
      -[monitor:MONITORS]->(l:LabTest)
RETURN
    m.name AS medication,
    m.drug_class AS drug_class,
    l.name AS monitoring_test,
    l.test_type AS test_type,
    l.normal_range AS normal_range,
    monitor.monitoring_frequency AS monitoring_frequency,
    monitor.reason AS reason
ORDER BY
    l.name;

// Expected Output:
// One row per lab test used to monitor Metformin.
// Clinical Use Case:
// Helps providers understand follow-up testing requirements for medication safety.

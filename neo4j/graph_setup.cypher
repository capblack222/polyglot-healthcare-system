// -------------------------------------------------------------
// SECTION 1 - CONSTRAINTS
// (Enforces uniqueness; safe to re-run with IF NOT EXISTS)
// -------------------------------------------------------------
CREATE CONSTRAINT disease_icd10    IF NOT EXISTS FOR (d:Disease)    REQUIRE d.icd10_code    IS UNIQUE;
CREATE CONSTRAINT medication_id    IF NOT EXISTS FOR (m:Medication)  REQUIRE m.medication_id IS UNIQUE;
CREATE CONSTRAINT symptom_id       IF NOT EXISTS FOR (s:Symptom)     REQUIRE s.symptom_id    IS UNIQUE;
CREATE CONSTRAINT labtest_id       IF NOT EXISTS FOR (l:LabTest)     REQUIRE l.test_id       IS UNIQUE;

// -------------------------------------------------------------
// SECTION 2 - SECONDARY INDEXES
// (Speeds up MATCH by name, which is what every demo query uses)
// -------------------------------------------------------------
CREATE INDEX disease_name_idx    IF NOT EXISTS FOR (d:Disease)    ON (d.name);
CREATE INDEX medication_name_idx IF NOT EXISTS FOR (m:Medication)  ON (m.name);
CREATE INDEX symptom_name_idx    IF NOT EXISTS FOR (s:Symptom)     ON (s.name);
CREATE INDEX labtest_name_idx    IF NOT EXISTS FOR (l:LabTest)     ON (l.name);

// -------------------------------------------------------------
// SECTION 3 - CLEANUP
// Drop all nodes/relationships before re-seeding.
// Constraints and indexes survive DETACH DELETE.
// -------------------------------------------------------------
MATCH (n) DETACH DELETE n;

// =============================================================
// END OF SCRIPT
// =============================================================

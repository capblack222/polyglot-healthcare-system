// Neo4j Medical Knowledge Graph for Polyglot Healthcare Project
// Make sure to run graph_setup file first

// =============================================================
// SECTION 1 - SYMPTOM NODES
// =============================================================
CREATE (:Symptom {symptom_id: 301, name: 'Fever',               body_system: 'Systemic',         severity_range: 'mild-severe',     description: 'Elevated body temperature above normal range'});
CREATE (:Symptom {symptom_id: 302, name: 'Cough',               body_system: 'Respiratory',      severity_range: 'mild-moderate',   description: 'Forceful expulsion of air from the lungs'});
CREATE (:Symptom {symptom_id: 303, name: 'Shortness of Breath', body_system: 'Respiratory',      severity_range: 'mild-severe',     description: 'Difficulty breathing or dyspnea'});
CREATE (:Symptom {symptom_id: 304, name: 'Chest Pain',          body_system: 'Cardiovascular',   severity_range: 'moderate-severe', description: 'Pain or discomfort in the chest'});
CREATE (:Symptom {symptom_id: 305, name: 'Fatigue',             body_system: 'Systemic',         severity_range: 'mild-severe',     description: 'Persistent tiredness or lack of energy'});
CREATE (:Symptom {symptom_id: 306, name: 'Headache',            body_system: 'Neurological',     severity_range: 'mild-severe',     description: 'Pain or pressure in the head'});
CREATE (:Symptom {symptom_id: 307, name: 'Wheezing',            body_system: 'Respiratory',      severity_range: 'mild-severe',     description: 'High-pitched whistling sound during breathing'});
CREATE (:Symptom {symptom_id: 308, name: 'Frequent Urination',  body_system: 'Genitourinary',    severity_range: 'mild-moderate',   description: 'Increased frequency of urination'});
CREATE (:Symptom {symptom_id: 309, name: 'Excessive Thirst',    body_system: 'Systemic',         severity_range: 'mild-moderate',   description: 'Abnormally increased sensation of thirst'});
CREATE (:Symptom {symptom_id: 310, name: 'Joint Pain',          body_system: 'Musculoskeletal',  severity_range: 'mild-severe',     description: 'Pain, aching, or soreness in the joints'});
CREATE (:Symptom {symptom_id: 311, name: 'Rash',                body_system: 'Dermatological',   severity_range: 'mild-moderate',   description: 'Change in skin color or texture'});
CREATE (:Symptom {symptom_id: 312, name: 'Nausea',              body_system: 'Gastrointestinal', severity_range: 'mild-moderate',   description: 'Sensation of unease in the stomach with urge to vomit'});
CREATE (:Symptom {symptom_id: 313, name: 'Confusion',           body_system: 'Neurological',     severity_range: 'moderate-severe', description: 'Disorientation or altered mental status'});
CREATE (:Symptom {symptom_id: 314, name: 'Palpitations',        body_system: 'Cardiovascular',   severity_range: 'mild-severe',     description: 'Awareness of rapid, fluttering, or pounding heartbeat'});
CREATE (:Symptom {symptom_id: 315, name: 'Swollen Lymph Nodes', body_system: 'Lymphatic',        severity_range: 'mild-moderate',   description: 'Enlarged lymph nodes indicating immune response'});

// =============================================================
// SECTION 2 - LAB TEST NODES
// =============================================================
CREATE (:LabTest {test_id: 401, name: 'Complete Blood Count',        test_type: 'Hematology',    normal_range: '4.5-11.0 x10^9/L',   loinc_code: '57021-8', specimen_type: 'Blood'});
CREATE (:LabTest {test_id: 402, name: 'Basic Metabolic Panel',       test_type: 'Chemistry',     normal_range: 'Multi-analyte panel', loinc_code: '51990-0', specimen_type: 'Blood'});
CREATE (:LabTest {test_id: 403, name: 'Hemoglobin A1c',              test_type: 'Endocrinology', normal_range: '<5.7%',               loinc_code: '4548-4',  specimen_type: 'Blood'});
CREATE (:LabTest {test_id: 404, name: 'Chest X-Ray',                 test_type: 'Radiology',     normal_range: 'No acute findings',   loinc_code: '24627-2', specimen_type: 'Imaging'});
CREATE (:LabTest {test_id: 405, name: 'Spirometry',                  test_type: 'Pulmonology',   normal_range: 'FEV1/FVC > 0.70',     loinc_code: '81459-0', specimen_type: 'Breath'});
CREATE (:LabTest {test_id: 406, name: 'Lipid Panel',                 test_type: 'Chemistry',     normal_range: 'LDL < 100 mg/dL',     loinc_code: '57698-3', specimen_type: 'Blood'});
CREATE (:LabTest {test_id: 407, name: 'Thyroid Stimulating Hormone', test_type: 'Endocrinology', normal_range: '0.4-4.0 mIU/L',       loinc_code: '3016-3',  specimen_type: 'Blood'});
CREATE (:LabTest {test_id: 408, name: 'Electrocardiogram',           test_type: 'Cardiology',    normal_range: 'Normal sinus rhythm',  loinc_code: '11524-6', specimen_type: 'Electrical'});

// =============================================================
// SECTION 3 - MEDICATION NODES
// =============================================================
CREATE (:Medication {medication_id: 2001, name: 'Lisinopril',       generic_name: 'lisinopril',            drug_class: 'ACE Inhibitor',             dosage_forms: ['tablet'],                         controlled_schedule: null, common_dosage: '10mg'});
CREATE (:Medication {medication_id: 2002, name: 'Metformin',        generic_name: 'metformin hcl',         drug_class: 'Biguanide',                 dosage_forms: ['tablet', 'extended release tablet'], controlled_schedule: null, common_dosage: '500mg'});
CREATE (:Medication {medication_id: 2003, name: 'Atorvastatin',     generic_name: 'atorvastatin calcium',  drug_class: 'Statin',                    dosage_forms: ['tablet'],                         controlled_schedule: null, common_dosage: '20mg'});
CREATE (:Medication {medication_id: 2004, name: 'Albuterol',        generic_name: 'albuterol sulfate',     drug_class: 'Beta-2 Agonist',            dosage_forms: ['inhaler', 'nebulizer solution'],  controlled_schedule: null, common_dosage: '90mcg'});
CREATE (:Medication {medication_id: 2005, name: 'Warfarin',         generic_name: 'warfarin sodium',       drug_class: 'Anticoagulant',             dosage_forms: ['tablet'],                         controlled_schedule: null, common_dosage: '5mg'});
CREATE (:Medication {medication_id: 2006, name: 'Amoxicillin',      generic_name: 'amoxicillin',           drug_class: 'Penicillin Antibiotic',     dosage_forms: ['capsule', 'suspension'],          controlled_schedule: null, common_dosage: '500mg'});
CREATE (:Medication {medication_id: 2007, name: 'Ibuprofen',        generic_name: 'ibuprofen',             drug_class: 'NSAID',                     dosage_forms: ['tablet', 'capsule'],              controlled_schedule: null, common_dosage: '400mg'});
CREATE (:Medication {medication_id: 2008, name: 'Prednisone',       generic_name: 'prednisone',            drug_class: 'Corticosteroid',            dosage_forms: ['tablet', 'solution'],             controlled_schedule: null, common_dosage: '10mg'});
CREATE (:Medication {medication_id: 2009, name: 'Metoprolol',       generic_name: 'metoprolol tartrate',   drug_class: 'Beta Blocker',              dosage_forms: ['tablet'],                         controlled_schedule: null, common_dosage: '50mg'});
CREATE (:Medication {medication_id: 2010, name: 'Amlodipine',       generic_name: 'amlodipine besylate',   drug_class: 'Calcium Channel Blocker',   dosage_forms: ['tablet'],                         controlled_schedule: null, common_dosage: '5mg'});
CREATE (:Medication {medication_id: 2011, name: 'Levothyroxine',    generic_name: 'levothyroxine sodium',  drug_class: 'Thyroid Hormone',           dosage_forms: ['tablet'],                         controlled_schedule: null, common_dosage: '50mcg'});
CREATE (:Medication {medication_id: 2012, name: 'Aspirin',          generic_name: 'acetylsalicylic acid',  drug_class: 'NSAID / Antiplatelet',      dosage_forms: ['tablet'],                         controlled_schedule: null, common_dosage: '81mg'});
CREATE (:Medication {medication_id: 2013, name: 'Insulin Glargine', generic_name: 'insulin glargine',      drug_class: 'Long-Acting Insulin',       dosage_forms: ['injectable'],                     controlled_schedule: null, common_dosage: '10 units'});
CREATE (:Medication {medication_id: 2014, name: 'Fluticasone',      generic_name: 'fluticasone propionate',drug_class: 'Inhaled Corticosteroid',    dosage_forms: ['inhaler'],                        controlled_schedule: null, common_dosage: '100mcg'});
CREATE (:Medication {medication_id: 2015, name: 'Ciprofloxacin',    generic_name: 'ciprofloxacin hcl',     drug_class: 'Fluoroquinolone',           dosage_forms: ['tablet', 'injectable'],           controlled_schedule: null, common_dosage: '500mg'});
CREATE (:Medication {medication_id: 2016, name: 'Simvastatin',      generic_name: 'simvastatin',           drug_class: 'Statin',                    dosage_forms: ['tablet'],                         controlled_schedule: null, common_dosage: '20mg'});
CREATE (:Medication {medication_id: 2017, name: 'Furosemide',       generic_name: 'furosemide',            drug_class: 'Loop Diuretic',             dosage_forms: ['tablet', 'injectable'],           controlled_schedule: null, common_dosage: '40mg'});
CREATE (:Medication {medication_id: 2018, name: 'Clopidogrel',      generic_name: 'clopidogrel bisulfate', drug_class: 'Antiplatelet',              dosage_forms: ['tablet'],                         controlled_schedule: null, common_dosage: '75mg'});

// =============================================================
// SECTION 3 - DISEASE NODES
// =============================================================
CREATE (:Disease {disease_id: 101, name: 'Hypertension',            icd10_code: 'I10',  category: 'Cardiovascular', chronicity: 'chronic', description: 'Persistent elevated arterial blood pressure'});
CREATE (:Disease {disease_id: 102, name: 'Type 2 Diabetes',         icd10_code: 'E11',  category: 'Endocrine',      chronicity: 'chronic', description: 'Metabolic disorder causing insulin resistance and high blood sugar'});
CREATE (:Disease {disease_id: 103, name: 'Asthma',                  icd10_code: 'J45',  category: 'Respiratory',    chronicity: 'chronic', description: 'Chronic inflammatory airway disease causing reversible bronchospasm'});
CREATE (:Disease {disease_id: 104, name: 'Pneumonia',               icd10_code: 'J18',  category: 'Respiratory',    chronicity: 'acute',   description: 'Acute infection causing inflammation of the lung parenchyma'});
CREATE (:Disease {disease_id: 105, name: 'Atrial Fibrillation',     icd10_code: 'I48',  category: 'Cardiovascular', chronicity: 'chronic', description: 'Irregular and often rapid heart rhythm originating in the atria'});
CREATE (:Disease {disease_id: 106, name: 'Heart Failure',           icd10_code: 'I50',  category: 'Cardiovascular', chronicity: 'chronic', description: 'Inability of the heart to pump sufficient blood to meet body demands'});
CREATE (:Disease {disease_id: 107, name: 'Hypothyroidism',          icd10_code: 'E03',  category: 'Endocrine',      chronicity: 'chronic', description: 'Underactive thyroid gland producing insufficient thyroid hormone'});
CREATE (:Disease {disease_id: 108, name: 'Rheumatoid Arthritis',    icd10_code: 'M06',  category: 'Autoimmune',     chronicity: 'chronic', description: 'Autoimmune disease causing chronic joint inflammation'});
CREATE (:Disease {disease_id: 109, name: 'Coronary Artery Disease', icd10_code: 'I25',  category: 'Cardiovascular', chronicity: 'chronic', description: 'Narrowing of coronary arteries due to atherosclerotic plaque'});
CREATE (:Disease {disease_id: 110, name: 'COPD',                    icd10_code: 'J44',  category: 'Respiratory',    chronicity: 'chronic', description: 'Chronic obstructive pulmonary disease with persistent airflow limitation'});
CREATE (:Disease {disease_id: 111, name: 'Urinary Tract Infection', icd10_code: 'N39',  category: 'Infectious',     chronicity: 'acute',   description: 'Bacterial infection affecting the urinary tract'});
CREATE (:Disease {disease_id: 112, name: 'Sepsis',                  icd10_code: 'A41',  category: 'Infectious',     chronicity: 'acute',   description: 'Life-threatening systemic response to infection'});
CREATE (:Disease {disease_id: 113, name: 'Lupus',                   icd10_code: 'M32',  category: 'Autoimmune',     chronicity: 'chronic', description: 'Systemic autoimmune disease affecting multiple organ systems'});
CREATE (:Disease {disease_id: 114, name: 'Hyperlipidemia',          icd10_code: 'E78',  category: 'Metabolic',      chronicity: 'chronic', description: 'Elevated lipid levels in the bloodstream'});
CREATE (:Disease {disease_id: 115, name: 'Migraine',                icd10_code: 'G43',  category: 'Neurological',   chronicity: 'chronic', description: 'Recurrent headache disorder with moderate to severe intensity'});

// =============================================================
// SECTION 4 - PRESENTS_WITH RELATIONSHIPS
// =============================================================

// Hypertension
MATCH (d:Disease {disease_id:101}), (s:Symptom {symptom_id:306}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'gradual'}]->(s);
MATCH (d:Disease {disease_id:101}), (s:Symptom {symptom_id:314}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'gradual'}]->(s);
MATCH (d:Disease {disease_id:101}), (s:Symptom {symptom_id:305}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'mild',     onset_type:'gradual'}]->(s);

// Type 2 Diabetes
MATCH (d:Disease {disease_id:102}), (s:Symptom {symptom_id:308}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'moderate', onset_type:'gradual'}]->(s);
MATCH (d:Disease {disease_id:102}), (s:Symptom {symptom_id:309}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'moderate', onset_type:'gradual'}]->(s);
MATCH (d:Disease {disease_id:102}), (s:Symptom {symptom_id:305}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'mild',     onset_type:'gradual'}]->(s);

// Asthma
MATCH (d:Disease {disease_id:103}), (s:Symptom {symptom_id:307}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'moderate', onset_type:'episodic'}]->(s);
MATCH (d:Disease {disease_id:103}), (s:Symptom {symptom_id:302}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'moderate', onset_type:'episodic'}]->(s);
MATCH (d:Disease {disease_id:103}), (s:Symptom {symptom_id:303}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'episodic'}]->(s);

// Pneumonia
MATCH (d:Disease {disease_id:104}), (s:Symptom {symptom_id:301}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'moderate', onset_type:'acute'}]->(s);
MATCH (d:Disease {disease_id:104}), (s:Symptom {symptom_id:302}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'moderate', onset_type:'acute'}]->(s);
MATCH (d:Disease {disease_id:104}), (s:Symptom {symptom_id:303}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'acute'}]->(s);
MATCH (d:Disease {disease_id:104}), (s:Symptom {symptom_id:304}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'acute'}]->(s);

// Atrial Fibrillation
MATCH (d:Disease {disease_id:105}), (s:Symptom {symptom_id:314}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'moderate', onset_type:'sudden'}]->(s);
MATCH (d:Disease {disease_id:105}), (s:Symptom {symptom_id:303}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'sudden'}]->(s);
MATCH (d:Disease {disease_id:105}), (s:Symptom {symptom_id:305}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'mild',     onset_type:'gradual'}]->(s);

// Heart Failure
MATCH (d:Disease {disease_id:106}), (s:Symptom {symptom_id:303}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'severe',   onset_type:'gradual'}]->(s);
MATCH (d:Disease {disease_id:106}), (s:Symptom {symptom_id:305}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'moderate', onset_type:'gradual'}]->(s);
MATCH (d:Disease {disease_id:106}), (s:Symptom {symptom_id:304}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'gradual'}]->(s);

// Hypothyroidism
MATCH (d:Disease {disease_id:107}), (s:Symptom {symptom_id:305}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'mild',     onset_type:'gradual'}]->(s);
MATCH (d:Disease {disease_id:107}), (s:Symptom {symptom_id:306}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'mild',     onset_type:'gradual'}]->(s);

// Rheumatoid Arthritis
MATCH (d:Disease {disease_id:108}), (s:Symptom {symptom_id:310}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'moderate', onset_type:'gradual'}]->(s);
MATCH (d:Disease {disease_id:108}), (s:Symptom {symptom_id:305}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'gradual'}]->(s);
MATCH (d:Disease {disease_id:108}), (s:Symptom {symptom_id:311}) CREATE (d)-[:PRESENTS_WITH {frequency:'occasional', severity:'mild',     onset_type:'gradual'}]->(s);

// Coronary Artery Disease
MATCH (d:Disease {disease_id:109}), (s:Symptom {symptom_id:304}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'severe',   onset_type:'exertional'}]->(s);
MATCH (d:Disease {disease_id:109}), (s:Symptom {symptom_id:303}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'exertional'}]->(s);
MATCH (d:Disease {disease_id:109}), (s:Symptom {symptom_id:305}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'mild',     onset_type:'gradual'}]->(s);

// COPD
MATCH (d:Disease {disease_id:110}), (s:Symptom {symptom_id:302}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'moderate', onset_type:'chronic'}]->(s);
MATCH (d:Disease {disease_id:110}), (s:Symptom {symptom_id:303}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'moderate', onset_type:'chronic'}]->(s);
MATCH (d:Disease {disease_id:110}), (s:Symptom {symptom_id:307}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'chronic'}]->(s);

// UTI
MATCH (d:Disease {disease_id:111}), (s:Symptom {symptom_id:308}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'mild',     onset_type:'acute'}]->(s);
MATCH (d:Disease {disease_id:111}), (s:Symptom {symptom_id:301}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'mild',     onset_type:'acute'}]->(s);
MATCH (d:Disease {disease_id:111}), (s:Symptom {symptom_id:312}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'mild',     onset_type:'acute'}]->(s);

// Sepsis
MATCH (d:Disease {disease_id:112}), (s:Symptom {symptom_id:301}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'severe',   onset_type:'acute'}]->(s);
MATCH (d:Disease {disease_id:112}), (s:Symptom {symptom_id:313}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'severe',   onset_type:'acute'}]->(s);
MATCH (d:Disease {disease_id:112}), (s:Symptom {symptom_id:303}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'severe',   onset_type:'acute'}]->(s);
MATCH (d:Disease {disease_id:112}), (s:Symptom {symptom_id:312}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'acute'}]->(s);

// Lupus
MATCH (d:Disease {disease_id:113}), (s:Symptom {symptom_id:311}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'mild',     onset_type:'gradual'}]->(s);
MATCH (d:Disease {disease_id:113}), (s:Symptom {symptom_id:310}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'gradual'}]->(s);
MATCH (d:Disease {disease_id:113}), (s:Symptom {symptom_id:305}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'gradual'}]->(s);
MATCH (d:Disease {disease_id:113}), (s:Symptom {symptom_id:315}) CREATE (d)-[:PRESENTS_WITH {frequency:'occasional', severity:'mild',     onset_type:'gradual'}]->(s);

// Migraine
MATCH (d:Disease {disease_id:115}), (s:Symptom {symptom_id:306}) CREATE (d)-[:PRESENTS_WITH {frequency:'very_common', severity:'severe',   onset_type:'episodic'}]->(s);
MATCH (d:Disease {disease_id:115}), (s:Symptom {symptom_id:312}) CREATE (d)-[:PRESENTS_WITH {frequency:'common',     severity:'moderate', onset_type:'episodic'}]->(s);

// =============================================================
// SECTION 5 - TREATED_BY RELATIONSHIPS
// =============================================================

// Hypertension
MATCH (d:Disease {disease_id:101}), (m:Medication {medication_id:2001}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Preferred initial therapy for most patients'}]->(m);
MATCH (d:Disease {disease_id:101}), (m:Medication {medication_id:2009}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Preferred in patients with comorbid CAD'}]->(m);
MATCH (d:Disease {disease_id:101}), (m:Medication {medication_id:2010}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Effective in isolated systolic hypertension'}]->(m);
MATCH (d:Disease {disease_id:101}), (m:Medication {medication_id:2017}) CREATE (d)-[:TREATED_BY {evidence_level:'Level B', recommendation_strength:'moderate', first_line:false, notes:'Add-on therapy when volume overload is present'}]->(m);

// Type 2 Diabetes
MATCH (d:Disease {disease_id:102}), (m:Medication {medication_id:2002}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'First-line agent unless contraindicated'}]->(m);
MATCH (d:Disease {disease_id:102}), (m:Medication {medication_id:2013}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:false, notes:'Initiated when oral agents are insufficient'}]->(m);

// Asthma
MATCH (d:Disease {disease_id:103}), (m:Medication {medication_id:2004}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Rescue inhaler for acute bronchospasm'}]->(m);
MATCH (d:Disease {disease_id:103}), (m:Medication {medication_id:2014}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Maintenance controller therapy'}]->(m);
MATCH (d:Disease {disease_id:103}), (m:Medication {medication_id:2008}) CREATE (d)-[:TREATED_BY {evidence_level:'Level B', recommendation_strength:'moderate', first_line:false, notes:'Short course for acute exacerbations'}]->(m);

// Pneumonia
MATCH (d:Disease {disease_id:104}), (m:Medication {medication_id:2006}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'First-line for community-acquired pneumonia'}]->(m);
MATCH (d:Disease {disease_id:104}), (m:Medication {medication_id:2015}) CREATE (d)-[:TREATED_BY {evidence_level:'Level B', recommendation_strength:'moderate', first_line:false, notes:'Alternative for atypical organisms'}]->(m);

// Atrial Fibrillation
MATCH (d:Disease {disease_id:105}), (m:Medication {medication_id:2005}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Anticoagulation for stroke prevention'}]->(m);
MATCH (d:Disease {disease_id:105}), (m:Medication {medication_id:2009}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Rate control strategy'}]->(m);

// Heart Failure
MATCH (d:Disease {disease_id:106}), (m:Medication {medication_id:2001}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Reduces mortality in HFrEF'}]->(m);
MATCH (d:Disease {disease_id:106}), (m:Medication {medication_id:2009}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Beta-blocker therapy reduces hospitalization'}]->(m);
MATCH (d:Disease {disease_id:106}), (m:Medication {medication_id:2017}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Relieves fluid congestion symptoms'}]->(m);

// Hypothyroidism
MATCH (d:Disease {disease_id:107}), (m:Medication {medication_id:2011}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Standard hormone replacement therapy'}]->(m);

// Rheumatoid Arthritis
MATCH (d:Disease {disease_id:108}), (m:Medication {medication_id:2007}) CREATE (d)-[:TREATED_BY {evidence_level:'Level B', recommendation_strength:'moderate', first_line:true,  notes:'Symptomatic relief of pain and inflammation'}]->(m);
MATCH (d:Disease {disease_id:108}), (m:Medication {medication_id:2008}) CREATE (d)-[:TREATED_BY {evidence_level:'Level B', recommendation_strength:'moderate', first_line:false, notes:'Short-term bridging therapy during flares'}]->(m);

// Coronary Artery Disease
MATCH (d:Disease {disease_id:109}), (m:Medication {medication_id:2012}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Antiplatelet therapy for all CAD patients'}]->(m);
MATCH (d:Disease {disease_id:109}), (m:Medication {medication_id:2003}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'High-intensity statin for LDL reduction'}]->(m);
MATCH (d:Disease {disease_id:109}), (m:Medication {medication_id:2009}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Reduces angina and cardiac events'}]->(m);

// COPD
MATCH (d:Disease {disease_id:110}), (m:Medication {medication_id:2004}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Short-acting bronchodilator for symptom relief'}]->(m);
MATCH (d:Disease {disease_id:110}), (m:Medication {medication_id:2008}) CREATE (d)-[:TREATED_BY {evidence_level:'Level B', recommendation_strength:'moderate', first_line:false, notes:'Reserved for acute exacerbations only'}]->(m);

// UTI
MATCH (d:Disease {disease_id:111}), (m:Medication {medication_id:2015}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Broad-spectrum coverage for UTI pathogens'}]->(m);
MATCH (d:Disease {disease_id:111}), (m:Medication {medication_id:2006}) CREATE (d)-[:TREATED_BY {evidence_level:'Level B', recommendation_strength:'moderate', first_line:false, notes:'Alternative for uncomplicated UTI'}]->(m);

// Hyperlipidemia
MATCH (d:Disease {disease_id:114}), (m:Medication {medication_id:2003}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'High-potency statin for LDL-C reduction'}]->(m);
MATCH (d:Disease {disease_id:114}), (m:Medication {medication_id:2016}) CREATE (d)-[:TREATED_BY {evidence_level:'Level A', recommendation_strength:'strong',   first_line:true,  notes:'Alternative statin with good tolerability'}]->(m);

// =============================================================
// SECTION 6 - REQUIRES_TEST RELATIONSHIPS
// =============================================================

MATCH (d:Disease {disease_id:101}), (l:LabTest {test_id:402}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'monitoring'}]->(l);
MATCH (d:Disease {disease_id:101}), (l:LabTest {test_id:408}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'moderate', usage:'baseline'}]->(l);

MATCH (d:Disease {disease_id:102}), (l:LabTest {test_id:403}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'confirmation'}]->(l);
MATCH (d:Disease {disease_id:102}), (l:LabTest {test_id:402}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'monitoring'}]->(l);

MATCH (d:Disease {disease_id:103}), (l:LabTest {test_id:405}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'confirmation'}]->(l);

MATCH (d:Disease {disease_id:104}), (l:LabTest {test_id:404}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'confirmation'}]->(l);
MATCH (d:Disease {disease_id:104}), (l:LabTest {test_id:401}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'monitoring'}]->(l);

MATCH (d:Disease {disease_id:105}), (l:LabTest {test_id:408}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'confirmation'}]->(l);

MATCH (d:Disease {disease_id:106}), (l:LabTest {test_id:408}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'monitoring'}]->(l);
MATCH (d:Disease {disease_id:106}), (l:LabTest {test_id:401}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'moderate', usage:'monitoring'}]->(l);

MATCH (d:Disease {disease_id:107}), (l:LabTest {test_id:407}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'confirmation'}]->(l);

MATCH (d:Disease {disease_id:109}), (l:LabTest {test_id:406}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'monitoring'}]->(l);
MATCH (d:Disease {disease_id:109}), (l:LabTest {test_id:408}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'monitoring'}]->(l);

MATCH (d:Disease {disease_id:110}), (l:LabTest {test_id:405}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'confirmation'}]->(l);
MATCH (d:Disease {disease_id:110}), (l:LabTest {test_id:404}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'moderate', usage:'monitoring'}]->(l);

MATCH (d:Disease {disease_id:112}), (l:LabTest {test_id:401}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'confirmation'}]->(l);
MATCH (d:Disease {disease_id:112}), (l:LabTest {test_id:402}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'monitoring'}]->(l);

MATCH (d:Disease {disease_id:114}), (l:LabTest {test_id:406}) CREATE (d)-[:REQUIRES_TEST {diagnostic_priority:'high',     usage:'confirmation'}]->(l);

// =============================================================
// SECTION 7 - INTERACTS_WITH RELATIONSHIPS (bidirectional)
// =============================================================

// Warfarin + Aspirin - major bleeding risk
MATCH (m1:Medication {medication_id:2005}), (m2:Medication {medication_id:2012})
CREATE (m1)-[:INTERACTS_WITH {severity:'major',    evidence_level:'high',     description:'Concurrent use significantly increases bleeding risk; avoid unless benefits outweigh risks'}]->(m2);
MATCH (m1:Medication {medication_id:2012}), (m2:Medication {medication_id:2005})
CREATE (m1)-[:INTERACTS_WITH {severity:'major',    evidence_level:'high',     description:'Concurrent use significantly increases bleeding risk; avoid unless benefits outweigh risks'}]->(m2);

// Warfarin + Ibuprofen - major INR elevation
MATCH (m1:Medication {medication_id:2005}), (m2:Medication {medication_id:2007})
CREATE (m1)-[:INTERACTS_WITH {severity:'major',    evidence_level:'high',     description:'NSAIDs inhibit platelet function and displace warfarin from plasma proteins, raising INR unpredictably'}]->(m2);
MATCH (m1:Medication {medication_id:2007}), (m2:Medication {medication_id:2005})
CREATE (m1)-[:INTERACTS_WITH {severity:'major',    evidence_level:'high',     description:'NSAIDs inhibit platelet function and displace warfarin from plasma proteins, raising INR unpredictably'}]->(m2);

// Warfarin + Ciprofloxacin - major CYP inhibition
MATCH (m1:Medication {medication_id:2005}), (m2:Medication {medication_id:2015})
CREATE (m1)-[:INTERACTS_WITH {severity:'major',    evidence_level:'high',     description:'Ciprofloxacin inhibits warfarin metabolism via CYP2C9, causing supratherapeutic INR'}]->(m2);
MATCH (m1:Medication {medication_id:2015}), (m2:Medication {medication_id:2005})
CREATE (m1)-[:INTERACTS_WITH {severity:'major',    evidence_level:'high',     description:'Ciprofloxacin inhibits warfarin metabolism via CYP2C9, causing supratherapeutic INR'}]->(m2);

// Metoprolol + Amlodipine - moderate additive hypotension
MATCH (m1:Medication {medication_id:2009}), (m2:Medication {medication_id:2010})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'moderate', description:'Additive blood-pressure lowering effect; monitor for symptomatic hypotension'}]->(m2);
MATCH (m1:Medication {medication_id:2010}), (m2:Medication {medication_id:2009})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'moderate', description:'Additive blood-pressure lowering effect; monitor for symptomatic hypotension'}]->(m2);

// Aspirin + Clopidogrel - moderate dual antiplatelet
MATCH (m1:Medication {medication_id:2012}), (m2:Medication {medication_id:2018})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'high',     description:'Dual antiplatelet therapy increases bleeding risk; indicated post-ACS with close monitoring'}]->(m2);
MATCH (m1:Medication {medication_id:2018}), (m2:Medication {medication_id:2012})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'high',     description:'Dual antiplatelet therapy increases bleeding risk; indicated post-ACS with close monitoring'}]->(m2);

// Lisinopril + Furosemide - moderate first-dose hypotension
MATCH (m1:Medication {medication_id:2001}), (m2:Medication {medication_id:2017})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'moderate', description:'Combined ACE inhibitor and loop diuretic can cause acute hypotension on initiation'}]->(m2);
MATCH (m1:Medication {medication_id:2017}), (m2:Medication {medication_id:2001})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'moderate', description:'Combined ACE inhibitor and loop diuretic can cause acute hypotension on initiation'}]->(m2);

// Simvastatin + Ciprofloxacin — moderate (myopathy / rhabdomyolysis risk)
// Ciprofloxacin inhibits CYP3A4, raising simvastatin plasma levels
MATCH (m1:Medication {medication_id:2016}), (m2:Medication {medication_id:2015})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'moderate', description:'Ciprofloxacin inhibits CYP3A4-mediated simvastatin metabolism, increasing myopathy and rhabdomyolysis risk'}]->(m2);
MATCH (m1:Medication {medication_id:2015}), (m2:Medication {medication_id:2016})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'moderate', description:'Ciprofloxacin inhibits CYP3A4-mediated simvastatin metabolism, increasing myopathy and rhabdomyolysis risk'}]->(m2);

// Metformin + Furosemide — moderate (loop diuretic reduces metformin clearance)
// Furosemide competes for renal tubular secretion, raising metformin concentration
MATCH (m1:Medication {medication_id:2002}), (m2:Medication {medication_id:2017})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'moderate', description:'Furosemide competes for renal tubular secretion with metformin, potentially raising plasma metformin levels and lactic acidosis risk'}]->(m2);
MATCH (m1:Medication {medication_id:2017}), (m2:Medication {medication_id:2002})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'moderate', description:'Furosemide competes for renal tubular secretion with metformin, potentially raising plasma metformin levels and lactic acidosis risk'}]->(m2);

// Warfarin + Amoxicillin — moderate (gut flora disruption elevates INR)
// Antibiotic reduces vitamin K-producing gut bacteria, potentiating anticoagulation
MATCH (m1:Medication {medication_id:2005}), (m2:Medication {medication_id:2006})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'moderate', description:'Amoxicillin disrupts vitamin K-producing gut flora, potentiating warfarin anticoagulation and increasing bleeding risk'}]->(m2);
MATCH (m1:Medication {medication_id:2006}), (m2:Medication {medication_id:2005})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'moderate', description:'Amoxicillin disrupts vitamin K-producing gut flora, potentiating warfarin anticoagulation and increasing bleeding risk'}]->(m2);

// Prednisone + Furosemide — moderate (additive electrolyte depletion)
// Both cause hypokalemia independently; concurrent use compounds the risk
MATCH (m1:Medication {medication_id:2008}), (m2:Medication {medication_id:2017})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'moderate', description:'Both agents independently cause hypokalemia; concurrent use compounds electrolyte depletion and increases arrhythmia risk'}]->(m2);
MATCH (m1:Medication {medication_id:2017}), (m2:Medication {medication_id:2008})
CREATE (m1)-[:INTERACTS_WITH {severity:'moderate', evidence_level:'moderate', description:'Both agents independently cause hypokalemia; concurrent use compounds electrolyte depletion and increases arrhythmia risk'}]->(m2);

// =============================================================
// SECTION 8 - CONTRAINDICATED_IN RELATIONSHIPS
// =============================================================

MATCH (m:Medication {medication_id:2007}), (d:Disease {disease_id:106})
CREATE (m)-[:CONTRAINDICATED_IN {severity:'contraindicated', evidence_level:'high',     reason:'NSAIDs promote sodium and water retention, reducing diuretic efficacy and worsening cardiac output'}]->(d);

MATCH (m:Medication {medication_id:2007}), (d:Disease {disease_id:101})
CREATE (m)-[:CONTRAINDICATED_IN {severity:'caution',         evidence_level:'high',     reason:'NSAIDs antagonize antihypertensive therapy and directly elevate blood pressure'}]->(d);

MATCH (m:Medication {medication_id:2002}), (d:Disease {disease_id:112})
CREATE (m)-[:CONTRAINDICATED_IN {severity:'contraindicated', evidence_level:'high',     reason:'Impaired perfusion in sepsis increases lactic acidosis risk; hold metformin immediately'}]->(d);

MATCH (m:Medication {medication_id:2012}), (d:Disease {disease_id:103})
CREATE (m)-[:CONTRAINDICATED_IN {severity:'contraindicated', evidence_level:'moderate', reason:'Aspirin inhibits COX-1, shunting arachidonic acid toward leukotrienes, triggering bronchospasm'}]->(d);

MATCH (m:Medication {medication_id:2008}), (d:Disease {disease_id:102})
CREATE (m)-[:CONTRAINDICATED_IN {severity:'caution',         evidence_level:'high',     reason:'Corticosteroids antagonize insulin action and promote gluconeogenesis, causing steroid-induced hyperglycemia'}]->(d);

MATCH (m:Medication {medication_id:2017}), (d:Disease {disease_id:102})
CREATE (m)-[:CONTRAINDICATED_IN {severity:'caution',         evidence_level:'moderate', reason:'Loop diuretics can impair insulin secretion and worsen glycemic control'}]->(d);

// =============================================================
// SECTION 9 - MONITORS RELATIONSHIPS (Medication → LabTest)
// =============================================================

MATCH (m:Medication {medication_id:2005}), (l:LabTest {test_id:401})
CREATE (m)-[:MONITORS {monitoring_frequency:'weekly initially, then monthly', reason:'Monitor for bleeding risk and anticoagulation status'}]->(l);

MATCH (m:Medication {medication_id:2002}), (l:LabTest {test_id:402})
CREATE (m)-[:MONITORS {monitoring_frequency:'every 6 months', reason:'Monitor renal function; metformin is renally cleared and accumulates in CKD'}]->(l);

MATCH (m:Medication {medication_id:2001}), (l:LabTest {test_id:402})
CREATE (m)-[:MONITORS {monitoring_frequency:'every 6 months', reason:'Monitor potassium and creatinine; ACE inhibitors can cause hyperkalemia and renal impairment'}]->(l);

MATCH (m:Medication {medication_id:2013}), (l:LabTest {test_id:403})
CREATE (m)-[:MONITORS {monitoring_frequency:'every 3 months', reason:'Monitor long-term glycemic control to adjust insulin dosing'}]->(l);

MATCH (m:Medication {medication_id:2003}), (l:LabTest {test_id:406})
CREATE (m)-[:MONITORS {monitoring_frequency:'every 6-12 months', reason:'Monitor LDL-C response to statin therapy'}]->(l);

MATCH (m:Medication {medication_id:2016}), (l:LabTest {test_id:406})
CREATE (m)-[:MONITORS {monitoring_frequency:'every 6-12 months', reason:'Monitor LDL-C response to statin therapy'}]->(l);

MATCH (m:Medication {medication_id:2011}), (l:LabTest {test_id:407})
CREATE (m)-[:MONITORS {monitoring_frequency:'every 6-12 months', reason:'Monitor thyroid hormone levels to adjust replacement dosing'}]->(l);

// Map Neo4j medication_id with the PostgreSQL medication_id
MATCH (m:Medication {medication_id:2001}) SET m.medication_id = 10;
MATCH (m:Medication {medication_id:2002}) SET m.medication_id = 14;
MATCH (m:Medication {medication_id:2003}) SET m.medication_id = 17;
MATCH (m:Medication {medication_id:2004}) SET m.medication_id = 25,  m.name = 'Albuterol inhaler';
MATCH (m:Medication {medication_id:2005}) SET m.medication_id = 44;
MATCH (m:Medication {medication_id:2006}) SET m.medication_id = 22;
MATCH (m:Medication {medication_id:2007}) SET m.medication_id = 20;
MATCH (m:Medication {medication_id:2008}) SET m.medication_id = 37;
MATCH (m:Medication {medication_id:2009}) SET m.medication_id = 42, m.name = 'Metoprolol succinate';
MATCH (m:Medication {medication_id:2010}) SET m.medication_id = 11;
MATCH (m:Medication {medication_id:2011}) SET m.medication_id = 34;
MATCH (m:Medication {medication_id:2012}) SET m.medication_id = 40;
MATCH (m:Medication {medication_id:2013}) SET m.medication_id = 16,  m.name = 'Insulin glargine';
MATCH (m:Medication {medication_id:2014}) SET m.medication_id = 26, m.name = 'Fluticasone nasal spray';

// Ciprofloxacin and Simvastatin are retained as graph-only clinical knowledge nodes
// for Neo4j demonstration queries. They are not used for PostgreSQL prescription insertion.

MATCH (m:Medication {medication_id:2017}) SET m.medication_id = 43;
MATCH (m:Medication {medication_id:2018}) SET m.medication_id = 41;


// =============================================================
// END OF SCRIPT
// =============================================================

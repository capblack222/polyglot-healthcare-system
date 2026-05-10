use("healthcare_management");

// ---------------- CLINICAL NOTES ----------------

const noteTypes = ["progress_note", "consultation", "discharge_summary", "procedure_note"];
const urgencies = ["routine", "urgent", "stat"];

function randomVitals() {
  return {
    bp_systolic: 100 + Math.floor(Math.random() * 60),
    bp_diastolic: 60 + Math.floor(Math.random() * 40),
    heart_rate: 60 + Math.floor(Math.random() * 60),
    temperature: (97 + Math.random() * 3).toFixed(1)
  };
}

function randomICD10() {
  const codes = ["I10", "E11.9", "J45.909", "M54.5", "R07.9"];
  return [codes[Math.floor(Math.random() * codes.length)]];
}

for (let i = 0; i < 300; i++) {
  const mrn = Math.floor(Math.random() * 5000) + 1000;
  const provider = Math.floor(Math.random() * 50) + 1;
  const noteType = noteTypes[Math.floor(Math.random() * noteTypes.length)];
  const encounterDate = new Date(2026, Math.floor(Math.random() * 6), Math.floor(Math.random() * 28) + 1);

  db.clinical_notes.insertOne({
    mrn: mrn,
    provider_id: provider,
    appointment_id: Math.random() > 0.3 ? Math.floor(Math.random() * 10000) : null,
    encounter_date: encounterDate,
    last_updated: new Date(),
    note_type: noteType,
    chief_complaint: "Patient reports intermittent chest discomfort and fatigue.",
    urgency: urgencies[Math.floor(Math.random() * urgencies.length)],

    review_of_systems: {
      cardiovascular: "Reports occasional palpitations",
      respiratory: "No shortness of breath",
      gastrointestinal: "No nausea or vomiting"
    },

    physical_exam: {
      vitals: randomVitals(),
      findings: "Normal heart sounds, lungs clear, no edema."
    },

    assessment: "Symptoms consistent with mild hypertension. No acute distress.",
    plan: "Start low-dose ACE inhibitor. Follow up in 2 weeks. Recommend dietary changes.",
    icd10_codes: randomICD10(),

    signed: true,
    signed_date: new Date()
  });
}

// ---------------- MEDICAL IMAGES METADATA ----------------

const modalities = ["CT", "MRI", "XRAY", "ULTRASOUND"];
const bodyParts = ["chest", "abdomen", "brain", "knee", "spine"];

function randomUID() {
  return "1.2.840." + Math.floor(Math.random() * 1e12);
}

for (let i = 0; i < 200; i++) {
  const mrn = Math.floor(Math.random() * 5000) + 1000;
  const studyDate = new Date(2026, Math.floor(Math.random() * 6), Math.floor(Math.random() * 28) + 1);
  const modality = modalities[Math.floor(Math.random() * modalities.length)];
  const bodyPart = bodyParts[Math.floor(Math.random() * bodyParts.length)];

  db.medical_images_metadata.insertOne({
    mrn: mrn,
    study_date: studyDate,
    modality: modality,
    body_part: bodyPart,
    order_id: Math.random() > 0.2 ? Math.floor(Math.random() * 10000) : null,
    study_description: `${modality} ${bodyPart} with contrast`,

    dicom_metadata: {
      study_uid: randomUID(),
      series_count: 1 + Math.floor(Math.random() * 5),
      image_count: 50 + Math.floor(Math.random() * 400),
      slice_thickness: (0.5 + Math.random() * 4).toFixed(2)
    },

    radiologist_report: {
      provider_id: Math.floor(Math.random() * 50) + 1,
      findings: "No acute abnormality. Normal anatomical structures visualized.",
      impression: "Unremarkable study.",
      critical_finding: false
    }
  });
}

// ---------------- CARE PLANS ----------------

const carePlanTypes = [
  "Diabetes Management",
  "Hypertension Control",
  "Post-Surgical Recovery",
  "Asthma Management",
  "Cardiac Rehabilitation",
  "Weight Management",
  "Chronic Pain Management"
];

const priorities = ["high", "medium", "low"];
const statuses = ["active", "inactive", "draft", "completed"];

for (let i = 0; i < 100; i++) {
  const mrn = Math.floor(Math.random() * 5000) + 1000;
  const provider = Math.floor(Math.random() * 50) + 1;

  const goals = [
    {
      goal_id: `G-${i}-A`,
      description: "Reduce symptoms and improve functional status",
      target_date: new Date(2027, Math.floor(Math.random() * 12), 1),
      status: "in-progress",
      metrics: { baseline: "poor", target: "improved" }
    },
    {
      goal_id: `G-${i}-B`,
      description: "Medication adherence > 90%",
      target_date: new Date(2027, Math.floor(Math.random() * 12), 15),
      status: "pending",
      metrics: { adherence_target: "90%" }
    }
  ];

  const protocol = [
    { step: 1, action: "Prescribe medication per guidelines" },
    { step: 2, action: "Schedule follow-up visit in 30 days" },
    { step: 3, action: "Lifestyle counseling and dietary education" }
  ];

  const outcomes = [
    { date: new Date(), result: "Patient responding well to treatment" }
  ];

  const notes = [
    {
      author_id: provider,
      timestamp: new Date(),
      note: "Initial care plan established with patient agreement."
    }
  ];

  db.care_plans.insertOne({
    mrn: mrn,
    provider_id: provider,
    creation_date: new Date(),
    status: statuses[Math.floor(Math.random() * statuses.length)],
    priority: priorities[Math.floor(Math.random() * priorities.length)],
    care_plan_type: carePlanTypes[Math.floor(Math.random() * carePlanTypes.length)],

    diagnosis: {
      icd10_code: "I10",
      description: "Essential (primary) hypertension",
      diagnosed_on: new Date(2025, 10, 1),
      provider_id: provider
    },

    goals: goals,
    protocol: protocol,
    outcomes: outcomes,
    notes: notes
  });
}

// ---------------- PATIENT SURVEYS ----------------

const surveyStatuses = ["completed", "in-progress", "not-started"];
const languages = ["en", "es", "fr", "zh"];
const administeredBy = ["self", "oral"];

for (let i = 0; i < 200; i++) {
  const mrn = Math.floor(Math.random() * 5000) + 1000;
  const provider = Math.floor(Math.random() * 50) + 1;
  const startDate = new Date(2026, Math.floor(Math.random() * 6), Math.floor(Math.random() * 28) + 1);

  const responses = [
    { question_id: "Q1", question: "Do you experience shortness of breath?", answer: "Sometimes" },
    { question_id: "Q2", question: "Rate your pain level", answer: Math.floor(Math.random() * 10) },
    { question_id: "Q3", question: "Are you taking medications as prescribed?", answer: "Yes" }
  ];

  const scoring = {
    total_score: Math.floor(Math.random() * 100),
    risk_level: ["low", "moderate", "high"][Math.floor(Math.random() * 3)]
  };

  const notes = [
    {
      author_id: provider,
      timestamp: new Date(),
      note: "Survey reviewed with patient."
    }
  ];

  db.patient_surveys.insertOne({
    mrn: mrn,
    ordered_by: provider,
    administered_by: administeredBy[Math.floor(Math.random() * administeredBy.length)],
    language: languages[Math.floor(Math.random() * languages.length)],
    started_at: startDate,
    completed_at: new Date(startDate.getTime() + 1000 * 60 * 20),
    status: surveyStatuses[Math.floor(Math.random() * surveyStatuses.length)],

    survey_meta: {
      survey_name: "General Health Questionnaire",
      version: "v2.1"
    },

    responses: responses,
    scoring: scoring,
    notes: notes
  });
}
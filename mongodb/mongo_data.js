// mongodb_data.js
use("healthcare_management");

// Optional cleanup
db.clinical_notes.deleteMany({});
db.medical_images_metadata.deleteMany({});
db.care_plans.deleteMany({});
db.patient_surveys.deleteMany({});
db.adverse_events.deleteMany({});
db.telemedicine_sessions.deleteMany({});

// -------------------------
// 1) clinical_notes
// -------------------------
db.clinical_notes.insertMany([
  {
    mrn: 1000000098,
    provider_id: 789,
    encounter_date: new Date("2026-02-15"),
    note_type: "progress_note",
    chief_complaint: "Follow-up for hypertension management",
    review_of_systems: {
      cardiovascular: "No chest pain, no palpitations",
      respiratory: "No shortness of breath"
    },
    physical_exam: {
      vitals: {
        bp_systolic: 138,
        bp_diastolic: 85,
        heart_rate: 72,
        temperature: 98.6
      },
      findings: "Heart regular rate and rhythm"
    },
    assessment: "Hypertension, improving on current regimen",
    plan: "Continue lisinopril 10mg daily, recheck in 3 months",
    icd10_codes: ["I10"],
    signed: true,
    signed_date: new Date("2026-02-15T16:30:00Z"),
    created_at: new Date(),
    updated_at: new Date()
  },
  {
    mrn: 1000000098,
    provider_id: 456,
    encounter_date: new Date("2026-02-18"),
    note_type: "consultation",
    requesting_provider_id: 789,
    reason_for_consultation: "Evaluate cardiac murmur",
    findings: "Grade II/VI systolic murmur",
    recommendations: "Recommend echocardiogram",
    urgency: "routine",
    icd10_codes: ["R01.1"],
    signed: true,
    signed_date: new Date("2026-02-18T15:00:00Z"),
    created_at: new Date(),
    updated_at: new Date()
  }
]);

// -------------------------
// 2) medical_images_metadata
// -------------------------
db.medical_images_metadata.insertMany([
  {
    mrn: 1000000098,
    study_date: new Date("2026-02-10"),
    modality: "CT",
    body_part: "chest",
    study_description: "CT Chest with contrast",
    dicom_metadata: {
      study_uid: "1.2.840.113619.2.55.3.604688123.123.145",
      series_count: 3,
      image_count: 245,
      slice_thickness: 1.25,
      manufacturer: "GE Healthcare"
    },
    radiologist_report: {
      provider_id: 321,
      findings: "No pulmonary embolism",
      impression: "Normal CT chest",
      critical_finding: false
    },
    created_at: new Date()
  },
  {
    mrn: 1000000085,
    study_date: new Date("2026-02-22"),
    modality: "MRI",
    body_part: "brain",
    study_description: "MRI Brain without contrast",
    dicom_metadata: {
      study_uid: "1.2.840.113619.2.55.3.604688123.123.146",
      series_count: 5,
      image_count: 320,
      manufacturer: "Siemens"
    },
    radiologist_report: {
      provider_id: 322,
      findings: "No acute intracranial abnormality",
      impression: "Unremarkable MRI brain",
      critical_finding: false
    },
    created_at: new Date()
  }
]);

// -------------------------
// 3) care_plans
// -------------------------
db.care_plans.insertMany([
  {
    mrn: 1000000098,
    created_by: 789,
    created_at: new Date(),
    updated_at: new Date(),
    status: "active",
    conditions: [
      { icd10_code: "I10", disease_name: "Essential hypertension" }
    ],
    goals: [
      {
        description: "Maintain blood pressure below 130/80",
        target_date: new Date("2026-08-01"),
        status: "in_progress",
        metrics: { systolic_target: 130, diastolic_target: 80 }
      }
    ],
    interventions: [
      {
        type: "medication",
        description: "Continue lisinopril 10 mg daily",
        assigned_to: 789,
        frequency: "daily"
      },
      {
        type: "lifestyle",
        description: "Reduce sodium intake and walk 30 minutes 5 times/week",
        assigned_to: null,
        frequency: "weekly"
      }
    ],
    review_dates: [new Date("2026-05-15"), new Date("2026-08-01")]
  }
]);

// -------------------------
// 4) patient_surveys
// -------------------------
db.patient_surveys.insertMany([
  {
    mrn: 1000000098,
    survey_type: "PHQ-9",
    submitted_at: new Date("2026-03-01T10:00:00Z"),
    administered_by: 789,
    responses: [
      { question_id: "phq1", question_text: "Little interest or pleasure in doing things", answer: 1, score: 1 },
      { question_id: "phq2", question_text: "Feeling down, depressed, or hopeless", answer: 2, score: 2 },
      { question_id: "phq3", question_text: "Trouble sleeping", answer: 1, score: 1 }
    ],
    score_summary: {
      total_score: 4,
      interpretation: "minimal depression"
    }
  },
  {
    mrn: 12346,
    survey_type: "pain_scale",
    submitted_at: new Date("2026-03-02T09:30:00Z"),
    administered_by: 456,
    responses: [
      { question_id: "pain_current", question_text: "Current pain level", answer: 6, score: 6 },
      { question_id: "pain_worst", question_text: "Worst pain in last 24 hours", answer: 8, score: 8 }
    ],
    score_summary: {
      total_score: 14,
      interpretation: "moderate to severe pain"
    }
  }
]);

// -------------------------
// 5) adverse_events
// -------------------------
db.adverse_events.insertMany([
  {
    mrn: 1000000098,
    encounter_id: 9001,
    event_date: new Date("2026-03-05T11:15:00Z"),
    detected_by: 789,
    severity: "moderate",
    description: "Patient reported dizziness after antihypertensive dose increase",
    suspected_medications: [
      {
        medication_name: "Lisinopril",
        rxnorm_code: "29046",
        dose: "20 mg"
      }
    ],
    symptoms: ["dizziness", "fatigue"],
    outcome: "Dose reduced and symptoms improved",
    reported_to_fda: false,
    created_at: new Date()
  }
]);

// -------------------------
// 6) telemedicine_sessions
// -------------------------
db.telemedicine_sessions.insertMany([
  {
    mrn: 1000000098,
    provider_id: 789,
    appointment_id: 7001,
    session_start: new Date("2026-03-10T14:00:00Z"),
    session_end: new Date("2026-03-10T14:25:00Z"),
    platform: "Zoom",
    status: "completed",
    connection_quality: "good",
    technical_issues: ["brief audio lag"],
    consent_obtained: true,
    session_summary: "Hypertension follow-up completed remotely"
  },
  {
    mrn: 1000000085,
    provider_id: 456,
    appointment_id: 7002,
    session_start: new Date("2026-03-12T16:00:00Z"),
    session_end: new Date("2026-03-12T16:10:00Z"),
    platform: "Teams",
    status: "failed_connection",
    connection_quality: "poor",
    technical_issues: ["video failed", "patient disconnected"],
    consent_obtained: true,
    session_summary: "Visit rescheduled due to technical issues"
  }
]);

print("MongoDB sample data loaded successfully.");
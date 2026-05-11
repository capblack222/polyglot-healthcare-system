use("healthcare_management");

// ---------- Helpers ----------
function randInt(min, max) {
  return Math.floor(Math.random() * (max - min + 1)) + min;
}

function randChoice(arr) {
  return arr[randInt(0, arr.length - 1)];
}

function randomDateWithinYears(years) {
  const now = new Date();
  const past = new Date(now.getTime() - years * 365 * 24 * 60 * 60 * 1000);
  return new Date(randInt(past.getTime(), now.getTime()));
}

function makeMRN(i) {
  return String(1000000000 + i); // 10-char string
}

const NOTE_TYPES = ["progress_note", "consultation", "discharge_summary", "procedure_note"];
const URGENCY = ["routine", "urgent", "stat"];
const MODALITIES = ["CT", "MRI", "XRAY", "ULTRASOUND"];
const BODY_PARTS = ["chest", "abdomen", "head", "knee", "spine"];
const PLAN_TYPES = ["diabetes_management", "hypertension", "post_op_recovery", "cardiac_rehab"];
const SURVEY_STATUS = ["completed", "in-progress", "not-started"];
const VISIT_TYPES = ["initial", "follow-up", "urgent", "consult"];

const mrns = Array.from({ length: 400 }, (_, i) => makeMRN(i));

// ---------- Clinical Notes (300) ----------
const complaints = [
  "Chest pain with exertion",
  "Shortness of breath",
  "Follow-up for hypertension",
  "Diabetes medication review",
  "Knee pain after fall",
  "Chronic lower back pain",
  "Headache and dizziness",
  "Persistent cough",
  "Abdominal discomfort",
  "Post-operative wound check",
  "Palpitations",
  "Fatigue and weakness",
  "Annual physical examination",
  "Anxiety and sleep disturbance",
  "Skin rash on arms",
  "Migraine follow-up",
  "Right shoulder pain",
  "Urinary frequency",
  "Depression follow-up",
  "Asthma exacerbation"
];

const findings = [
  "Patient in no acute distress. Lungs clear bilaterally.",
  "Mild wheezing noted in lower lobes.",
  "Tenderness over lumbar spine with reduced range of motion.",
  "Swelling and bruising over right knee.",
  "Surgical site clean and healing well.",
  "Irregular heart rhythm noted on auscultation.",
  "Abdomen soft, mild tenderness in RUQ.",
  "Skin erythema with no discharge.",
  "Normal neurological exam.",
  "Elevated blood pressure on repeat measurements."
];

const assessments = [
  { text: "Hypertension, suboptimally controlled", codes: ["I10"] },
  { text: "Type 2 diabetes mellitus, stable", codes: ["E11.9"] },
  { text: "Acute bronchitis", codes: ["J20.9"] },
  { text: "Lumbar muscle strain", codes: ["S39.012A"] },
  { text: "Migraine without aura", codes: ["G43.009"] },
  { text: "Anxiety disorder", codes: ["F41.9"] },
  { text: "Mild asthma exacerbation", codes: ["J45.901"] },
  { text: "Post-operative recovery progressing well", codes: ["Z48.89"] },
  { text: "Gastroesophageal reflux disease", codes: ["K21.9"] },
  { text: "Atrial fibrillation", codes: ["I48.91"] }
];

const plans = [
  "Continue current medications and monitor symptoms.",
  "Prescribe short course of antibiotics and follow-up in 1 week.",
  "Order imaging for further evaluation.",
  "Recommend physical therapy and NSAIDs.",
  "Increase antihypertensive dosage and recheck in 1 month.",
  "Lifestyle modification counseling provided.",
  "Schedule cardiology follow-up.",
  "Wound care instructions given.",
  "Initiate inhaler therapy and monitor response.",
  "Refer to behavioral health specialist."
];

let realisticNotes = [];

for (let i = 0; i < 300; i++) {
  const complaint = randChoice(complaints);
  const examFinding = randChoice(findings);
  const assessment = randChoice(assessments);
  const plan = randChoice(plans);

  realisticNotes.push({
    mrn: randChoice(mrns),
    provider_id: randInt(1, 25),
    appointment_id: randInt(1000, 9000),
    encounter_date: randomDateWithinYears(5),
    last_updated: new Date(),
    note_type: randChoice(NOTE_TYPES),
    chief_complaint: complaint,
    urgency: randChoice(URGENCY),

    review_of_systems: {
      constitutional: "No fever or weight loss",
      cardiovascular: "Denies chest pain at rest",
      respiratory: "No acute shortness of breath"
    },

    physical_exam: {
      vitals: {
        bp_systolic: randInt(110, 165),
        bp_diastolic: randInt(70, 100),
        heart_rate: randInt(60, 105),
        temperature: 98.4 + Math.random()
      },
      findings: examFinding
    },

    assessment: assessment.text,
    plan: plan,
    icd10_codes: assessment.codes,

    signed: true,
    signed_date: new Date()
  });
}

db.clinical_notes.insertMany(realisticNotes);

// ---------- Medical Images Metadata (200) ----------
let images = [];
for (let i = 0; i < 200; i++) {
  images.push({
    mrn: randChoice(mrns),
    study_date: randomDateWithinYears(10),
    modality: randChoice(MODALITIES),
    body_part: randChoice(BODY_PARTS),
    order_id: randInt(5000, 9000),
    study_description: "Diagnostic imaging for evaluation.",
    dicom_metadata: {
      study_uid: "1.2.840." + randInt(100000, 999999),
      series_count: randInt(1, 6),
      image_count: randInt(50, 500),
      slice_thickness: 1 + Math.random() * 2
    },
    radiologist_report: {
      provider_id: randInt(1, 15),
      findings: "No acute abnormality detected.",
      impression: "Normal study.",
      critical_finding: false
    }
  });
}
db.medical_images_metadata.insertMany(images);

// ---------- Care Plans (100) ----------
let carePlans = [];
for (let i = 0; i < 100; i++) {
  carePlans.push({
    mrn: randChoice(mrns),
    provider_id: randInt(1, 20),
    creation_date: randomDateWithinYears(3),
    status: randChoice(["active", "inactive", "draft", "completed"]),
    priority: randChoice(["high", "medium", "low"]),
    care_plan_type: randChoice(PLAN_TYPES),
    diagnosis: {
      icd10_code: "I10",
      description: "Hypertension",
      diagnosed_on: randomDateWithinYears(5),
      provider_id: randInt(1, 20)
    },
    goals: [{
      goal_id: "goal_" + i,
      description: "Reduce blood pressure to target range",
      target_date: randomDateWithinYears(1),
      status: "in-progress",
      metrics: { systolic_target: 120 }
    }],
    notes: [{
      author_id: randInt(1, 20),
      timestamp: new Date(),
      note: "Patient progressing toward goals."
    }]
  });
}
db.care_plans.insertMany(carePlans);

// ---------- Patient Surveys (200) ----------
let surveys = [];
for (let i = 0; i < 200; i++) {
  surveys.push({
    mrn: randChoice(mrns),
    ordered_by: randInt(1, 25),
    administered_by: randChoice(["self", "oral"]),
    language: randChoice(["en", "es", "fr", "zh"]),
    started_at: randomDateWithinYears(5),
    completed_at: randomDateWithinYears(5),
    status: randChoice(SURVEY_STATUS),
    survey_meta: { type: "PHQ-9" },
    responses: [{ q: 1, a: randInt(0, 3) }],
    scoring: { total: randInt(0, 27) },
    notes: [{
      author_id: randInt(1, 20),
      timestamp: new Date(),
      note: "Survey reviewed."
    }]
  });
}
db.patient_surveys.insertMany(surveys);

// ---------- Telemedicine Sessions (200) ----------
let sessions = [];
for (let i = 0; i < 200; i++) {
  const start = randomDateWithinYears(2);
  const end = new Date(start.getTime() + randInt(600, 3600) * 1000);

  sessions.push({
    mrn: randChoice(mrns),
    provider_id: randInt(1, 25),
    appointment_id: randInt(1000, 5000),
    session_start: start,
    session_end: end,
    duration_seconds: Math.floor((end - start) / 1000),
    connection: {
      platform: randChoice(["Zoom", "Teams", "Doxy.me", "Custom"]),
      patient_ip: "73.21." + randInt(1, 255) + "." + randInt(1, 255),
      provider_ip: "10.0.0." + randInt(1, 255),
      device: randChoice(["iPhone", "Android", "Laptop"]),
      quality: randChoice(["stable", "minor_issues", "poor"]),
      disconnect_events: randInt(0, 3)
    },
    consent: {
      obtained: true,
      timestamp: start,
      recording_allowed: randChoice([true, false])
    },
    clinical_context: {
      reason_for_visit: "Virtual follow-up consultation.",
      cpt_code: "99443",
      visit_type: randChoice(VISIT_TYPES)
    },
    links: null,
    status: "completed",
    created_at: new Date()
  });
}
db.telemedicine_sessions.insertMany(sessions);

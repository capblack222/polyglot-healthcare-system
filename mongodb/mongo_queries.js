/* =========================================================
 Query #1: Clinical Documentation Volume by Provider & Note Type
 Clinical Context: Identify provider workload and documentation patterns
 Collections Used: clinical_notes
 Pipeline Stages: $group, $sort
========================================================= */

db.clinical_notes.aggregate([
  {
    $group: {
      _id: { provider_id: "$provider_id", note_type: "$note_type" },
      note_count: { $sum: 1 }
    }
  },
  { $sort: { "_id.provider_id": 1, note_count: -1 } }
]);

// Expected Output: Count of notes grouped by provider and type
// Sample Results: first 3 documents 
/* 
    { _id: { provider_id: 1, note_type: 'progress_note' }, note_count: 8 },
    {
    _id: { provider_id: 1, note_type: 'discharge_summary' },
    note_count: 6
    },
    { _id: { provider_id: 1, note_type: 'consultation' }, note_count: 4 },
*/

/* =========================================================
 Query #2: Patient Survey PHQ-9 Scoring Trend Analysis
 Clinical Context: Track depression severity over time for patients
 Collections Used: patient_surveys
 Pipeline Stages: $match, $group, $sort
========================================================= */

db.patient_surveys.aggregate([
  { $match: { "survey_meta.type": "PHQ-9", status: "completed" } },
  {
    $group: {
      _id: { mrn: "$mrn", month: { $month: "$completed_at" }, year: { $year: "$completed_at" } },
      avg_score: { $avg: "$scoring.total" },
      surveys_taken: { $sum: 1 }
    }
  },
  { $sort: { "_id.mrn": 1, "_id.year": 1, "_id.month": 1 } }
]);

// Expected Output: Average PHQ-9 score by patient over time
// Sample Results: first 3 documents 
/*
    {
        _id: { mrn: '1000000001', month: 12, year: 2025 },
        avg_score: 25,
        surveys_taken: 1
    },
    {
        _id: { mrn: '1000000005', month: 12, year: 2021 },
        avg_score: 26,
        surveys_taken: 1
    },
    {
        _id: { mrn: '1000000011', month: 2, year: 2024 },
        avg_score: 5,
        surveys_taken: 1
    }
*/


/* =========================================================
 Query #3: Average Telemedicine Session Duration by Visit Type
 Clinical Context: Evaluate efficiency and time requirements by type of virtual visit
 Collections Used: telemedicine_sessions
 Pipeline Stages: $group, $sort
========================================================= */

db.telemedicine_sessions.aggregate([
  {
    $group: {
      _id: "$clinical_context.visit_type",
      avg_duration_seconds: { $avg: "$duration_seconds" },
      max_duration_seconds: { $max: "$duration_seconds" },
      min_duration_seconds: { $min: "$duration_seconds" },
      session_count: { $sum: 1 }
    }
  },
  { $sort: { avg_duration_seconds: -1 } }
]);

// Expected Output: Duration statistics per visit type
// Sample Results: first 3 documents 
/* 
    {
        _id: 'initial',
        avg_duration_seconds: 2310.7804878048782,
        max_duration_seconds: 3565,
        min_duration_seconds: 680,
        session_count: 41
    },
    {
        _id: 'urgent',
        avg_duration_seconds: 2168.362068965517,
        max_duration_seconds: 3570,
        min_duration_seconds: 602,
        session_count: 58
    },
    {
        _id: 'follow-up',
        avg_duration_seconds: 2003.2181818181818,
        max_duration_seconds: 3553,
        min_duration_seconds: 605,
        session_count: 55
    }
*/

/* =========================================================
 Query #4: Text Search Clinical Notes for Diagnosis or Symptom
 Clinical Context: Rapid chart review for specific symptoms or diagnoses
 Collections Used: clinical_notes
 Pipeline Stages: $match ($text), $project, $sort
========================================================= */

db.clinical_notes.aggregate([
  {
    $match: {
      $text: { $search: "hypertension chest pain" }
    }
  },
  {
    $project: {
      mrn: 1,
      provider_id: 1,
      chief_complaint: 1,
      assessment: 1,
      plan: 1,
      findings: "$physical_exam.findings",
      score: { $meta: "textScore" }
    }
  },
  {
    $sort: { score: -1 }
  }
]);

// Expected Output: Notes ranked by relevance to search terms
// Sample Results: first 3 documents 
/*
    {
        _id: ObjectId('6a037d48c53f2c08253d89bc'),
        mrn: '1000000075',
        provider_id: 18,
        chief_complaint: 'Chest pain with exertion',
        assessment: 'Type 2 diabetes mellitus, stable',
        plan: 'Continue current medications and monitor symptoms.',
        findings: 'Normal neurological exam.',
        score: 1.3333333333333333
    },
    {
        _id: ObjectId('6a037d48c53f2c08253d8975'),
        mrn: '1000000193',
        provider_id: 7,
        chief_complaint: 'Chest pain with exertion',
        assessment: 'Acute bronchitis',
        plan: 'Prescribe short course of antibiotics and follow-up in 1 week.',
        findings: 'Abdomen soft, mild tenderness in RUQ.',
        score: 1.3333333333333333
    },
    {
        _id: ObjectId('6a037d48c53f2c08253d89b6'),
        mrn: '1000000051',
        provider_id: 24,
        chief_complaint: 'Chest pain with exertion',
        assessment: 'Type 2 diabetes mellitus, stable',
        plan: 'Refer to behavioral health specialist.',
        findings: 'Mild wheezing noted in lower lobes.',
        score: 1.3333333333333333
    }
*/


/* =========================================================
 Query #5: Care Plan Progress Tracking via Goals Array
 Clinical Context: Monitor progress toward treatment goals
 Collections Used: care_plans
 Pipeline Stages: $unwind, $match, $project
========================================================= */

db.care_plans.aggregate([
  { $unwind: "$goals" },
  { $match: { "goals.status": "in-progress" } },
  {
    $project: {
      mrn: 1,
      care_plan_type: 1,
      goal_description: "$goals.description",
      target_date: "$goals.target_date"
    }
  }
]);

// Expected Output: Active goals across patients
// Sample Results: first 3 documents 
/*
    {
        _id: ObjectId('6a01ff9ef7b85825323d8aa7'),
        mrn: '1000000120',
        care_plan_type: 'hypertension',
        goal_description: 'Reduce blood pressure to target range',
        target_date: ISODate('2026-03-21T18:22:36.454Z')
    },
    {
        _id: ObjectId('6a01ff9ef7b85825323d8aa8'),
        mrn: '1000000035',
        care_plan_type: 'cardiac_rehab',
        goal_description: 'Reduce blood pressure to target range',
        target_date: ISODate('2025-12-04T14:14:55.809Z')
    },
    {
        _id: ObjectId('6a01ff9ef7b85825323d8aa9'),
        mrn: '1000000036',
        care_plan_type: 'diabetes_management',
        goal_description: 'Reduce blood pressure to target range',
        target_date: ISODate('2025-05-26T23:55:02.780Z')
    }
*/

/* =========================================================
 Query #6: Find Notes with Specific ICD-10 Codes
 Clinical Context: Identify patients treated for specific diagnoses
 Collections Used: clinical_notes
 Pipeline Stages: $match using $elemMatch
========================================================= */

db.clinical_notes.find({
  icd10_codes: { $elemMatch: { $eq: "I10" } }
});

// Expected Output: Notes containing hypertension ICD-10 code
// Sample Results: first 2 documents 
/* 
{
    _id: ObjectId('6a01ff9ef7b85825323d88c0'),
    mrn: '1000000270',
    provider_id: 1,
    appointment_id: 4250,
    encounter_date: ISODate('2022-03-06T03:14:52.204Z'),
    last_updated: ISODate('2026-05-11T16:11:10.675Z'),
    note_type: 'progress_note',
    chief_complaint: 'Headache and dizziness',
    urgency: 'stat',
    review_of_systems: {
      constitutional: 'No fever or weight loss',
      cardiovascular: 'Denies chest pain at rest',
      respiratory: 'No acute shortness of breath'
    },
    physical_exam: {
      vitals: {
        bp_systolic: 136,
        bp_diastolic: 91,
        heart_rate: 68,
        temperature: 99.04418461619414
      },
      findings: 'Swelling and bruising over right knee.'
    },
    assessment: 'Hypertension, suboptimally controlled',
    plan: 'Initiate inhaler therapy and monitor response.',
    icd10_codes: [ 'I10' ],
    signed: true,
    signed_date: ISODate('2026-05-11T16:11:10.675Z')
  },
  {
    _id: ObjectId('6a01ff9ef7b85825323d88e2'),
    mrn: '1000000002',
    provider_id: 17,
    appointment_id: 6811,
    encounter_date: ISODate('2024-05-28T22:11:13.034Z'),
    last_updated: ISODate('2026-05-11T16:11:10.677Z'),
    note_type: 'procedure_note',
    chief_complaint: 'Asthma exacerbation',
    urgency: 'urgent',
    review_of_systems: {
      constitutional: 'No fever or weight loss',
      cardiovascular: 'Denies chest pain at rest',
      respiratory: 'No acute shortness of breath'
    },
    physical_exam: {
      vitals: {
        bp_systolic: 146,
        bp_diastolic: 72,
        heart_rate: 71,
        temperature: 98.40389124863516
      },
      findings: 'Irregular heart rhythm noted on auscultation.'
    },
    assessment: 'Hypertension, suboptimally controlled',
    plan: 'Recommend physical therapy and NSAIDs.',
    icd10_codes: [ 'I10' ],
    signed: true,
    signed_date: ISODate('2026-05-11T16:11:10.677Z')
  }
*/


/* =========================================================
 Query #7: Telemedicine Sessions for Consultation Visits
 Clinical Context: Review virtual consultation encounters
 Collections Used: telemedicine_sessions
 Pipeline Stages: $match
========================================================= */

db.telemedicine_sessions.find({
  "clinical_context.visit_type": "consult"
});

// Expected Output: Telemedicine consultation sessions
// Sample Results: first 3 documents
/*
    {
        _id: ObjectId('6a01ff9ef7b85825323d8bd6'),
        mrn: '1000000024',
        provider_id: 17,
        appointment_id: 2564,
        session_start: ISODate('2025-04-19T02:02:11.095Z'),
        session_end: ISODate('2025-04-19T02:16:29.095Z'),
        duration_seconds: 858,
        connection: {
        platform: 'Custom',
        patient_ip: '73.21.107.154',
        provider_ip: '10.0.0.109',
        device: 'Laptop',
        quality: 'stable',
        disconnect_events: 1
        },
        consent: {
        obtained: true,
        timestamp: ISODate('2025-04-19T02:02:11.095Z'),
        recording_allowed: true
        },
        clinical_context: {
        reason_for_visit: 'Virtual follow-up consultation.',
        cpt_code: '99443',
        visit_type: 'consult'
        },
        links: null,
        status: 'completed',
        created_at: ISODate('2026-05-11T16:11:10.767Z')
    },
    {
        _id: ObjectId('6a01ff9ef7b85825323d8bdd'),
        mrn: '1000000177',
        provider_id: 3,
        appointment_id: 4850,
        session_start: ISODate('2024-12-14T21:09:45.874Z'),
        session_end: ISODate('2024-12-14T21:58:29.874Z'),
        duration_seconds: 2924,
        connection: {
        platform: 'Custom',
        patient_ip: '73.21.142.124',
        provider_ip: '10.0.0.66',
        device: 'iPhone',
        quality: 'minor_issues',
        disconnect_events: 2
        },
        consent: {
        obtained: true,
        timestamp: ISODate('2024-12-14T21:09:45.874Z'),
        recording_allowed: true
        },
        clinical_context: {
        reason_for_visit: 'Virtual follow-up consultation.',
        cpt_code: '99443',
        visit_type: 'consult'
        },
        links: null,
        status: 'completed',
        created_at: ISODate('2026-05-11T16:11:10.767Z')
    }, 
    ,
    {
        _id: ObjectId('6a01ff9ef7b85825323d8bdf'),
        mrn: '1000000344',
        provider_id: 18,
        appointment_id: 2563,
        session_start: ISODate('2024-09-18T09:32:58.678Z'),
        session_end: ISODate('2024-09-18T09:49:46.678Z'),
        duration_seconds: 1008,
        connection: {
        platform: 'Teams',
        patient_ip: '73.21.90.56',
        provider_ip: '10.0.0.215',
        device: 'Android',
        quality: 'minor_issues',
        disconnect_events: 1
        },
        consent: {
        obtained: true,
        timestamp: ISODate('2024-09-18T09:32:58.678Z'),
        recording_allowed: false
        },
        clinical_context: {
        reason_for_visit: 'Virtual follow-up consultation.',
        cpt_code: '99443',
        visit_type: 'consult'
        },
        links: null,
        status: 'completed',
        created_at: ISODate('2026-05-11T16:11:10.767Z')
    },
    {
        _id: ObjectId('6a01ff9ef7b85825323d8be0'),
        mrn: '1000000008',
        provider_id: 21,
        appointment_id: 2477,
        session_start: ISODate('2025-09-12T07:52:06.423Z'),
        session_end: ISODate('2025-09-12T08:49:40.423Z'),
        duration_seconds: 3454,
        connection: {
        platform: 'Zoom',
        patient_ip: '73.21.237.103',
        provider_ip: '10.0.0.133',
        device: 'iPhone',
        quality: 'minor_issues',
        disconnect_events: 1
        },
        consent: {
        obtained: true,
        timestamp: ISODate('2025-09-12T07:52:06.423Z'),
        recording_allowed: true
        },
        clinical_context: {
        reason_for_visit: 'Virtual follow-up consultation.',
        cpt_code: '99443',
        visit_type: 'consult'
        },
        links: null,
        status: 'completed',
        created_at: ISODate('2026-05-11T16:11:10.767Z')
    }
*/

/* =========================
   1) clinical_notes
   ========================= */
db.createCollection("clinical_notes", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["mrn", "provider_id", "encounter_date", "note_type", "signed"],
      properties: {
        mrn: { bsonType: "int", description: "PostgreSQL patient id" },
        provider_id: { bsonType: "int", description: "PostgreSQL provider id" },
        appointment_id: { bsonType: ["int", "null"] },
        encounter_date: { bsonType: "date" },
        note_type: {
          enum: ["progress_note", "consultation", "discharge_summary", "procedure_note", "ed_note"]
        },
        chief_complaint: { bsonType: ["string", "null"] },
        review_of_systems: { bsonType: ["object", "null"] },
        physical_exam: { bsonType: ["object", "null"] },
        assessment: { bsonType: ["string", "null"] },
        plan: { bsonType: ["string", "null"] },

        requesting_provider_id: { bsonType: ["int", "null"] },
        reason_for_consultation: { bsonType: ["string", "null"] },
        findings: { bsonType: ["string", "null"] },
        recommendations: { bsonType: ["string", "null"] },
        urgency: { enum: ["routine", "urgent", "stat", null] },

        icd10_codes: {
          bsonType: ["array", "null"],
          items: { bsonType: "string" }
        },
        tags: {
          bsonType: ["array", "null"],
          items: { bsonType: "string" }
        },
        signed: { bsonType: "bool" },
        signed_date: { bsonType: ["date", "null"] },
        created_at: { bsonType: ["date", "null"] },
        updated_at: { bsonType: ["date", "null"] }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.clinical_notes.createIndex({ mrn: 1, encounter_date: -1 });
db.clinical_notes.createIndex({ provider_id: 1, encounter_date: -1 });
db.clinical_notes.createIndex({ note_type: 1 });
db.clinical_notes.createIndex({ icd10_codes: 1 });

/* =========================
   2) medical_images_metadata
   ========================= */
db.createCollection("medical_images_metadata", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["mrn", "study_date", "modality", "dicom_metadata"],
      properties: {
        mrn: { bsonType: "int" },
        order_id: { bsonType: ["int", "null"] },
        study_date: { bsonType: "date" },
        modality: { enum: ["CT", "MRI", "XRAY", "US", "PET", "MAMMO", "NM"] },
        body_part: { bsonType: ["string", "null"] },
        study_description: { bsonType: ["string", "null"] },
        dicom_metadata: {
          bsonType: "object",
          required: ["study_uid"],
          properties: {
            study_uid: { bsonType: "string" },
            accession_number: { bsonType: ["string", "null"] },
            series_count: { bsonType: ["int", "null"] },
            image_count: { bsonType: ["int", "null"] },
            slice_thickness: { bsonType: ["double", "int", "null"] },
            manufacturer: { bsonType: ["string", "null"] },
            institution_name: { bsonType: ["string", "null"] }
          }
        },
        radiologist_report: {
          bsonType: ["object", "null"],
          properties: {
            provider_id: { bsonType: ["int", "null"] },
            findings: { bsonType: ["string", "null"] },
            impression: { bsonType: ["string", "null"] },
            critical_finding: { bsonType: ["bool", "null"] }
          }
        },
        created_at: { bsonType: ["date", "null"] }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.medical_images_metadata.createIndex({ mrn: 1, study_date: -1 });
db.medical_images_metadata.createIndex({ "dicom_metadata.study_uid": 1 }, { unique: true });
db.medical_images_metadata.createIndex({ modality: 1, body_part: 1 });

/* =========================
   3) care_plans
   ========================= */
db.createCollection("care_plans", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["mrn", "created_by", "created_at", "status"],
      properties: {
        mrn: { bsonType: "int" },
        created_by: { bsonType: "int" },
        created_at: { bsonType: "date" },
        updated_at: { bsonType: ["date", "null"] },
        status: { enum: ["draft", "active", "on_hold", "completed", "cancelled"] },
        conditions: {
          bsonType: ["array", "null"],
          items: {
            bsonType: "object",
            properties: {
              icd10_code: { bsonType: "string" },
              disease_name: { bsonType: "string" }
            }
          }
        },
        goals: {
          bsonType: ["array", "null"],
          items: {
            bsonType: "object",
            required: ["description", "target_date", "status"],
            properties: {
              description: { bsonType: "string" },
              target_date: { bsonType: "date" },
              status: { enum: ["planned", "in_progress", "met", "not_met"] },
              metrics: { bsonType: ["object", "null"] }
            }
          }
        },
        interventions: {
          bsonType: ["array", "null"],
          items: {
            bsonType: "object",
            required: ["type", "description"],
            properties: {
              type: { enum: ["medication", "lifestyle", "procedure", "education", "follow_up"] },
              description: { bsonType: "string" },
              assigned_to: { bsonType: ["int", "null"] },
              frequency: { bsonType: ["string", "null"] }
            }
          }
        },
        review_dates: {
          bsonType: ["array", "null"],
          items: { bsonType: "date" }
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.care_plans.createIndex({ mrn: 1, status: 1 });
db.care_plans.createIndex({ "conditions.icd10_code": 1 });

/* =========================
   4) patient_surveys
   ========================= */
db.createCollection("patient_surveys", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["mrn", "survey_type", "submitted_at", "responses"],
      properties: {
        mrn: { bsonType: "int" },
        encounter_id: { bsonType: ["int", "null"] },
        survey_type: { enum: ["PHQ-9", "GAD-7", "pain_scale", "fall_risk", "custom"] },
        submitted_at: { bsonType: "date" },
        administered_by: { bsonType: ["int", "null"] },
        responses: {
          bsonType: "array",
          items: {
            bsonType: "object",
            required: ["question_id", "answer"],
            properties: {
              question_id: { bsonType: "string" },
              question_text: { bsonType: ["string", "null"] },
              answer: {},
              score: { bsonType: ["int", "double", "null"] }
            }
          }
        },
        score_summary: {
          bsonType: ["object", "null"],
          properties: {
            total_score: { bsonType: ["int", "double", "null"] },
            interpretation: { bsonType: ["string", "null"] }
          }
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.patient_surveys.createIndex({ mrn: 1, submitted_at: -1 });
db.patient_surveys.createIndex({ survey_type: 1 });

/* =========================
   5) adverse_events
   ========================= */
db.createCollection("adverse_events", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["mrn", "event_date", "severity", "description"],
      properties: {
        mrn: { bsonType: "int" },
        encounter_id: { bsonType: ["int", "null"] },
        event_date: { bsonType: "date" },
        detected_by: { bsonType: ["int", "null"] },
        severity: { enum: ["mild", "moderate", "severe", "life_threatening"] },
        description: { bsonType: "string" },
        suspected_medications: {
          bsonType: ["array", "null"],
          items: {
            bsonType: "object",
            properties: {
              medication_name: { bsonType: "string" },
              rxnorm_code: { bsonType: ["string", "null"] },
              dose: { bsonType: ["string", "null"] }
            }
          }
        },
        symptoms: {
          bsonType: ["array", "null"],
          items: { bsonType: "string" }
        },
        outcome: { bsonType: ["string", "null"] },
        reported_to_fda: { bsonType: ["bool", "null"] },
        created_at: { bsonType: ["date", "null"] }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.adverse_events.createIndex({ mrn: 1, event_date: -1 });
db.adverse_events.createIndex({ severity: 1 });

/* =========================
   6) telemedicine_sessions
   ========================= */
db.createCollection("telemedicine_sessions", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["mrn", "provider_id", "session_start", "platform", "status"],
      properties: {
        mrn: { bsonType: "int" },
        provider_id: { bsonType: "int" },
        appointment_id: { bsonType: ["int", "null"] },
        session_start: { bsonType: "date" },
        session_end: { bsonType: ["date", "null"] },
        platform: { enum: ["Zoom", "Teams", "Doxy.me", "Epic Video", "Other"] },
        status: { enum: ["scheduled", "completed", "cancelled", "failed_connection"] },
        connection_quality: { enum: ["excellent", "good", "fair", "poor", null] },
        technical_issues: {
          bsonType: ["array", "null"],
          items: { bsonType: "string" }
        },
        consent_obtained: { bsonType: ["bool", "null"] },
        session_summary: { bsonType: ["string", "null"] },
        recording_metadata: { bsonType: ["object", "null"] }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

db.telemedicine_sessions.createIndex({ mrn: 1, session_start: -1 });
db.telemedicine_sessions.createIndex({ provider_id: 1, session_start: -1 });
db.telemedicine_sessions.createIndex({ status: 1 });
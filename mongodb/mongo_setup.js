use("healthcare_management");

/* =========================================================
   CLINICAL NOTES (5-year TTL, text index, vitals embedded)
========================================================= */

db.createCollection("clinical_notes", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["mrn", "provider_id", "last_updated", "note_type", "urgency"],
      properties: {
        mrn: { bsonType: "string", description: "Medical Record Number, References PostgreSQL" },
        provider_id: { bsonType: "int", description: "References PostgreSQL provider id" },
        appointment_id: { bsonType: ["int", "null"], description: "References PostgreSQL appointment id" },
        encounter_date: { bsonType: ["date", "null"] },
        last_updated: { bsonType: "date" },
        note_type: {
          enum: ["progress_note", "consultation", "discharge_summary", "procedure_note"]
        },
        chief_complaint: { bsonType: ["string", "null"] },
        urgency: { enum: ["routine", "urgent", "stat"] },

        review_of_systems: {bsonType: ["object", "null"] },

        physical_exam: {
          bsonType: ["object", "null"],
          properties: {
            vitals: {
              bsonType: "object",
              properties: {
                bp_systolic: { bsonType: "int" },
                bp_diastolic: { bsonType: "int" },
                heart_rate: { bsonType: "int" },
                temperature: { bsonType: ["double", "int"] }
              }
            },
            findings: { bsonType: "string" }
          }
        },

        assessment: { bsonType: ["string", "null"] },
        plan: { bsonType: ["string", "null"] },
        icd10_codes: {
          bsonType: ["array", "null"],
          items: { bsonType: "string" }
        },

        signed: { bsonType: ["bool", "null"] },
        signed_date: { bsonType: ["date", "null"] },
      }
    }
  }, 
    validationLevel: "strict",
    validationAction: "error"
});

// Indexes
db.clinical_notes.createIndex({ mrn: 1 });
db.clinical_notes.createIndex({ provider_id: 1 });
db.clinical_notes.createIndex({ last_updated: -1 });
db.clinical_notes.createIndex({
  chief_complaint: "text",
  assessment: "text",
  plan: "text",
  "physical_exam.findings": "text"
});
db.clinical_notes.createIndex(
  { last_updated: 1 },
  { expireAfterSeconds: 60 * 60 * 24 * 365 * 5 }
);

/* =========================================================
   MEDICAL IMAGES METADATA (10-year TTL)
========================================================= */

db.createCollection("medical_images_metadata", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["mrn", "study_date", "modality", "dicom_metadata"],
      properties: {
        mrn: { bsonType: "string", description: "References PostgreSQL patient id" },
        study_date: { bsonType: "date" },
        modality: { bsonType: "string" },
        body_part: { bsonType: "string" },
        order_id: { bsonType: ["int", "null"], description: "References PostgreSQL order id" },
        study_description: { bsonType: "string" },

        dicom_metadata: {
          bsonType: "object",
          required: ["study_uid"],
          properties: {
            study_uid: { bsonType: "string" },
            series_count: { bsonType: "int" },
            image_count: { bsonType: "int" },
            slice_thickness: { bsonType: ["double", "int"] }
          }
        },

        radiologist_report: {
          bsonType: "object",
          properties: {
            provider_id: { bsonType: "int" },
            findings: { bsonType: "string" },
            impression: { bsonType: "string" },
            critical_finding: { bsonType: "bool" }
          }
        }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

// Indexes
db.medical_images_metadata.createIndex({ mrn: 1 });
db.medical_images_metadata.createIndex({ study_date: -1 });
db.medical_images_metadata.createIndex({ modality: 1 });
db.medical_images_metadata.createIndex(
  { study_date: 1 },
  { expireAfterSeconds: 60 * 60 * 24 * 365 * 10 }
);


/* =========================================================
   CARE PLANS (compound index)
========================================================= */

db.createCollection("care_plans", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["mrn", "provider_id", "creation_date", "status", "priority", "care_plan_type"],
      properties: {
        mrn: { bsonType: "string", description: "References PostgreSQL patient id" },
        provider_id: { bsonType: "int" },
        creation_date: { bsonType: "date" },
        status: { enum: ["active", "inactive", "draft", "completed"] },
        priority: { enum: ["high", "medium", "low"] },
        care_plan_type: { bsonType: "string" },

        diagnosis: {
          bsonType: ["object", "null"],
          properties: {
            icd10_code: { bsonType: "string" },
            description: { bsonType: "string" },
            diagnosed_on: { bsonType: "date" },
            provider_id: { bsonType: "int" }
          }
        },

        goals: {
          bsonType: ["array", "null"],
          items: {
            bsonType: "object",
            properties: {
              goal_id: { bsonType: "string" },
              description: { bsonType: "string" },
              target_date: { bsonType: "date" },
              status: { bsonType: "string" },
              metrics: { bsonType: "object" }
            }
          }
        },

        protocol: {
          bsonType: ["array", "null"],
          items: { bsonType: "object" }
        },

        outcomes: {
          bsonType: ["array", "null"],
          items: { bsonType: "object" }
        },

        notes: {
          bsonType: ["array", "null"],
          items: {
            bsonType: "object",
            properties: {
              provider_id: { bsonType: "int" },
              timestamp: { bsonType: "date" },
              note: { bsonType: "string" }
            }
          }
        }
      }
    }
  },
    validationLevel: "strict",
    validationAction: "error"
});

// Indexes
db.care_plans.createIndex({ mrn: 1, provider_id: 1, care_plan_type: 1});

/* =========================================================
   PATIENT SURVEYS (5-year TTL)
========================================================= */

db.createCollection("patient_surveys", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: ["mrn", "ordered_by", "language", "started_at", "status"],
      properties: {
        mrn: { bsonType: "string", description: "References PostgreSQL patient id" },
        ordered_by: { bsonType: "int", description: "References PostgreSQL provider id" },
        administered_by: { enum: ["self", "oral"] },
        language: { enum: ["en", "es", "fr", "zh"] },
        started_at: { bsonType: "date" },
        completed_at: { bsonType: "date" },
        status: { enum: ["completed", "in-progress", "not-started"] },

        survey_meta: { bsonType: ["object", "null"] },
        responses: { bsonType: ["array", "null"] },
        scoring: { bsonType: ["object", "null"] },

        notes: {
          bsonType: ["array", "null"],
          items: {
            bsonType: "object",
            properties: {
              provider_id: { bsonType: "int" },
              timestamp: { bsonType: "date" },
              note: { bsonType: "string" }
            }
          }
        }
      }
    }
  }, 
    validationLevel: "strict",
    validationAction: "error"
});

// Indexes
db.patient_surveys.createIndex({ mrn: 1, ordered_by: 1, started_at: -1 });
db.patient_surveys.createIndex({ completed_at: -1 });
db.patient_surveys.createIndex({ status: 1 });
db.patient_surveys.createIndex(
  { completed_at: 1 },
  { expireAfterSeconds: 60 * 60 * 24 * 365 * 5 }
);

/* =========================================================
   TELEMEDICINE SESSIONS (15-year TTL)
========================================================= */

db.createCollection("telemedicine_sessions", {
  validator: {
    $jsonSchema: {
      bsonType: "object",
      required: [
        "mrn",
        "provider_id",
        "session_start",
        "status",
        "consent",
        "clinical_context",
        "created_at"
      ],
      properties: {
        mrn: {
          bsonType: "string",
          description: "References PostgreSQL patient MRN"
        },
        provider_id: {
          bsonType: "int",
          description: "References PostgreSQL provider id"
        },
        appointment_id: {
          bsonType: ["int", "null"],
          description: "References PostgreSQL appointment id"
        },

        session_start: { bsonType: "date" },
        session_end: { bsonType: ["date", "null"] },
        duration_seconds: { bsonType: ["int", "null"] },

        connection: {
          bsonType: "object",
          properties: {
            platform: { enum: ["Zoom", "Doxy.me", "Teams", "Custom"] },
            patient_ip: { bsonType: "string" },
            provider_ip: { bsonType: "string" },
            device: { bsonType: "string" },
            quality: { enum: ["stable", "minor_issues", "poor"] },
            disconnect_events: { bsonType: "int" }
          }
        },

        consent: {
          bsonType: "object",
          required: ["obtained", "timestamp"],
          properties: {
            obtained: { bsonType: "bool" },
            timestamp: { bsonType: "date" },
            recording_allowed: { bsonType: "bool" }
          }
        },

        clinical_context: {
          bsonType: "object",
          required: ["reason_for_visit", "visit_type"],
          properties: {
            reason_for_visit: { bsonType: "string" },
            cpt_code: { bsonType: ["string", "null"] },
            visit_type: { enum: ["initial", "follow-up", "urgent", "consult"] }
          }
        },

        links: {
          bsonType: ["object", "null"],
          properties: {
            linked_note_id: { bsonType: ["objectId", "null"] },
            care_plan_id: { bsonType: ["objectId", "null"] },
            survey_id: { bsonType: ["objectId", "null"] }
          }
        },

        status: {
          enum: ["scheduled", "in-progress", "completed", "cancelled", "failed"]
        },

        created_at: { bsonType: "date" }
      }
    }
  },
  validationLevel: "strict",
  validationAction: "error"
});

// Indexes
db.telemedicine_sessions.createIndex({ mrn: 1, session_start: -1 });
db.telemedicine_sessions.createIndex({ provider_id: 1, session_start: -1 });
db.telemedicine_sessions.createIndex({ status: 1 });
db.telemedicine_sessions.createIndex({ "clinical_context.reason_for_visit": "text" });
db.telemedicine_sessions.createIndex(
  { session_start: 1 },
  { expireAfterSeconds: 60 * 60 * 24 * 365 * 15 }
);

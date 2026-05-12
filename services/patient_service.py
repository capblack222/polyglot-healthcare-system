"""
ENPM818T_Healthcare_Team4/services/patient_service.py
Implements business logic for patient-related operations.
Translates database exceptions into domain errors (ValueError) for the CLI.
"""

from psycopg import OperationalError, InterfaceError
from dataclasses import asdict, is_dataclass
from repositories.postgres.patient_repo import PatientRepository
from repositories.postgres.insurance_repo import InsuranceRepository
from repositories.postgres.prescription_repo import PrescriptionRepository
from repositories.postgres.provider_repo import ProviderRepository
from repositories.postgres.appointment_repo import AppointmentRepository
from repositories.postgres.lab_order_repo import LabOrderRepository
from repositories.postgres.medication_repo import MedicationRepository
from repositories.mongodb.clinical_notes_repo import ClinicalNotesRepository
from repositories.mongodb.care_plans_repo import CarePlansRepository
from repositories.neo4j.knowledge_graph_repository import KnowledgeGraphRepository

class PatientService:

    def __init__(self) -> None:
        self._patient_repo = PatientRepository()
        self._patient_insurance = InsuranceRepository()
        self._prescription_repo = PrescriptionRepository()
        self._provider_repo = ProviderRepository()
        self._appointment_repo = AppointmentRepository()
        self._lab_order_repo = LabOrderRepository()
        self._medication_repo = MedicationRepository()
        self._clinical_notes_repo = ClinicalNotesRepository()
        self._care_plans_repo = CarePlansRepository()
        self._neo4j_repo = KnowledgeGraphRepository()

    def get_patient_by_mrn(self, mrn: str) -> dict:
        patient_details = self._call_repository_method(self._patient_repo.find_by_id, mrn)
        if not patient_details:
            raise ValueError(f"Patient details not found for MRN {mrn}")
        
        insurance_details = self._call_repository_method(self._patient_insurance.find_by_mrn, mrn)
        active_prescriptions = self._call_repository_method(self._prescription_repo.find_active_prescriptions, mrn)
        result = {**patient_details, **insurance_details}
        if active_prescriptions:
            result["active_prescriptions"] = active_prescriptions
        return result

    def get_complete_record(self, mrn:str):
        patient_details = self.get_patient_by_mrn(mrn)
        primary_provider_id = patient_details.get("primary_provider_id")
        if primary_provider_id:
            self._add_provider_details(primary_provider_id, patient_details)
        active_prescriptions = patient_details.pop("active_prescriptions", [])     

        appointments = self._call_repository_method(self._appointment_repo.find_by_patient, mrn)
        lab_orders = self._call_repository_method(self._lab_order_repo.find_by_mrn, mrn)

        med_ids = [p["medication_id"] for p in active_prescriptions]
        medications = self._call_repository_method(self._medication_repo.find_by_ids, med_ids)
        med_name_map = {m["medication_id"]: m["medication_name"] for m in medications}
        for prescription in active_prescriptions:
            prescription["medication_name"] = med_name_map.get(
                prescription.get("medication_id")
            )
        med_names = [m["medication_name"] for m in medications]

        notes = self._clinical_notes_repo.find_by_patient(mrn, limit=10)
        for note in notes:
            if note.get("provider_id"):
                self._add_provider_details(note.get("provider_id"), note)
        
        plans = self._care_plans_repo.find_by_patient(mrn, limit=10)

        interaction_alerts = self._neo4j_repo.get_drug_interactions(
            med_names
        )

        return {
            "demographics": patient_details,
            "appointments": appointments,
            "active_prescriptions": active_prescriptions,
            "labs": lab_orders,
            "clinical_notes": notes,
            "care_plans": plans,
            "safety_alerts": interaction_alerts,
        }    

    def _add_provider_details(self, provider_id, details):
        provider_details = (
            self._call_repository_method(
                self._provider_repo.find_by_id,
                provider_id
            )
        )
        if not provider_details:
            return
        details["provider_name"] = provider_details["first_name"] + " " + provider_details["last_name"]
        details["primary_provider_npi"] = provider_details.get("npi")
        
    def _call_repository_method(self, repository_func, *args):
        """Call a repository method with error handling for database exceptions"""
        try:
            result = repository_func(*args)
        except (OperationalError, InterfaceError) as e:
            raise ValueError("Could not connect to the database. Please try again later.") from e
        except (Exception) as e:
            raise ValueError("An error occured while retreiving patient details") from e
        if is_dataclass(result) and not isinstance(result, type):
            return asdict(result)
        if isinstance(result, list):
            return [asdict(r) if is_dataclass(r) and not isinstance(r, type) else r for r in result]
        return result
    

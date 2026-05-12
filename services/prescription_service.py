"""
ENPM818T_Healthcare_Team4/services/prescription_service.py
Implements business logic for prescription-safety-related operations.
Translates database exceptions into domain errors (ValueError) for the CLI.
"""

from psycopg import OperationalError, InterfaceError
from dataclasses import asdict, is_dataclass
from datetime import date
from repositories.postgres.patient_repo import PatientRepository
from repositories.postgres.provider_repo import ProviderRepository
from repositories.postgres.medication_repo import MedicationRepository
from repositories.postgres.prescription_repo import PrescriptionRepository
from repositories.neo4j.knowledge_graph_repository import KnowledgeGraphRepository
from models.prescription import Prescription
from cli import helper

class PrescriptionService:

    def __init__(self) -> None:
        self._patient_repo = PatientRepository()
        self._provider_repo = ProviderRepository()
        self._medication_repo = MedicationRepository()
        self._prescription_repo = PrescriptionRepository()
        self._neo4j_repo = KnowledgeGraphRepository()

    def check_safety(self, mrn:str, medication_name:str, dosage:str):
        patient_results = self._call_repository_method(self._patient_repo.find_by_id, mrn)
        if not patient_results:
            raise ValueError(f"Patient {mrn} is not in the system")
        
        medication = self._call_repository_method(self._medication_repo.find_by_name, medication_name)
        if not medication:
            raise ValueError(f"Medication {medication_name} is not in the system")
        
        active_prescriptions = self._call_repository_method(self._prescription_repo.find_active_prescriptions, mrn)
        med_ids = [p["medication_id"] for p in active_prescriptions]
        medications = self._call_repository_method(self._medication_repo.find_by_ids, med_ids)
        med_names = [m["medication_name"] for m in medications]

        interactions = self._neo4j_repo.get_interactions_for_medication(medication_name, med_names)

        result = {
            "patient_name": patient_results["first_name"] + " " + patient_results["last_name"],
            "active_medications": med_names,
            "interactions": interactions,
        }

        if len(interactions) == 0:
            prescription_obj = Prescription(
                mrn=mrn,
                medication_id=medication["medication_id"],
                max_num_refills=0,
                prescription_status="active",
                dosage=dosage,
                provider_id=1,
                date_prescribed=date.today()
            )
            prescription = self._prescription_repo.create(prescription_obj)
            result["prescription"] = prescription

            provider_details = (
                self._call_repository_method(
                    self._provider_repo.find_by_id,
                    1
                )
            )
            result["prescription_provider_name"] = provider_details["first_name"] + " " + provider_details["last_name"]
            result["prescription_provider_npi"] = provider_details.get("npi")

        return result
    
    def _call_repository_method(self, repository_func, *args):
        """Call a repository method with error handling for database exceptions"""
        try:
            result = repository_func(*args)
        except (OperationalError, InterfaceError) as e:
            raise ValueError("Could not connect to the database. Please try again later.") from e
        except (Exception) as e:
            raise ValueError("An error occured while retreiving patient details") from e
        return helper.normalize(result)
    
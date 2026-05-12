from repositories.mongodb.mongo_base_repository import MongoBaseRepository

class ClinicalNotesRepository(MongoBaseRepository):
    collection_name = "clinical_notes"

    def find_by_patient(self, mrn: str, limit: int):
        return self._find_all(
            {"mrn": mrn},
            sort=[("encounter_date", -1)],
            limit=limit
        )
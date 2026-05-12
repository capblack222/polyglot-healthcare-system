from models.medication import Medication
from repositories.postgres.base_repository import BaseRepository


class MedicationRepository(BaseRepository):

    def find_by_ids(self, medication_ids):
        rows = self._fetch_all(
            """
            SELECT *
            FROM medication
            WHERE medication_id = ANY(%s)
            """,
            (medication_ids,)
        )
        return [Medication.from_row(r) for r in rows]

    def find_all(self):
        rows = self._fetch_all(
            "SELECT * FROM medication ORDER BY medication_id",
            ()
        )
        return [Medication.from_row(r) for r in rows]
    
    def find_by_name(self, medication_name):
        row = self._fetch_one(
            "SELECT * FROM medication WHERE medication_name = %s",
            (medication_name,)
        )
        return Medication.from_row(row) if row else None

from models.lab_order import LabOrder
from repositories.postgres.base_repository import BaseRepository


class LabOrderRepository(BaseRepository):

    def find_by_mrn(self, mrn):
        rows = self._fetch_all(
            """
            SELECT * FROM lab_order
            WHERE mrn = %s
            """,
            (mrn,)
        )
        return [LabOrder.from_row(r) for r in rows]

    def find_all(self):
        rows = self._fetch_all(
            "SELECT * FROM lab_order ORDER BY order_id",
            ()
        )
        return [LabOrder.from_row(r) for r in rows]
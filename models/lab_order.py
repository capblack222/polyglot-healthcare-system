from dataclasses import dataclass
from datetime import datetime

@dataclass
class LabOrder:
    order_id: int
    mrn: str
    date_ordered: datetime
    lab_priority: str
    is_completed: bool
    provider_id: int | None = None
    facility_id: int | None = None


    @classmethod
    def from_row(cls, row: dict | None):
        if not row:
            return None
        return cls(
            order_id=row["order_id"],
            mrn=row["mrn"],
            provider_id=row.get("provider_id"),
            facility_id=row.get("facility_id"),
            date_ordered=row["date_ordered"],
            lab_priority=row["lab_priority"],
            is_completed=row["is_completed"],
        )
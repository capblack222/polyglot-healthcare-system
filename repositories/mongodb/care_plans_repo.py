from repositories.mongodb.mongo_base_repository import MongoBaseRepository

class CarePlansRepository(MongoBaseRepository):
    collection_name = "care_plans"

    def find_by_patient(self, mrn: str, limit: int):
        return self._find_all(
            {"mrn": mrn},
            limit=limit
        )
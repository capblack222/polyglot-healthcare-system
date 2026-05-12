from config.mongodb import MongoDBConfig

class MongoBaseRepository:
    collection_name: str | None = None

    @property
    def collection(self):
        if not self.collection_name:
            raise ValueError("collection_name must be set in subclass")
        return MongoDBConfig.get_collection(self.collection_name)
    
    def _find_one(self, filter_query: dict, projection: dict | None = None):
        return self.collection.find_one(filter_query, projection)
    
    def _find_all(
        self,
        filter_query: dict,
        projection: dict | None = None,
        sort: list[tuple[str, int]] | None = None,
        limit: int | None = None,
    ):
        cursor = self.collection.find(filter_query, projection)
        if sort:
            cursor = cursor.sort(sort)
        if limit:
            cursor = cursor.limit(limit)
        return list(cursor)
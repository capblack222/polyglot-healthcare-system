from config.neo4j_config import Neo4jConfig

class Neo4jBaseRepository:
    def _read(self, query: str, params: dict | None = None):
        driver = Neo4jConfig.get_driver()
        db_name = Neo4jConfig.get_database_name()

        with driver.session(database=db_name) as session:
            result = session.run(query, params or {})
            return [record.data() for record in result]
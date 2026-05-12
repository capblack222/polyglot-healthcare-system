from repositories.neo4j.neo4j_base_repo import Neo4jBaseRepository

class KnowledgeGraphRepository(Neo4jBaseRepository):
    def get_drug_interactions(self, med_names: list[str]):
        query = """
        MATCH (m:Medication)-[r:INTERACTS_WITH]->(other:Medication)
        WHERE m.name IN $med_names
        AND other.name IN $med_names
        AND m.name < other.name
        RETURN
            m.name AS medication_1,
            other.name AS medication_2,
            r.severity AS severity,
            r.description AS description
        ORDER BY medication_1, medication_2
        """
        return self._read(query, {"med_names": med_names})
    
    def get_interactions_for_medication(self, med_name: str, other_med_names: list[str]):
        query = """
        MATCH (m:Medication {name: $med_name})-[r:INTERACTS_WITH]->(other:Medication)
        WHERE other.name IN $other_med_names
        AND other.name <> $med_name
        RETURN
            m.name AS medication_1,
            other.name AS medication_2,
            r.severity AS severity,
            r.description AS description
        ORDER BY medication_2
        """
        return self._read(query, {
            "med_name": med_name,
            "other_med_names": other_med_names
        })
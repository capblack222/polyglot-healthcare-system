"""
ENPM818T_Healthcare_Team4/main.py
Entry point. Responsibilities:
  1. Initialize the connection pool (once at startup).
  2. Start the CLI loop.
  3. Close the pool on exit.
"""

from config.database import DatabaseConfig
from config.mongodb import MongoDBConfig
from config.neo4j_config import Neo4jConfig
from cli import main as cli_main


def main() -> None:
    try:
        DatabaseConfig.initialize()
        MongoDBConfig.initialize()
        Neo4jConfig.initialize()
    except Exception as e:
        print(f"Failed to connect to the database: {e}")
        DatabaseConfig.close()
        MongoDBConfig.close()
        Neo4jConfig.close()
        raise SystemExit(1)
    try:
        cli_main.main()
    finally:
        DatabaseConfig.close()
        MongoDBConfig.close()
        Neo4jConfig.close()



if __name__ == "__main__":
    main()
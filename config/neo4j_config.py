"""
ENPM818T_Healthcare_Team4/config/neo4j_config.py
Defines Neo4jConfig class to manage Neo4j driver lifecycle.
"""

import os
from dotenv import load_dotenv
from neo4j import GraphDatabase, Driver

load_dotenv()

class Neo4jConfig:
    _driver: Driver | None = None

    @classmethod
    def _uri(cls) -> str:
        return os.getenv("NEO4J_URI", "neo4j://localhost:7687")

    @classmethod
    def _user(cls) -> str:
        return os.getenv("NEO4J_USER", "neo4j")

    @classmethod
    def _password(cls) -> str:
        return os.getenv("NEO4J_PASSWORD", "password")

    @classmethod
    def _database(cls) -> str:
        return os.getenv("NEO4J_DATABASE", "neo4j")

    @classmethod
    def initialize(cls) -> None:
        """Create Neo4j driver. Call once at application startup in main.py."""
        cls._driver = GraphDatabase.driver(
            cls._uri(),
            auth=(cls._user(), cls._password())
        )
        cls._driver.verify_connectivity()

    @classmethod
    def get_driver(cls):
        if cls._driver is None:
            cls.initialize()
        return cls._driver
    
    @classmethod
    def get_database_name(cls) -> str:
        return cls._database()

    @classmethod
    def close(cls) -> None:
        """Close Neo4j driver. Call once at application exit in main.py."""
        if cls._driver is not None:
            cls._driver.close()
            cls._driver = None
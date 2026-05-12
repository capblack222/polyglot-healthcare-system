"""
ENPM818T_Healthcare_Team4/config/mongodb.py
Defines MongoDBConfig class to manage MongoDB client lifecycle.
"""

import os
from dotenv import load_dotenv
from pymongo import MongoClient

load_dotenv()

class MongoDBConfig:
    _client: MongoClient | None = None
    _db = None

    @classmethod
    def _uri(cls) -> str:
        host = os.getenv("MONGO_HOST", "127.0.0.1")
        port = os.getenv("MONGO_PORT", "27017")
        return f"mongodb://{host}:{port}"

    @classmethod
    def _db_name(cls) -> str:
        return os.getenv("MONGO_DB", "healthcare_mongo")

    @classmethod
    def initialize(cls) -> None:
        """Create MongoDB client. Call once at application startup in main.py."""
        cls._client = MongoClient(cls._uri())
        cls._client.admin.command("ping")
        cls._db = cls._client[cls._db_name()]

    @classmethod
    def get_client(cls):
        if cls._client is None:
            cls.initialize()
        return cls._client
    
    @classmethod
    def get_database(cls):
        if cls._db is None:
            cls.initialize()
        return cls._db

    @classmethod
    def get_collection(cls, name: str):
        return cls.get_database()[name]

    @classmethod
    def close(cls) -> None:
        """Close MongoDB client. Call once at application exit in main.py."""
        if cls._client is not None:
            cls._client.close()
            cls._client = None
            cls._db = None
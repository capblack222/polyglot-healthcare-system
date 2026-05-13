# Healthcare Management System - for GP3

This project implements a comprehensive healthcare database system using PostgreSQL, MongoDB, Neo4j and Python. It translates a conceptual healthcare design into a fully functional polyglot database system with realistic synthetic data, supports clinical and administrative queries, and provides a menu-driven command-line interface for interaction.

![Python](https://img.shields.io/badge/Python-3.10+-blue)
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Database-blue)
![Neo4j](https://img.shields.io/badge/Neo4j-Graph%20DB-008CC1?logo=neo4j&logoColor=white)
![MongoDB](https://img.shields.io/badge/MongoDB-NoSQL-47A248?logo=mongodb&logoColor=white)
![CLI](https://img.shields.io/badge/Interface-CLI-green)

---

## 📑 Table of Contents

* [Project Scope](#-project-scope)
* [Learning Objectives](#-learning-objectives)
* [Prerequisites](#-prerequisites)
* [Docker Quick Start](#️--docker-quick-start)
* [Install Dependencies](#install-dependencies)
* [Architecture/Design Summary](#️-architecturedesign-summary)
  * [Polyglot Architecture Summary](#polyglot-architecture-summary)
  * [Database Design Highlights](#-database-design-highlights)
  * [Application Design Overview](#-application-design-overview)
* [Key Safety Features](#️-key-safety-features)
  * [Drug-Interaction Checking with Neo4j](#drug-interaction-checking-with-neo4j)
  * [Prescription Safety Check](#prescription-safety-check)
* [SQL, MongoDB, and Cypher Queries](#-sql-mongodb-and-cypher-queries)
* [Features](#-features)
* [Project Structure](#️-project-structure)
* [Final Notes](#️-final-notes)
* [Contributors](#contributors)

---

## 🎯 Project Scope


This project implements a complete GP3 polyglot healthcare management system using PostgreSQL, MongoDB, Neo4j, Python, and Docker Compose.

The system extends the GP2 PostgreSQL healthcare database by adding:

- PostgreSQL as the authoritative transactional system of record.
- MongoDB for semi-structured clinical documents such as notes, care plans, imaging metadata, and patient surveys.
- Neo4j for a reusable medical knowledge graph supporting clinical decision support.
- Python repository and service layers for cross-database workflows.
- A unified CLI for patient lookup, complete patient record review, and prescription safety checking.
- Docker Compose deployment for PostgreSQL, MongoDB, Neo4j, seed containers, and the Python application.

---

## 🎓 Learning Objectives

By completing this project, we achieved the following:

- Designed a three-database polyglot persistence architecture.
- Used PostgreSQL for structured, transactional healthcare data.
- Designed MongoDB collections for flexible clinical documentation.
- Implemented MongoDB indexes and clinical document queries.
- Built a Neo4j medical knowledge graph with diseases, medications, symptoms, lab tests, interactions, contraindications, and treatment pathways.
- Wrote Cypher queries for clinical decision support and drug-interaction checking.
- Integrated PostgreSQL, MongoDB, and Neo4j through Python repository and service layers.
- Implemented unified CLI workflows across multiple databases.
- Deployed the complete system using Docker Compose.

---

## 📋 Prerequisites

Make sure the following are installed on your system:

* **Python 3.9+**
* **PostgreSQL 13+**
* `pip` (Python package manager)
* **Docker Desktop**
* **Neo4j Desktop**
* **MongoDB** and **MongoDB Server**

---

## ▶️ 🚀 Docker Quick Start

The application exposes a unified CLI that connects to all three databases through one interface. Users can perform transactional operations, review document based clinical data and run graph traversal safety checks without switching tools or querying each database manually. The whole application has been dockerized for ease of deployment. Follow the below commands to run the application.

In the root directory, run the following commands

1. Build docker containers
```bash
docker-compose up --build
```

2. In a new terminal run the interactive CLI
```bash
docker-compose attach app
```
Note: By the time the above command is run, the menu options will already have been logged. Therefore, click enter to see the options again.

3. To stop docker containers and clean the database data
```bash
docker-compose down -v
```

The CLI provides the following options:

* Patient lookup
* Provider appointments
* Dashboard analytics
* Provider search by NPI
* Complete patient record
* Prescription safety check
* Exit the application

---

## Install Dependencies

```bash
pip install -r requirements.txt
```
---


## 🏗️ Project Structure

```
ENPM818T_Healthcare_Team4/
├──config/
│    ├── database.py                # PostgreSQL Database connection details
│    ├── mongodb.py                 # MongoDB Database connection details
│    └── neo4j_config.py            # Neo4j Database connection details
│
├── postgresql/
│    ├── 01-schema.sql              # Database schema
│    ├── 02-data.sql                # Sample data
│    └── queries.sql                # Sample queries
|
├── mongodb/
│    ├── mongo_setup.js             # Database schema
│    ├── mongo_data.js              # Sample data
│    └── mongo_queries.js           # Sample queries
|
├── neo4j/
│    ├── graph_setup.cypher         # Database schema
│    ├── graph_data.cypher          # Sample data
│    └── graph_queries.cypher       # Sample queries
|
├── tests/
│    ├── test_services.py           # Testing scripts for services
│    └── test_repositories.py       # Testing scripts for Repositories
|
├── repositories/
│    ├── mongodb/                   # mongodb repository
│    ├── neo4j/                     # neo4j cypher queries
│    └── postgres/                  # SQL queries and CRUD operations
|
├── docs/
│   ├── polyglot_design.pdf
│   └── technical_report.pdf
|
├── main.py                         # Starting point of the application
├── cli/                            # CLI interface
├── services/                       # Business logic layer
├── models/                          # Data classes for entities
├── .env                            # Environment variables store
├── .env.example
├── requirements.txt
├── team_contributions.md           # Contributions made by each team member
└── README.md
```

---

## 🏗️ Architecture/Design Summary

### *Polyglot Architecture Summary*

| Database | Data Stored | Why This Database Was Used | Example Workflows |
|---|---|---|---|
| PostgreSQL | Patients, providers, facilities, appointments, prescriptions, medications, labs, admissions, insurance, claims, payments | Best for structured transactional data requiring ACID guarantees, foreign keys, constraints, and consistent writes | Patient lookup, prescriptions, appointments, labs, insurance, billing |
| MongoDB | Clinical notes, imaging metadata, care plans, patient surveys, telemedicine-style documents | Best for semi-structured clinical documents with variable fields, nested data, and flexible schemas | Recent clinical notes, care plan review, document-style patient context |
| Neo4j | Diseases, medications, symptoms, lab tests, drug interactions, contraindications, treatment pathways, monitoring requirements | Best for relationship-heavy clinical knowledge requiring graph traversal | Drug-interaction checking, prescription safety check, treatment pathways, symptom-based reasoning |
---

### ✨ Database Design Highlights

### PostgreSQL Highlights

- Stores structured transactional healthcare data
- Includes patients, providers, appointments, prescriptions, medications, labs, admissions, insurance, claims, and payments
- Enforces relational integrity through primary keys, foreign keys, CHECK constraints, and indexes
- Uses triggers for automatic `updated_at` timestamp maintenance
- Serves as the authoritative system of record for patient and prescription data

### MongoDB Highlights

- Stores semi-structured clinical documents
- Supports clinical notes, imaging metadata, care plans, and patient surveys
- Uses flexible schemas for different note and document types
- Uses indexes for patient timelines, text search, and clinical document retrieval

### Neo4j Highlights

- Models reusable clinical knowledge as a graph
- Includes Disease, Medication, Symptom, and LabTest nodes
- Includes INTERACTS_WITH, TREATED_BY, CONTRAINDICATED_IN, PRESENTS_WITH, REQUIRES_TEST, and MONITORS relationships
- Supports graph traversal for drug-interaction checking and clinical decision support
- Powers the prescription safety workflow before new prescriptions are committed to PostgreSQL

---

### 🧠 Application Design Overview

The application follows a layered architecture so that database access, business logic, and user interaction remain separated. This makes the system easier to maintain even though it connects to three different database engines.

### Configuration Layer

The `config/` layer manages database connections for all three databases:

- `database.py` manages the PostgreSQL connection pool.
- `mongodb.py` manages the MongoDB client and collection access.
- `neo4j_config.py` manages the Neo4j driver connection.

This keeps connection setup and environment-variable handling separate from application logic.

### Repository Layer

The `repositories/` layer contains database-specific query logic:

- `repositories/postgres/` handles structured SQL queries and CRUD-style access for patients, providers, appointments, prescriptions, labs, insurance, and related relational data.
- `repositories/mongodb/` retrieves flexible clinical documents such as clinical notes and care plans.
- `repositories/neo4j/` runs Cypher queries for graph-based clinical decision support, including drug-interaction checks.

Repositories return Python-friendly objects or dictionaries so the service layer does not need to directly manage SQL, MongoDB, or Neo4j driver details.

### Service Layer

The `services/` layer contains business logic that combines results across databases. For example:

- The Complete Patient Record workflow combines PostgreSQL demographics, appointments, prescriptions, and labs with MongoDB clinical notes and Neo4j medication safety alerts.
- The Prescription Safety Check validates the patient and medication in PostgreSQL, checks the proposed medication against active medications in Neo4j, and only inserts the prescription into PostgreSQL if no unsafe interaction is found.

This layer is responsible for enforcing cross-database workflow rules.

### CLI Layer

The `cli` layer provides the menu-driven user interface. It accepts user input, calls the appropriate service methods, and formats the results for display.

The CLI supports operations such as patient lookup, provider appointment lookup, dashboard analytics, complete patient record review, and prescription safety checking.

### Models

The `models` layer contains Python dataclasses representing application entities such as patients, appointments, prescriptions, and related healthcare objects. These models help standardize how structured data is passed between repositories, services, and the CLI.

Overall, this design keeps the system modular: PostgreSQL handles transactional records, MongoDB handles flexible clinical documents, Neo4j handles medical knowledge traversal, and the Python service layer coordinates them into unified healthcare workflows.

---

## 🛡️ Key Safety Features

### Drug-Interaction Checking with Neo4j

The system uses Neo4j as a clinical decision-support layer for medication safety. The Neo4j graph stores medications as nodes and drug-drug interactions as `INTERACTS_WITH` relationships. Each interaction includes clinical properties such as severity, evidence level, and description.

During the Complete Patient Record workflow, the application retrieves the patient’s active prescriptions from PostgreSQL, resolves the medication names, and sends the medication list to Neo4j. Neo4j checks all pairwise medication combinations and returns any known interactions as safety alerts.

### Prescription Safety Check

Before a new prescription is inserted into PostgreSQL, the system performs a safety check:

1. PostgreSQL validates the patient by MRN.
2. PostgreSQL validates the requested medication.
3. PostgreSQL retrieves the patient’s active prescriptions.
4. The service layer resolves active prescription medication IDs into medication names.
5. Neo4j checks the proposed medication against the active medication list.
6. If interactions are found, the CLI displays warnings and the prescription is not inserted.
7. If no interactions are found, the new prescription is committed to PostgreSQL.

This creates a conditional write workflow where Neo4j acts as a safety gate before PostgreSQL stores the final prescription record.

---


## 📊 SQL, MongoDB, and Cypher Queries

The project includes query files for all three databases:

- `postgresql/queries.sql`: SQL queries for clinical, operational, and financial workflows
- `mongodb/mongo_queries.js`: MongoDB aggregation, text search, and array queries for clinical documents
- `neo4j/graph_queries.cypher`: Cypher queries for clinical decision support, drug-interaction checking, contraindication checks, and symptom-based traversal

⚠️ Note: Queries were adjusted to reflect the synthetic dataset.

---



## ✨ Features

- Patient lookup using PostgreSQL
- Provider appointment lookup using PostgreSQL
- Dashboard analytics using PostgreSQL aggregate queries
- Provider search by NPI
- Recent clinical note retrieval from MongoDB
- Complete Patient Record workflow combining PostgreSQL, MongoDB, and Neo4j
- Prescription Safety Check using PostgreSQL validation and Neo4j drug-interaction traversal
- MongoDB clinical document storage with flexible schemas
- Neo4j medical knowledge graph for clinical decision support
- Docker Compose deployment for reproducible multi-database startup

---

## ⚠️ Final Notes


- All patient, provider, prescription, lab, insurance, MongoDB clinical document, and Neo4j graph data used in this project is fully synthetic. No real patient, provider, or healthcare organization data is included.

- Before running the application locally, update your `.env` file using `.env.example` as the reference. Replace placeholder values with your local PostgreSQL, MongoDB, and Neo4j credentials.

- PostgreSQL stores the authoritative transactional healthcare data, including patients, appointments, prescriptions, labs, admissions, insurance, and claims.

- MongoDB stores flexible clinical documents such as clinical notes, imaging metadata, care plans, and patient surveys.

- Neo4j stores reusable medical knowledge such as diseases, medications, symptoms, lab tests, drug interactions, contraindications, treatment pathways, and monitoring relationships.

- The prescription safety workflow depends on medication names matching between PostgreSQL and Neo4j. If medication names are changed in one database, the corresponding values should be updated in the other database as well.

- To reseed the databases from scratch, remove existing Docker volumes before restarting the system. Otherwise, previously loaded database state may persist.

- In a real production system, sensitive credentials should never be committed to source control. They are included here only because the GP3 grading instructions require reproducible execution.

---

## Contributors

* Lillian Mueller (UID: 115869684)
* Nishtha Gupta (UID: 122031197)
* Rozan Sonnadara (UID: 122359826)
* Simran Mohapatra (UID: 121957467)

To check individual contributions, please check [Team Contributions File](./team_contributions.md)

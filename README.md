# Airbnb Analytics Platform

An end-to-end Data Engineering project that ingests Airbnb data from Amazon S3 into Databricks Delta Lake, transforms it using dbt, and delivers an analytics-ready data warehouse following the Medallion Architecture.

---

## Project Overview

This project demonstrates how a modern data engineering pipeline is designed using AWS and Databricks. Raw Airbnb data is stored in Amazon S3, processed through Bronze, Silver, and Gold layers in Databricks, and transformed with dbt into analytical models such as One Big Table (OBT) and Star Schema.

The project follows industry best practices including incremental loading, Slowly Changing Dimensions (SCD Type 2), data quality testing, and dimensional modeling.

---

## Architecture

<img width="1920" height="1080" alt="Poster" src="https://github.com/user-attachments/assets/44012fbb-ebf0-42b7-a6d6-83d73c8d8c8d" />


```
                    Amazon S3
                        │
                        ▼
              Databricks Delta Lake
                        │
        ┌───────────────┼───────────────┐
        ▼               ▼               ▼
     Bronze          Silver           Gold
        │               │               │
        └───────────────┼───────────────┘
                        ▼
                     dbt Models
                        │
          ┌─────────────┴─────────────┐
          ▼                           ▼
     One Big Table              Star Schema
                        │
                        ▼
              Analytics & Reporting
```

---

## dbt Lineage

<img width="1425" height="763" alt="Screenshot 2026-07-19 180514" src="https://github.com/user-attachments/assets/3af95d8d-71d6-472c-a2ea-37cf449a45a4" />

---
## Model Documentation


<img width="1476" height="861" alt="Screenshot 2026-07-19 181151" src="https://github.com/user-attachments/assets/950304f1-f882-454d-bd59-5c818d531370" />


# Tech Stack

| Category | Technologies |
|----------|--------------|
| Cloud | AWS |
| Storage | Amazon S3 |
| Security | AWS IAM |
| Compute | Databricks |
| Storage Format | Delta Lake |
| Transformation | dbt Core |
| Language | SQL, Python |
| Data Modeling | Star Schema, One Big Table |
| Version Control | Git, GitHub |

---

# Features

- End-to-End Data Engineering Pipeline
- Amazon S3 Data Ingestion
- Databricks Delta Lake Storage
- Medallion Architecture
- Bronze → Silver → Gold Layers
- Incremental Data Processing
- dbt Transformations
- Data Quality Testing
- dbt Snapshots (SCD Type 2)
- One Big Table (OBT)
- Star Schema Modeling
- AWS IAM Security
- Git Version Control

---

# Project Structure

```
airbnb-analytics-platform
│
├── analyses/
├── macros/
├── models/
│   ├── bronze/
│   ├── silver/
│   ├── gold/
│   ├── snapshots/
│   ├── tests/
│   └── sources.yml
│
├── seeds/
├── snapshots/
├── target/
├── tests/
├── dbt_project.yml
├── packages.yml
├── profiles.yml
├── README.md
└── requirements.txt
```

---

# Data Pipeline

```
Amazon S3
      │
      ▼
Raw CSV Files
      │
      ▼
Bronze Layer
      │
      ▼
Silver Layer
      │
      ▼
Gold Layer
      │
      ▼
dbt Models
      │
      ▼
One Big Table
      │
      ▼
Star Schema
      │
      ▼
Analytics
```

---

# Medallion Architecture

### Bronze Layer

- Raw data ingestion from Amazon S3
- Minimal transformations
- Historical data retention

### Silver Layer

- Data cleansing
- Standardization
- Deduplication
- Business rule implementation

### Gold Layer

- Business-ready datasets
- Fact and Dimension tables
- Analytical models

---

# dbt Features Used

- Incremental Models
- Snapshots
- Data Quality Tests
- Source Configuration
- Materializations
- Model Dependencies
- Documentation

---

# Data Modeling

## One Big Table (OBT)

Designed for simplified analytical queries by consolidating relevant business entities into a single denormalized table.

## Star Schema

Dimension Tables

- Dim Host
- Dim Listing
- Dim Location

Fact Tables

- Fact Listings

---

# Data Quality

The project includes automated dbt tests such as:

- Unique Tests
- Not Null Tests
- Accepted Values
- Relationship Tests

---

# Security

AWS IAM was used to manage secure access between Amazon S3 and Databricks.

---

# Key Learnings

- AWS Cloud Storage
- IAM Authentication
- Databricks Lakehouse
- Delta Lake
- dbt Transformations
- Incremental Processing
- Dimensional Modeling
- Data Warehouse Design
- Data Quality Validation

---

# Future Improvements

- Apache Airflow Orchestration
- Databricks Workflows
- CI/CD using GitHub Actions
- Unity Catalog
- Data Observability
- Automated Monitoring
- Real-Time Streaming with Auto Loader

---

# Author

**Arsath Mohamed**

Aspiring Multi-Cloud AI Data Engineer

LinkedIn: [https://www.linkedin.com/in/arsath-mohamed-710067323/](https://www.linkedin.com/in/arsath-mohamed-710067323/)

GitHub: [https://github.com/ArsathMohamed351](https://github.com/ArsathMohamed351)

---

## If you found this project useful, consider giving it a ⭐.

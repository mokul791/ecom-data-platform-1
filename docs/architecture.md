# Architecture Overview

- Environments: dev, stg, prod (separate GCP projects).
- Storage: GCS raw/staging/logs. Warehouse: BigQuery bronze/silver/gold/ml/sandbox.
- Governance: Dataplex lakes/zones/assets; Data Catalog tag templates; Policy tags.
- Transformation: Dataform.
- Orchestration: Cloud Composer (Airflow).
- Ingestion: Cloud Run jobs + Pub/Sub topics.
- Observability: Cloud Monitoring + logs/alerts.

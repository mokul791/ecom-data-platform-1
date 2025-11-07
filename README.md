# E-Commerce Data Platform (GCP)

This repository contains infrastructure-as-code (Terraform), ingestion pipelines,
transformations (Dataform), governance configs (Dataplex, Data Catalog, policy tags),
and CI/CD for a production-grade analytics platform.

## Quick start
1) Create a remote state bucket once (see `ops/scripts/bootstrap_state_bucket.sh`).
2) Authenticate to GCP: `gcloud auth application-default login`.
3) Deploy infra (dev): `cd infra && make init ENV=dev && make apply ENV=dev`.
4) Build and push a sample ingestion job image (see `ops/cloudbuild/build-run-images.yaml`).

## Structure
See `docs/architecture.md` and the folder READMEs for details.

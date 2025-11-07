module "globals" {
  source = "../../globals"
}

# Enable core APIs
resource "google_project_service" "apis" {
  for_each = toset([
    "bigquery.googleapis.com",
    "bigqueryconnection.googleapis.com",
    "storage.googleapis.com",
    "iam.googleapis.com",
    "pubsub.googleapis.com",
    "run.googleapis.com",
    "cloudbuild.googleapis.com",
    "secretmanager.googleapis.com",
    "composer.googleapis.com",
    "dataplex.googleapis.com",
    "logging.googleapis.com",
    "monitoring.googleapis.com"
  ])
  project            = var.project_id
  service            = each.value
  disable_on_destroy = false
}

module "vpc" {
  source        = "../../modules/networking"
  project_id    = var.project_id
  name          = "${local.prefix}-vpc"
  region        = var.region
  vpc_cidr      = var.vpc_cidr
  common_labels = local.common_labels
  depends_on    = [google_project_service.apis]
}

module "raw_bucket" {
  source        = "../../modules/gcs-bucket"
  name          = "${var.project_id}-${local.prefix}-raw"
  location      = "US"
  lifecycle_days_delete = 90
  common_labels = merge(local.common_labels, { tier = "bronze" })
}

module "bq_bronze" {
  source         = "../../modules/bigquery-dataset"
  dataset_id     = "bronze"
  location       = var.bq_location
  description    = "Raw ingested data"
  default_labels = merge(local.common_labels, { tier = "bronze" })
}

module "bq_silver" {
  source         = "../../modules/bigquery-dataset"
  dataset_id     = "silver"
  location       = var.bq_location
  description    = "Conformed, cleaned"
  default_labels = merge(local.common_labels, { tier = "silver" })
}

module "bq_gold" {
  source         = "../../modules/bigquery-dataset"
  dataset_id     = "gold"
  location       = var.bq_location
  description    = "Analytics marts"
  default_labels = merge(local.common_labels, { tier = "gold" })
}

# Example gold table
module "bq_table_fact_conversion" {
  source      = "../../modules/bigquery-table"
  dataset_id  = module.bq_gold.dataset_id
  table_id    = "fact_conversion"
  schema_json = jsonencode([
    { name="event_date",      type="DATE",      mode="REQUIRED" },
    { name="session_id",      type="STRING",    mode="REQUIRED" },
    { name="user_pseudo_id",  type="STRING",    mode="NULLABLE" },
    { name="channel",         type="STRING",    mode="NULLABLE" },
    { name="source",          type="STRING",    mode="NULLABLE" },
    { name="medium",          type="STRING",    mode="NULLABLE" },
    { name="orders",          type="INT64",     mode="NULLABLE" },
    { name="revenue",         type="NUMERIC",   mode="NULLABLE" },
    { name="aov",             type="NUMERIC",   mode="NULLABLE" },
    { name="conversions",     type="INT64",     mode="NULLABLE" }
  ])
  partition = { type = "DAY", field = "event_date" }
  labels    = local.common_labels
}

module "sa_ingest" {
  source        = "../../modules/service-account"
  account_id    = "sa-${local.prefix}-ingest"
  display_name  = "Ingestion SA"
  project_id    = var.project_id
  roles = [
    "roles/storage.objectAdmin",
    "roles/pubsub.publisher",
    "roles/bigquery.dataEditor"
  ]
  common_labels = local.common_labels
}

module "sa_transform" {
  source        = "../../modules/service-account"
  account_id    = "sa-${local.prefix}-transform"
  display_name  = "Transform SA (Dataform)"
  project_id    = var.project_id
  roles = [
    "roles/bigquery.jobUser",
    "roles/bigquery.dataEditor"
  ]
  common_labels = local.common_labels
}

module "dataplex" {
  source       = "../../modules/dataplex"
  project_id   = var.project_id
  region       = var.region
  lake_id      = "ecommerce-lake"
  lake_display = "E-Commerce Analytics Lake"
  labels       = local.common_labels

  zones = {
    raw-zone = {
      type         = "RAW"
      display_name = "Raw Data Zone (Bronze)"
      assets = {
        gcs_raw = {
          type          = "STORAGE_BUCKET"
          resource_name = "//storage.googleapis.com/${module.raw_bucket.name}"
          display_name  = "Raw Data Bucket"
        }
        bq_bronze = {
          type          = "BIGQUERY_DATASET"
          resource_name = "projects/${var.project_id}/datasets/${module.bq_bronze.dataset_id}"
          display_name  = "Bronze Dataset"
        }
      }
    }
    curated-zone = {
      type         = "CURATED"
      display_name = "Curated Data Zone (Silver)"
      assets = {
        bq_silver = {
          type          = "BIGQUERY_DATASET"
          resource_name = "projects/${var.project_id}/datasets/${module.bq_silver.dataset_id}"
          display_name  = "Silver Dataset"
        }
      }
    }
    analytics-zone = {
      type         = "CURATED"
      display_name = "Analytics Data Zone (Gold)"
      assets = {
        bq_gold = {
          type          = "BIGQUERY_DATASET"
          resource_name = "projects/${var.project_id}/datasets/${module.bq_gold.dataset_id}"
          display_name  = "Gold Dataset"
        }
      }
    }
  }
}

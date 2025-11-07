variable "name"            { type = string }
variable "image"           { type = string }
variable "region"          { type = string }
variable "service_account" { type = string }
variable "vpc_connector"   { type = string, default = null }
variable "env_vars"        { type = map(string), default = {} }
variable "schedule"        { type = string, default = null }
variable "common_labels"   { type = map(string), default = {} }

resource "google_cloud_run_v2_job" "job" {
  name     = var.name
  location = var.region
  labels   = var.common_labels

  template {
    template {
      service_account = var.service_account
      containers {
        image = var.image
        dynamic "env" {
          for_each = var.env_vars
          content {
            name  = env.key
            value = env.value
          }
        }
      }
      dynamic "vpc_access" {
        for_each = var.vpc_connector == null ? [] : [var.vpc_connector]
        content {
          connector = var.vpc_connector
          egress    = "ALL_TRAFFIC"
        }
      }
    }
  }
}

# Optional scheduler
resource "google_cloud_scheduler_job" "schedule" {
  count       = var.schedule == null ? 0 : 1
  name        = "${var.name}-schedule"
  schedule    = var.schedule
  time_zone   = "UTC"
  http_target {
    http_method = "POST"
    uri         = "https://{region}-run.googleapis.com/apis/run.googleapis.com/v1/namespaces/${var.name}/jobs/${var.name}:run"
    oidc_token {
      service_account_email = var.service_account
    }
  }
}

output "job_name" { value = google_cloud_run_v2_job.job.name }

variable "name"            { type = string }
variable "project_id"      { type = string }
variable "region"          { type = string }
variable "network"         { type = string }
variable "subnetwork"      { type = string }
variable "env_size"        { type = string, default = "ENVIRONMENT_SIZE_SMALL" }
variable "service_account" { type = string }
variable "common_labels"   { type = map(string), default = {} }

resource "google_composer_environment" "env" {
  name   = var.name
  region = var.region

  config {
    environment_size = var.env_size
    node_config {
      network    = var.network
      subnetwork = var.subnetwork
    }
    workloads_config {
      scheduler { count = 1 }
      web_server { count = 1 }
      worker { count = 2 }
    }
    software_config {
      image_version = "composer-3-airflow-2.7.3-build.6"
      env_variables = { "GCP_PROJECT" = var.project_id }
    }
    software_config {
    }
  }
  labels = var.common_labels
}

output "composer_name" { value = google_composer_environment.env.name }

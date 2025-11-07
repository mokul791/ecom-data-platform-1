variable "dataset_id"     { type = string }
variable "location"       { type = string }
variable "description"    { type = string, default = "" }
variable "default_labels" { type = map(string), default = {} }

resource "google_bigquery_dataset" "this" {
  dataset_id  = var.dataset_id
  location    = var.location
  description = var.description
  labels      = var.default_labels
}

output "dataset_id" { value = google_bigquery_dataset.this.dataset_id }

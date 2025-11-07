variable "dataset_id"  { type = string }
variable "table_id"    { type = string }
variable "schema_json" { type = string }
variable "labels"      { type = map(string), default = {} }
variable "partition" {
  type = object({ type = string, field = string })
  default = null
}
variable "clustering" { type = list(string), default = [] }

resource "google_bigquery_table" "this" {
  dataset_id          = var.dataset_id
  table_id            = var.table_id
  deletion_protection = false
  labels              = var.labels
  schema              = var.schema_json

  dynamic "time_partitioning" {
    for_each = var.partition == null ? [] : [var.partition]
    content {
      type  = time_partitioning.value.type
      field = time_partitioning.value.field
    }
  }

  dynamic "clustering" {
    for_each = length(var.clustering) > 0 ? [1] : []
    content { fields = var.clustering }
  }
}

output "table_fqn" { value = "${google_bigquery_table.this.dataset_id}.${google_bigquery_table.this.table_id}" }

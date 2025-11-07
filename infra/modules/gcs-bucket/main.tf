variable "name" { type = string }
variable "location" { type = string }
variable "lifecycle_days_delete" { type = number, default = 0 }
variable "common_labels" { type = map(string), default = {} }

resource "google_storage_bucket" "this" {
  name                        = var.name
  location                    = var.location
  uniform_bucket_level_access = true
  force_destroy               = false
  labels                      = var.common_labels

  dynamic "lifecycle_rule" {
    for_each = var.lifecycle_days_delete > 0 ? [1] : []
    content {
      action { type = "Delete" }
      condition { age = var.lifecycle_days_delete }
    }
  }
}

output "name" { value = google_storage_bucket.this.name }

variable "project_id"   { type = string }
variable "account_id"   { type = string }
variable "display_name" { type = string }
variable "roles"        { type = list(string), default = [] }
variable "common_labels"{ type = map(string), default = {} }

resource "google_service_account" "sa" {
  project      = var.project_id
  account_id   = var.account_id
  display_name = var.display_name
}

resource "google_project_iam_member" "bindings" {
  for_each = toset(var.roles)
  project  = var.project_id
  role     = each.value
  member   = "serviceAccount:${google_service_account.sa.email}"
}

output "email" { value = google_service_account.sa.email }

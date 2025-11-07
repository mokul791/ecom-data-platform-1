variable "project_id"      { type = string }
variable "region"          { type = string }
variable "repo_name"       { type = string }
variable "bq_default_ds"   { type = string }
variable "service_account" { type = string }
variable "common_labels"   { type = map(string), default = {} }

# Placeholder: in real setup you'd create a Dataform repo via API; provider support varies.
# Keep as a stub output to integrate later.
output "repo_name" { value = var.repo_name }

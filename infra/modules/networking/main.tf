variable "project_id" { type = string }
variable "name"       { type = string }
variable "region"     { type = string }
variable "vpc_cidr"   { type = string }
variable "common_labels" { type = map(string) }

resource "google_compute_network" "vpc" {
  name                    = var.name
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  name          = "${var.name}-subnet"
  ip_cidr_range = var.vpc_cidr
  region        = var.region
  network       = google_compute_network.vpc.id
}

# Serverless VPC Access connector (for Cloud Run)
resource "google_vpc_access_connector" "connector" {
  name   = "${var.name}-svc-conn"
  region = var.region
  network = google_compute_network.vpc.name
  ip_cidr_range = "10.8.0.0/28"
}

output "network" { value = google_compute_network.vpc.name }
output "subnet"  { value = google_compute_subnetwork.subnet.name }
output "serverless_connector" { value = google_vpc_access_connector.connector.name }

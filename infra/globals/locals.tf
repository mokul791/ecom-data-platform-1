locals {
  common_labels = {
    env     = var.env
    owner   = "data-platform"
    managed = "terraform"
  }
  prefix = "${var.env}-${var.system_name}"
}

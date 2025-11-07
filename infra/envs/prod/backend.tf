terraform {
  backend "gcs" {
    bucket = "tfstate-root-yourorg"
    prefix = "state/ecom/prod"
  }
}

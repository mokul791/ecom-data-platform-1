terraform {
  backend "gcs" {
    bucket = "tfstate-root-yourorg"  # create once; adjust name
    prefix = "state/ecom/dev"
  }
}

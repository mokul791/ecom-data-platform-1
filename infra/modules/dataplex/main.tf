variable "project_id"   { type = string }
variable "region"       { type = string }
variable "lake_id"      { type = string }
variable "lake_display" { type = string }
variable "zones" {
  type = map(object({
    type         = string
    display_name = string
    assets       = map(object({
      type          = string
      resource_name = string
      display_name  = string
    }))
  }))
}
variable "labels" { type = map(string), default = {} }

resource "google_dataplex_lake" "lake" {
  project      = var.project_id
  location     = var.region
  name         = var.lake_id
  display_name = var.lake_display
  labels       = var.labels
}

resource "google_dataplex_zone" "zones" {
  for_each = var.zones
  lake         = google_dataplex_lake.lake.name
  name         = each.key
  location     = var.region
  display_name = each.value.display_name
  type         = each.value.type
  discovery_spec { enabled = True }
  resource_spec { location_type = "SINGLE_REGION" }
  labels = merge(var.labels, { zone = each.key })
}

locals {
  all_assets = merge([
    for z, zone in var.zones : {
      for a, asset in zone.assets :
      "${z}-${a}" => merge(asset, { zone = z })
    }
  ]...)
}

resource "google_dataplex_asset" "asset" {
  for_each = local.all_assets
  lake         = google_dataplex_lake.lake.name
  zone         = google_dataplex_zone.zones[each.value.zone].name
  name         = each.key
  location     = var.region
  display_name = each.value.display_name

  resource_spec {
    name = each.value.resource_name
    type = each.value.type
  }
  discovery_spec { enabled = true }
  labels = merge(var.labels, { zone = each.value.zone })
}

output "lake_name"   { value = google_dataplex_lake.lake.name }
output "zone_names"  { value = [for z in google_dataplex_zone.zones : z.name] }
output "asset_names" { value = [for a in google_dataplex_asset.asset : a.name] }

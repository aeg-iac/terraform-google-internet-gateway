
terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
}

resource "google_compute_router" "main" {
  project     = var.gcp_project
  region      = var.region
  name        = var.router_name
  network     = var.network_id
  description = "Managed by Terraform"
}

resource "google_compute_router_nat" "main" {
  name                                = var.router_name
  router                              = google_compute_router.main.name
  region                              = google_compute_router.main.region
  min_ports_per_vm                    = 512
  max_ports_per_vm                    = 32768
  nat_ip_allocate_option              = "MANUAL_ONLY"
  source_subnetwork_ip_ranges_to_nat  = "ALL_SUBNETWORKS_ALL_IP_RANGES"
  enable_endpoint_independent_mapping = false
  enable_dynamic_port_allocation      = true
  nat_ips                             = var.nat_ips

  log_config {
    enable = true
    filter = var.log_filter
  }
}


variable "gcp_project" {
  type = string
}

variable "region" {
  type        = string
  description = "GCP region. ex: asia-southeast1"
}

variable "router_name" {
  type    = string
  default = "Name of the router"
}

variable "network_id" {
  type = string
}

variable "log_filter" {
  type        = string
  description = "Filter for the log sink. ex: resource.type=\"gce_subnetwork\""
  default     = "ERRORS_ONLY"
}

variable "nat_ips" {
  type        = list(string)
  description = "IP list by google_compute_address.*.id"
}

# terraform-google-internet-gateway

A quick module support to create a NAT gateway in Google Cloud Platform.

## Resources

- `google_compute_router.router`
- `google_compute_router_nat.main`


## How to use

```tf
data "google_compute_network" "main" {
  name = "my_gcp_network"
}

# IP Address is control outside to avoid user destory global external IP address by mistake
resource "google_compute_address" "main" {
  project = var.gcp_project
  region  = var.region
  name    = var.ipaddress_name

  lifecycle {
    prevent_destroy = true
  }
}

module "vpc_gateway_asia_northeast1" {
  source = "git::https://github.com/aeg-iac/terraform-google-internet-gateway.git?ref=v1.0.0"

  gcp_project = "my_gcp_project_id"
  region      = "asia-northeast1"
  router_name = "my_gcp_router1"
  network_id = data.google_compute_network.main.id
  nat_ips = [google_compute_address.main.id]
}
```

---

## Change Log

### v1.0.0

* init
# terraform-google-internet-gateway

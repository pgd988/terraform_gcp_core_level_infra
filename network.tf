# Core VPC Network & Subnets

resource "google_compute_network" "core_vpc" {
  project                         = var.project_id
  name                            = var.network_name
  auto_create_subnetworks         = false
  delete_default_routes_on_create = false

  depends_on = [google_project_service.core_apis]

  lifecycle {
    prevent_destroy = true
  }
}

# Public Subnet
resource "google_compute_subnetwork" "public_subnet" {
  project                  = var.project_id
  name                     = "${var.network_name}-public-subnet"
  ip_cidr_range            = var.public_subnet_cidr
  region                   = var.region
  network                  = google_compute_network.core_vpc.id
  private_ip_google_access = false

  log_config {
    aggregation_interval = "INTERVAL_5_SEC"
    flow_sampling        = 0.5
    metadata             = "INCLUDE_ALL_METADATA"
  }

  lifecycle {
    prevent_destroy = true
  }
}

# Private Subnet with Private Google Access
resource "google_compute_subnetwork" "private_subnet" {
  project                  = var.project_id
  name                     = "${var.network_name}-private-subnet"
  ip_cidr_range            = var.private_subnet_cidr
  region                   = var.region
  network                  = google_compute_network.core_vpc.id
  private_ip_google_access = true

  log_config {
    aggregation_interval = "INTERVAL_5_SEC"
    flow_sampling        = 0.5
    metadata             = "INCLUDE_ALL_METADATA"
  }

  secondary_ip_range {
    range_name    = "pods-range"
    ip_cidr_range = "10.10.0.0/16"
  }

  secondary_ip_range {
    range_name    = "services-range"
    ip_cidr_range = "10.11.0.0/20"
  }

  lifecycle {
    prevent_destroy = true
  }
}

# Cloud Router for NAT Gateway
resource "google_compute_router" "nat_router" {
  project = var.project_id
  name    = "${var.network_name}-nat-router"
  region  = var.region
  network = google_compute_network.core_vpc.id

  lifecycle {
    prevent_destroy = true
  }
}

# Cloud NAT for outbound internet access from private subnets
resource "google_compute_router_nat" "nat_config" {
  project                            = var.project_id
  name                               = "${var.network_name}-nat"
  router                             = google_compute_router.nat_router.name
  region                             = var.region
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"

  subnetwork {
    name                    = google_compute_subnetwork.private_subnet.id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }

  log_config {
    enable = true
    filter = "ERRORS_ONLY"
  }

  lifecycle {
    prevent_destroy = true
  }
}

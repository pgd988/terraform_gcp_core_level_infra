# Core Firewall Rules

# Allow internal communication within VPC
resource "google_compute_firewall" "core_allow_internal" {
  project = var.project_id
  name    = "core-${var.network_name}-allow-internal"
  network = google_compute_network.core_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["0-65535"]
  }
  allow {
    protocol = "udp"
    ports    = ["0-65535"]
  }
  allow {
    protocol = "icmp"
  }

  source_ranges = [
    var.public_subnet_cidr,
    var.private_subnet_cidr
  ]

  lifecycle {
    prevent_destroy = true
  }
}

# Allow secure SSH via Google Identity-Aware Proxy (IAP)
resource "google_compute_firewall" "core_allow_iap_ssh" {
  project = var.project_id
  name    = "core-${var.network_name}-allow-iap-ssh"
  network = google_compute_network.core_vpc.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = ["35.235.240.0/20"]

  lifecycle {
    prevent_destroy = true
  }
}

# Allow ICMP (Ping)
resource "google_compute_firewall" "core_allow_icmp" {
  project = var.project_id
  name    = "core-${var.network_name}-allow-icmp"
  network = google_compute_network.core_vpc.name

  allow {
    protocol = "icmp"
  }

  source_ranges = ["0.0.0.0/0"]

  lifecycle {
    prevent_destroy = true
  }
}

# Allow GCP Load Balancer & Managed Health Check IP ranges
resource "google_compute_firewall" "core_allow_health_checks" {
  project = var.project_id
  name    = "core-${var.network_name}-allow-health-checks"
  network = google_compute_network.core_vpc.name

  allow {
    protocol = "tcp"
  }

  source_ranges = [
    "130.211.0.0/22",
    "35.191.0.0/16",
    "209.85.152.0/22",
    "209.85.204.0/22"
  ]

  target_tags = ["allow-health-check"]

  lifecycle {
    prevent_destroy = true
  }
}

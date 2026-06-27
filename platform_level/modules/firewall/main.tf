# DB Ingress firewall rule (allow internal network to talk to DB)
resource "google_compute_firewall" "platform_db_ingress" {
  name    = "platform-allow-db-ingress"
  network = var.network_name

  allow {
    protocol = "tcp"
    ports    = ["5432", "3306", "27017"] # Common DB ports
  }

  source_ranges = ["10.0.0.0/8"]
  target_tags   = ["db"]

  lifecycle {
    prevent_destroy = true
  }
}


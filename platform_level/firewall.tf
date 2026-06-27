# Platform Level Firewall Rules
# Enabled by default to secure shared platform components

module "firewall" {
  source = "./modules/firewall"

  network_name = local.vpc_name
}

module "gke" {
  source = "./modules/gke"

  project_id              = var.project_id
  region                  = var.region
  zone                    = var.zone
  cluster_name            = var.cluster_name
  network_name            = var.network_name
  subnet_name             = var.subnet_name
  vpc_cidr                = var.vpc_cidr
  pods_range              = var.pods_range
  services_range          = var.services_range
  node_count              = var.node_count
  node_machine_type       = var.node_machine_type
  node_service_account_id = var.node_service_account_id
}

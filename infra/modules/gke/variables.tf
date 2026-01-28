variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region for network resources"
  type        = string
}

variable "zone" {
  description = "GCP zone for the GKE cluster"
  type        = string
}

variable "cluster_name" {
  description = "GKE cluster name"
  type        = string
}

variable "network_name" {
  description = "VPC network name"
  type        = string
}

variable "subnet_name" {
  description = "Subnet name"
  type        = string
}

variable "vpc_cidr" {
  description = "Primary subnet CIDR"
  type        = string
}

variable "pods_range" {
  description = "Secondary CIDR range for pods"
  type        = string
}

variable "services_range" {
  description = "Secondary CIDR range for services"
  type        = string
}

variable "node_count" {
  description = "Number of nodes in the primary node pool"
  type        = number
}

variable "node_machine_type" {
  description = "Machine type for GKE nodes"
  type        = string
}

variable "node_service_account_id" {
  description = "Service account ID for GKE nodes"
  type        = string
}

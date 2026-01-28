variable "project_id" {
  description = "Cloud project/account ID"
  type        = string
}

variable "cloud" {
  description = "Target cloud provider"
  type        = string
  default     = "gcp"
  validation {
    condition     = contains(["gcp"], var.cloud)
    error_message = "Only 'gcp' is supported right now."
  }
}

variable "region" {
  description = "GCP region for network resources"
  type        = string
  default     = "europe-north1"
}

variable "zone" {
  description = "GCP zone for the GKE cluster"
  type        = string
  default     = "europe-north1-a"
}

variable "cluster_name" {
  description = "Kubernetes cluster name"
  type        = string
  default     = "gke-myforesttracker"
}

variable "network_name" {
  description = "VPC network name"
  type        = string
  default     = "k8s-vpc"
}

variable "subnet_name" {
  description = "Subnet name"
  type        = string
  default     = "k8s-subnet"
}

variable "vpc_cidr" {
  description = "Primary subnet CIDR"
  type        = string
  default     = "10.0.0.0/16"
}

variable "pods_range" {
  description = "Secondary CIDR range for pods"
  type        = string
  default     = "10.4.0.0/14"
}

variable "services_range" {
  description = "Secondary CIDR range for services"
  type        = string
  default     = "10.8.0.0/20"
}

variable "node_count" {
  description = "Number of nodes in the primary node pool"
  type        = number
  default     = 2
}

variable "node_machine_type" {
  description = "Machine type for Kubernetes nodes"
  type        = string
  default     = "e2-standard-2"
}

variable "node_service_account_id" {
  description = "Service account ID for GKE nodes"
  type        = string
  default     = "gke-nodes-sa"
}

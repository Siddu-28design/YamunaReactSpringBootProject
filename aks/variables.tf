variable "prefix" {
  description = "Prefix used for resource naming."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group."
  type        = string
}

variable "location" {
  description = "Azure region where resources will be deployed."
  type        = string
}

variable "node_count" {
  description = "Number of nodes in the default node pool."
  type        = number
}

variable "node_vm_size" {
  description = "VM size for AKS nodes."
  type        = string
}

variable "kubernetes_version" {
  description = "AKS Kubernetes version."
  type        = string
}

variable "tags" {
  description = "Map of tags for resources."
  type        = map(string)
  
}


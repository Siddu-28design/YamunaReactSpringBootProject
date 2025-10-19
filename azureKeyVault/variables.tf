variable "resource_group_name" {
  description = "Name of the resource group to create the Key Vault in"
  type        = string
}

variable "location" {
  description = "Azure region for the Key Vault"
  type        = string
  default     = "Central India"
}

variable "keyvault_name" {
  description = "Name of the Azure Key Vault"
  type        = string
}

variable "tenant_id" {
  description = "Azure Tenant ID for Key Vault access"
  type        = string
}

variable "sku_name" {
  description = "SKU for Key Vault"
  type        = string
  default     = "standard"
}

variable "soft_delete_enabled" {
  description = "Enable soft delete for Key Vault"
  type        = bool
  default     = true
}

variable "container_name" {
  description = "Container name"
  type        = string
}

variable "storage_account_name" {
  description = "storage account name"
  type        = string
}

variable "key" {
  description = "statefile name"
  type        = string
}




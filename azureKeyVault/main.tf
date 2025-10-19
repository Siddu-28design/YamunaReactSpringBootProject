terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.38.1"
    }
  }
  backend "azurerm" {
 
  }
}


provider "azurerm" {
  features {}
}


data "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
}

resource "azurerm_key_vault" "kv" {
  name                        = var.keyvault_name
  location                    = data.azurerm_resource_group.rg.location
  resource_group_name         = data.azurerm_resource_group.rg.name
  tenant_id                   = var.tenant_id
  sku_name                    = var.sku_name
  soft_delete_enabled         = var.soft_delete_enabled

  # Optional access policies example
  access_policy {
    tenant_id = var.tenant_id
    object_id = "5a6243f0-d76e-44bd-b444-46462d3ace1b" # replace with your object ID
    key_permissions = [
      "get",
      "list",
      "create",
      "delete"
    ]
    secret_permissions = [
      "get",
      "list",
      "set",
      "delete"
    ]
  }
}


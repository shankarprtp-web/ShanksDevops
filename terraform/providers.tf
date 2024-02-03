terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
  }
}

provider "azurerm" {
    features {}
    subscription_id = var.subscription-id
    client_id       = var.spn-client-id
    tenant_id       = var.spn-tenant-id
}
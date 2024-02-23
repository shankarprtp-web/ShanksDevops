terraform {
  required_providers {
    azapi = {
      source  = "azure/azapi"
      version = "~>1.5"
    }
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
  client_secret   = var.spn-client-secret
  tenant_id       = var.spn-tenant-id
  skip_provider_registration = true
}

# Run Azure CLI command to log in
resource "null_resource" "az_login" {
  provisioner "local-exec" {
    command = "az login --service-principal -u ${var.spn-client-id} -p ${var.spn-client-secret} --tenant ${var.spn-tenant-id} --subscription ${var.subscription-id}"
  }
}

# Run Azure CLI command to set the context to another subscription
resource "null_resource" "switch_subscription" {
  depends_on = [null_resource.az_login]

  provisioner "local-exec" {
    command = "az account set --subscription ${var.subscription-id}"
  }
}
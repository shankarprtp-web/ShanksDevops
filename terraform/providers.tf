provider "azurerm" {
    version = "= 3.85.0"
    features{}
    subscription_id = "d8efdfd9-3541-4c99-b27e-f29aa4d0af63"
    client_id     = var.spn-clientid
    client_secret = var.spn-client-secret
    tenant_id     = var.spn-tenant-id
}
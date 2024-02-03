terraform{
    backend "azurerm"{
        storage_account_name = "tfstatefilestoreageaue"
        container_name       =  "terraform-state"
        key                  =  "tf-azdo.tfstate"
    }
}
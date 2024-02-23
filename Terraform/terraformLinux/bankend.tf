terraform{
    backend "azurerm"{
        storage_account_name = "tfazdostorageacct"
        container_name       =  "terraform-state"
        key                  =  "tf-azdo.tfstate"
    }
}
resource "azurerm_resource_group" "test-tf-rg"{
    name     = "test-tf-rg"
    location = "Australia East"
}

resource "azurerm_resource_group" "test-tf2-rg"{
    name     = "test-tf2-rg"
    location = "Australia East"
}
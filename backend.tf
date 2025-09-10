terraform {
  backend "azurerm" {
    resource_group_name  = "rg-domus-tf"
    storage_account_name = "tfstatedomus06"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}

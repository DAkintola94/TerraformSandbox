terraform {

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.15.0"
    }
  }
}

#This section below creates whatever we write as input for resources

provider "azurerm" {
  features {}
}

resource "azurerm_storage_account" "my_storage_account"{
    name    = "oniakinterraformsandbox"
    resource_group_name = "Akintola-Terraform-Sandbox"
    location = "Sweden Central"

    account_tier = "Standard"
    account_replication_type = "LRS"
}

resource "azurerm_storage_container" "my_storage_container" {
    name = "tfstate-container"
    storage_account_id = azurerm_storage_account.my_storage_account.id #Reuse the value from the resource azurerm above
    container_access_type = "private"
}
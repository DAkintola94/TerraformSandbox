terraform {

    backend "azurerm" { #The azurerm backend tells Terraform
    # to store and retreive its state file (terraform.statefile) in an Azure Storage account instead of locally
    #This statement connects to existing storage account, or whatever else azurerm you have setup
      resource_group_name = "Akintola-Terraform-Sandbox"
      storage_account_name = "oniakintolaterraformsandbox"
      container_name = "tfstate-container"
      key = "sandbox_stage.terraform.tfstate"
      use_azuread_auth = true
    }

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.15.0"
    }
  }
}
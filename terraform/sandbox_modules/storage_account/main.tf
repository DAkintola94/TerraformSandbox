
#Terraform knows what requirements are missing 
#This because of the provider schema that comes from the AzureRM provider plugin.

#In other word, this must be exact of how the plugin documentation expect it! 
#Some things are optional, others are a must

#Meaning this is how the storage account is expected to be filled out with its variable
#We are using var.varibles so we can be very flexible
resource "azurerm_storage_account" "this"{
    name                        = var.storage_account_name
    resource_group_name         = var.resource_group_name
    location                    = var.location
    account_tier                = var.account_tier
    account_kind                = var.account_tier == "Premium" ? "FileStorage" : "StorageV2" #Conditional access, if account tier is premium, choose File, else, pick Storage 
    access_tier                 =  var.account_tier == "Premium" ? null : var.access_tier #Conditional expression. Use no access tier if account type is premium
    account_replication_type    = var.account_replication_type
    https_traffic_only_enabled = var.enable_https_traffic_only
    cross_tenant_replication_enabled = var.enable_cross_tenant_replication
    public_network_access = var.enable_public_network_access
}

resource "azurerm_storage_account_static_website" "this" {
  count = var.enable_static_website ? 1 : 0
  storage_account_id = azurerm_storage_account.this
  index_document = var.static_website_index_document
  error_404_document = var.static_website_error_404_document
}
resource "azurerm_resource_group" "this" {
    name = var.resource_group_name
    location = var.location
    tags = var.tags
}

module "storage_acc" {
    source = "../../sandbox_modules/storage_account"

    location = azurerm_resource_group.this.location #Gets the variable from the variable on top

    storage_account_name = var.single_storageaccount.storage_account_name
    account_replication_type = var.single_storageaccount.account_replication_type
    resource_group_name = var.single_storageaccount.resource_group_name #Mapping with this variable type

    account_tier =  var.account_tier
    enable_https_traffic_only = var.enable_https_traffic_only
    enable_cross_tenant_replication = var.enable_cross_tenant_replication
    enable_public_network_access = var.enable_public_network_access
    access_tier = var.access_tier
}
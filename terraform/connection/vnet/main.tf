
#Create a resource group
resource "azurem_resource_group" "this" {
    name    = var.resource_group_name
}
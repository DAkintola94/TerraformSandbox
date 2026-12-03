variable "subscription_id" {
    description = "Azure subscription ID"
    type        = string
}

variable "resource_group_name" {
    description = "Name of my resource group"
    type        = string
}

variable "vnet_name" {
  description = "Name of the current virtual network"
  type          = string
}

variable "vnet_address_space" {
    description = "Address space for the virtual network"
    type        = list(string)
}

variable "location" {
    description = "Azure region where the resources reside"
    type        = string
    default     = "Sweden Central"
}

variable "subnets" {
    description = "List of subnet objects containing subnet configuration"
    type = list(object({
        name            = string
        address_prefixes = list(string)
        delegation      = optional(object({
            name = null
        }))
    }))
}

variable "tags" {
    description = "A map of tags to assign to the resources"
    type        = map(string)
    default     = {}
}

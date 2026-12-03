#Remember, there is difference between variable and output

variable "resource_group_name" {
  description = "Name of the resource group where the Storage account will be created"
  type        = string
}

variable "location" {
  description = "Location or Region where the storage account will reside"
  type        = string
  default = "Sweden Central"
}

variable "storage_account_name" {
  description = "Storage account name"
  type        = string
}

variable "account_tier" {
  description = "Tier of the storage account"
  type        = string
  default     = "Standard"

  validation {
    condition     = contains(["Standard", "Premium"], var.account_tier)
    error_message = "Account tier must be either 'Standard' or 'Premium'. "
  }
}

variable "access_tier" {
  description = "Storage account access tier for BlobStorage, FileStorage, and StorageV2 accounts"
  type        = string
  default     = "Hot"

  validation {
    condition     = contains(["Hot", "Cool"], var.access_tier)
    error_message = "Access tier must be either 'Hot' or 'Cold'. "
  }

}

variable "account_replication_type" {
  description = "The Storage Account replication"
  type        = string
  default     = "LRS"

  validation {
    condition     = contains(["LRS", "ZRS"], var.account_replication_type)
    error_message = "Access tier must be either 'LRS' or 'ZRS'. "
  }
}

variable "enable_https_traffic_only" {
  description = "Boolean flag which forces HTTPS if enabled"
  type        = bool
  default     = true
}

variable "enable_cross_tenant_replication" {
  description = "Optional setting to enable cross tenant replication"
  type        = bool
  default     = false
}

variable "enable_public_network_access" {
  description = "Optional setting if public network access is enabled"
  type        = bool
  default     = true
}

variable "static_website_index_document" {
  description = "The index document for static website"
  type = string
  default = "404.html"
}

variable "enable_static_website" {
    description = "Enable static website hosting on the storage account"
    type = bool
    default = false 
}

variable "static_website_error_404_document" {
  description = "The 404 error document for static website"
  type        = string
  default     = "404.html"
}

variable "tags" {
  description = "Tags to apply to resources"
  type = map(string)
  default = {}
}

#variable "storageaccount_shared" {
    #type = list(object({ storage_account_name = string
    #resource_group_name = string
    #access_tier = optional(string, "Hot")
    #account_tier = optional(string, var.account_tier)
    #account_replication_type = optional(string, var.account_replication_type)
    #location = optional(string, var.location)
    #tags = optional(map(string))
    #public_network_access = optional(bool, true)
    #enable_static_website = optional(bool, true)
   # static_website_index_document = optional(string, "index.html")
  #  static_website_error_404_document = optional(string, "404.html")
 #   })) 
#}
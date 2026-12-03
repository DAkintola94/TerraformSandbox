output "storage_account_id" {
  description = "The ID of the Storage Account"
  value       = azurerm_storage_account.this.id
}

output "storage_account_name" {
    description = "The name of the Storage Account"
    value       = azurerm_storage_account.this.name
}
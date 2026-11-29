output "id" {
  description = "Resource ID of the Data Factory."
  value       = azurerm_data_factory.this.id
}

output "name" {
  description = "Name of the Data Factory."
  value       = azurerm_data_factory.this.name
}

output "credential_name" {
  description = "Name of the Data Factory credential."
  value       = azurerm_data_factory.this.name
}
output "integration_runtime_name" {
  description = "Name of the managed virtual network integration runtime."
  value       = azurerm_data_factory_integration_runtime_azure.managed.name
}

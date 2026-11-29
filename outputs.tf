output "resource_group_name" {
  description = "Name of the ADF platform resource group."
  value       = azurerm_resource_group.platform.name
}

output "resource_group_id" {
  description = "Resource ID of the ADF platform resource group."
  value       = azurerm_resource_group.platform.id
}

output "storage_account_name" {
  description = "Name of the ADLS Gen2 storage account."
  value       = module.storage.name
}

output "key_vault_name" {
  description = "Name of the Key Vault."
  value       = module.key_vault.name
}

output "data_factory_name" {
  description = "Name of the Azure Data Factory."
  value       = module.data_factory.name
}

output "data_factory_principal_id" {
  description = "Object ID of the Data Factory managed identity."
  value       = module.managed_identity.principal_id
}

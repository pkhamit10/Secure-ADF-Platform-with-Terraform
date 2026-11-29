resource "azurerm_data_factory" "this" {
  name                = var.name
  resource_group_name = var.resource_group_name
  location            = var.location

  managed_virtual_network_enabled = true
  public_network_enabled          = var.public_network_enabled

  identity {
    type         = "UserAssigned"
    identity_ids = [var.identity_id]
  }

  tags = var.tags
}

# Lets Data Factory use the user-assigned identity when it connects to data stores.
resource "azurerm_data_factory_credential_user_managed_identity" "this" {
  name            = var.identity_name
  data_factory_id = azurerm_data_factory.this.id
  identity_id     = var.identity_id
}

# The ADLS Gen2 azurerm resource only supports a system-assigned identity, so the generic linked service
# carries the user-assigned credential reference.
# resource "azurerm_data_factory_linked_custom_service" "adls" {
#   name            = "ls_adls_${var.storage_account_name}"
#   data_factory_id = azurerm_data_factory.this.id
#   type            = "AzureBlobFS"

#   type_properties_json = jsonencode({
#     url = var.storage_dfs_endpoint
#     credential = {
#       referenceName = azurerm_data_factory_credential_user_managed_identity.this.name
#       type          = "CredentialReference"
#     }
#   })

#   integration_runtime {
#     name = var.integration_runtime_name
#   }
# }

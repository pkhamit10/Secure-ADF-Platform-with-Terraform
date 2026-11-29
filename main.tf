resource "azurerm_resource_group" "platform" {
  name     = var.resource_group_name
  location = var.location
  tags     = var.tags
}

module "storage" {
  source = "./modules/storage"

  name                = var.storage_account_name
  resource_group_name = azurerm_resource_group.platform.name
  location            = azurerm_resource_group.platform.location
  tags                = var.tags
}

module "managed_identity" {
  source = "./modules/managed-identity"

  name                = "id-${var.data_factory_name}"
  resource_group_name = azurerm_resource_group.platform.name
  location            = azurerm_resource_group.platform.location
  tags                = var.tags
}

# The Data Factory identity reads and writes the lake without keys or secrets.
resource "azurerm_role_assignment" "adf_storage_blob_contributor" {
  scope                = module.storage.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = module.managed_identity.principal_id
}

module "key_vault" {
  source = "./modules/key-vault"

  name                = var.key_vault_name
  resource_group_name = azurerm_resource_group.platform.name
  location            = azurerm_resource_group.platform.location
  tags                = var.tags
}

# The Data Factory identity reads secrets from Key Vault; it cannot change them.
resource "azurerm_role_assignment" "adf_key_vault_secrets_user" {
  scope                = module.key_vault.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = module.managed_identity.principal_id
}

module "data_factory" {
  source = "./modules/data-factory"

  name                     = var.data_factory_name
  resource_group_name      = azurerm_resource_group.platform.name
  location                 = azurerm_resource_group.platform.location
  identity_id              = module.managed_identity.id
  identity_name            = module.managed_identity.name
  integration_runtime_name = module.managed_vnet.integration_runtime_name
  storage_account_name     = module.storage.name
  storage_dfs_endpoint     = module.storage.primary_dfs_endpoint
  tags                     = var.tags

  # Wait for the identity's storage role before Data Factory connects to the lake.
  depends_on = [azurerm_role_assignment.adf_storage_blob_contributor]
}

module "managed_vnet" {
  source = "./modules/managed-vnet"

  data_factory_id = module.data_factory.id
  location        = azurerm_resource_group.platform.location
}

# Private connection from the managed virtual network to ADLS Gen2.
# The connection stays "Pending" until it is approved on the storage account.
resource "azurerm_data_factory_managed_private_endpoint" "storage_dfs" {
  name               = "mpe-${module.storage.name}-dfs"
  data_factory_id    = module.data_factory.id
  target_resource_id = module.storage.id
  subresource_name   = "dfs"
}

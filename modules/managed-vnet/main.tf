# Compute that runs inside the Data Factory managed virtual network.
resource "azurerm_data_factory_integration_runtime_azure" "managed" {
  name                    = var.integration_runtime_name
  data_factory_id         = var.data_factory_id
  location                = var.location
  virtual_network_enabled = true
}

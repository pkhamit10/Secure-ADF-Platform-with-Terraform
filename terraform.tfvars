resource_group_name  = "rg-dataplatform-dev"
location             = "francecentral"
storage_account_name = "stadfplatformdev001"
data_factory_name    = "adf-dataplatform-dev-pk"
key_vault_name       = "kv-adfplatform-dev-pk"

tags = {
  project     = "secure-adf-platform"
  environment = "dev"
}

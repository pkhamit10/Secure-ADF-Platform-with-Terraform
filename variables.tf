variable "resource_group_name" {
  description = "Name of the resource group for the ADF platform."
  type        = string
}

variable "location" {
  description = "Azure region for the ADF platform resource group."
  type        = string
}

variable "tags" {
  description = "Tags applied to the ADF platform resources."
  type        = map(string)
  default     = {}
}

variable "storage_account_name" {
  description = "Globally unique name of the ADLS Gen2 storage account (3-24 lowercase letters and numbers)."
  type        = string
}

variable "data_factory_name" {
  description = "Globally unique name of the Azure Data Factory."
  type        = string
}

variable "key_vault_name" {
  description = "Globally unique name of the Key Vault (3-24 characters)."
  type        = string
}

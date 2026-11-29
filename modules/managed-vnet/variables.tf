variable "data_factory_id" {
  description = "Resource ID of the Data Factory that has a managed virtual network."
  type        = string
}

variable "location" {
  description = "Azure region for the integration runtime."
  type        = string
}

variable "integration_runtime_name" {
  description = "Name of the integration runtime that runs in the managed virtual network."
  type        = string
  default     = "ir-managed-vnet"
}

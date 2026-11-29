variable "name" {
  description = "Globally unique Data Factory name (3-63 letters, numbers, and hyphens; starts and ends with a letter or number)."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9]([A-Za-z0-9-]{1,61}[A-Za-z0-9])$", var.name)) && !strcontains(var.name, "--")
    error_message = "The Data Factory name must be 3-63 letters, numbers, or non-consecutive hyphens, and start and end with a letter or number."
  }
}

variable "resource_group_name" {
  description = "Resource group in which the Data Factory is created."
  type        = string
}

variable "location" {
  description = "Azure region for the Data Factory."
  type        = string
}

variable "identity_id" {
  description = "Resource ID of the user-assigned managed identity that Data Factory uses."
  type        = string
}

variable "identity_name" {
  description = "Name of the user-assigned managed identity, used to name the Data Factory credential."
  type        = string
}

variable "storage_account_name" {
  description = "Name of the ADLS Gen2 storage account, used to name the linked service."
  type        = string
}

variable "storage_dfs_endpoint" {
  description = "Primary DFS endpoint of the ADLS Gen2 storage account."
  type        = string
}

variable "integration_runtime_name" {
  description = "Name of the managed virtual network integration runtime that the linked service connects through."
  type        = string
}

variable "public_network_enabled" {
  description = "Whether the Data Factory is reachable from public networks."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to the Data Factory."
  type        = map(string)
  default     = {}
}

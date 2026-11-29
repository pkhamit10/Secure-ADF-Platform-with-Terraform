variable "name" {
  description = "Globally unique storage account name (3-24 lowercase letters and numbers)."
  type        = string

  validation {
    condition     = can(regex("^[a-z0-9]{3,24}$", var.name))
    error_message = "The storage account name must be 3-24 lowercase letters or numbers."
  }
}

variable "resource_group_name" {
  description = "Resource group in which the storage account is created."
  type        = string
}

variable "location" {
  description = "Azure region for the storage account."
  type        = string
}

variable "account_replication_type" {
  description = "Replication type for the data lake (for example LRS, ZRS, GRS)."
  type        = string
  default     = "LRS"
}

variable "container_names" {
  description = "Names of the private ADLS Gen2 containers (file systems) to create."
  type        = list(string)
  default     = ["raw", "curated"]

  validation {
    condition     = alltrue([for c in var.container_names : can(regex("^[a-z0-9]([a-z0-9-]{1,61}[a-z0-9])$", c)) && !strcontains(c, "--")])
    error_message = "Container names must be 3-63 lowercase letters, numbers, or non-consecutive hyphens, and start and end with a letter or number."
  }
}

variable "soft_delete_retention_days" {
  description = "Days to retain soft-deleted blobs and containers."
  type        = number
  default     = 7

  validation {
    condition     = var.soft_delete_retention_days >= 1 && var.soft_delete_retention_days <= 365
    error_message = "Soft delete retention must be between 1 and 365 days."
  }
}

variable "public_network_access_enabled" {
  description = "Whether the storage endpoints are reachable from public networks. Terraform needs data-plane access to create containers."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to the storage account."
  type        = map(string)
  default     = {}
}

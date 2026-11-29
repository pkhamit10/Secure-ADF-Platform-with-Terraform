variable "name" {
  description = "Globally unique Key Vault name (3-24 letters, numbers, and hyphens; starts with a letter and ends with a letter or number)."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z]([A-Za-z0-9-]{1,22}[A-Za-z0-9])$", var.name)) && !strcontains(var.name, "--")
    error_message = "The Key Vault name must be 3-24 characters, start with a letter, end with a letter or number, and use only letters, numbers, and non-consecutive hyphens."
  }
}

variable "resource_group_name" {
  description = "Resource group in which the Key Vault is created."
  type        = string
}

variable "location" {
  description = "Azure region for the Key Vault."
  type        = string
}

variable "purge_protection_enabled" {
  description = "Whether deleted vaults and secrets are protected from purging until the retention period ends."
  type        = bool
  default     = true
}

variable "soft_delete_retention_days" {
  description = "Days to retain soft-deleted vaults and secrets."
  type        = number
  default     = 7

  validation {
    condition     = var.soft_delete_retention_days >= 7 && var.soft_delete_retention_days <= 90
    error_message = "Soft delete retention must be between 7 and 90 days."
  }
}

variable "public_network_access_enabled" {
  description = "Whether the Key Vault is reachable from public networks."
  type        = bool
  default     = true
}

variable "tags" {
  description = "Tags applied to the Key Vault."
  type        = map(string)
  default     = {}
}

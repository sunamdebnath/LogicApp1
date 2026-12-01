variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
  default     = "rg-workflow2-rg1"
}

variable "location" {
  description = "Azure region for the resources"
  type        = string
  default     = "Central India"
}

variable "storage_account_name" {
  description = "Name of the Azure Storage account"
  type        = string
  default     = "saworkflow2sa12345"
}

variable "storage_account_tier" {
  description = "Storage account tier"
  type        = string
  default     = "Standard"
}

variable "storage_account_replication_type" {
  description = "Storage account replication type"
  type        = string
  default     = "LRS"
}

variable "service_plan_name" {
  description = "Name of the App Service plan"
  type        = string
  default     = "sp-workflow2-sp1"
}

variable "service_plan_os_type" {
  description = "Operating system for the App Service plan"
  type        = string
  default     = "Windows"
}

variable "service_plan_sku_name" {
  description = "SKU for the App Service plan"
  type        = string
  default     = "WS1"
}

variable "logic_app_name" {
  description = "Name of the Logic App Standard instance"
  type        = string
  default     = "lapp-workflow2-app1"
}

variable "key_vault_name" {
  description = "Name of the Azure Key Vault"
  type        = string
  default     = "kv-workflow2-vault1"
}

variable "key_vault_sku_name" {
  description = "SKU for the Azure Key Vault"
  type        = string
  default     = "standard"
}

variable "key_vault_soft_delete_retention_days" {
  description = "Soft-delete retention period in days"
  type        = number
  default     = 7
}

variable "key_vault_secret_permissions" {
  description = "Secret permissions granted to the Logic App managed identity"
  type        = list(string)
  default     = ["Get", "List"]
}

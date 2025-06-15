# variables.tf
variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "AFDResourceGroup"
}

variable "location" {
  description = "Azure region for resources"
  type        = string
  default     = "East US"
}

variable "environment" {
  description = "Environment tag"
  type        = string
  default     = "Demo"
}

variable "storage_account_tier" {
  description = "Storage account tier"
  type        = string
  default     = "Standard"
}

variable "storage_replication_type" {
  description = "Storage account replication type"
  type        = string
  default     = "LRS"
}

variable "container_name" {
  description = "Name of the storage container"
  type        = string
  default     = "democontent"
}

variable "frontdoor_sku" {
  description = "Front Door SKU"
  type        = string
  default     = "Standard_AzureFrontDoor"
}
variable "frontdoor_name" {
  description = "Name of the Front Door"
  type        = string
  default     = "demo-afd-lab08"
}
variable "frontdoor_endpoint_name" {
  description = "Name of the Front Door endpoint"
  type        = string
  default     = "demo-afd-endpoint-lab08"
}

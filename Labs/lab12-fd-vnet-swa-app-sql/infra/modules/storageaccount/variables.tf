variable "app" {
  description = "Short name of the application. Used for resource naming and tagging."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group for the Storage Account."
  type        = string
}

variable "location" {
  description = "Azure region for the Storage Account."
  type        = string
}

variable "env" {
  description = "Environment tag for resources (e.g., dev, test, prod)."
  type        = string
}

variable "storageaccount_subnet_id" {
  description = "ID of the subnet for the Storage Account private endpoint."
  type        = string
}

variable "vnet_id" {
  description = "ID of the Virtual Network for private DNS zone linking."
  type        = string
}

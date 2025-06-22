variable "app" {
  description = "Short name of the application. Used for resource naming and tagging."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group where the virtual network will be created."
  type        = string
}

variable "location" {
  description = "Azure region for the virtual network."
  type        = string
}

variable "env" {
  description = "Environment tag for resources (e.g., dev, test, prod)."
  type        = string
}

variable "address_space" {
  description = "Address space (CIDR blocks) for the virtual network."
  type        = list(string)
}

variable "webapp_subnet" {
  description = "Address prefixes (CIDR blocks) for the Web App subnet."
  type        = list(string)
}

variable "storageaccount_subnet" {
  description = "Address prefixes (CIDR blocks) for the Storage Account subnet."
  type        = list(string)
}

variable "webapp_subnet_integration" {
  description = "Address prefixes (CIDR blocks) for the Web App VNet integration subnet."
  type        = list(string)
}

variable "sql_subnet" {
  description = "Address prefixes (CIDR blocks) for the Azure SQL subnet."
  type        = list(string)
}

variable "p2s_vpn_gateway_subnet" {
  description = "Address prefixes (CIDR blocks) for the Point-to-Site VPN Gateway subnet."
  type        = list(string)
}

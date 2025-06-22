variable "app" {
  description = "Short name of the application. Used for resource naming and tagging."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group where all resources will be deployed."
  type        = string
}

variable "location" {
  description = "Azure region where resources will be deployed (e.g., westeurope)."
  type        = string
}

variable "env" {
  description = "Environment tag for resources (e.g., dev, test, prod)."
  type        = string
}

variable "address_space" {
  description = "The address space (CIDR blocks) used for the virtual network."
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

variable "app_service_tier" {
  description = "SKU (pricing tier) for the App Service Plan (e.g., B1, S1, P1v2)."
  type        = string
}

variable "dotnet_version" {
  description = "The .NET runtime version for the App Service (e.g., v6.0)."
  type        = string
}

variable "static_webapp_sku_tier" {
  description = "SKU (pricing tier) for the Azure Static Web App (e.g., Free, Standard)."
  type        = string
}

variable "front_door_sku_name" {
  description = "SKU (pricing tier) for Azure Front Door (e.g., Standard_AzureFrontDoor)."
  type        = string
}

# variable "front_door_custom_domain" {
#   description = "Custom domain name to associate with Azure Front Door (optional)."
#   type        = string
# }

variable "max_size_gb" {
  description = "Maximum size (in GB) for the Azure SQL Elastic Pool."
  type        = string
}

variable "sql_db_sku_tier" {
  description = "SKU tier for the Azure SQL Elastic Pool (e.g., Basic, Standard)."
  type        = string
}

variable "sql_db_sku_capacity" {
  description = "Capacity for the Azure SQL Elastic Pool (DTUs or vCores, depending on tier)."
  type        = string
}

variable "sql_db_min_capacity" {
  description = "Minimum capacity for each database in the Elastic Pool."
  type        = string
}

variable "sql_db_max_capacity" {
  description = "Maximum capacity for each database in the Elastic Pool."
  type        = string
}

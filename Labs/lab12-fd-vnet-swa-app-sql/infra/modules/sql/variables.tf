variable "app" {
  description = "Short name of the application. Used for resource naming and tagging."
  type        = string
}

variable "resource_group_name" {
  description = "Name of the Azure Resource Group for the SQL Server and related resources."
  type        = string
}

variable "location" {
  description = "Azure region for the SQL Server."
  type        = string
}

variable "env" {
  description = "Environment tag for resources (e.g., dev, test, prod)."
  type        = string
}

variable "vnet_id" {
  description = "ID of the Virtual Network for private endpoint and DNS zone linking."
  type        = string
}

variable "sql_subnet_id" {
  description = "ID of the subnet for the SQL Server private endpoint."
  type        = string
}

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
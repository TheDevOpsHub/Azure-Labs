variable "base_name" {
  description = "The base name for resources (6-12 chars)"
  type        = string
}

variable "rg_name" {
  description = "The base name for resource group"
  type        = string
}
variable "location" {
  description = "Azure region"
  type        = string
  default     = "East US"
}

variable "sql_admin_login" {
  description = "SQL administrator login"
  type        = string
}

variable "sql_admin_password" {
  description = "SQL administrator password"
  type        = string
  sensitive   = true
}

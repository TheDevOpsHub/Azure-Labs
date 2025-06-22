variable "base_name" {
  type = string
}

variable "location" {
  type = string
}

variable "sql_admin_login" {
  type = string
}

variable "sql_admin_password" {
  type      = string
  sensitive = true
}

variable "resource_group_name" {
  type = string
}

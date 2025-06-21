variable "base_name" {
  type = string
}

variable "location" {
  type = string
}

variable "sql_connection_str" {
  type      = string
  sensitive = true
}

variable "log_workspace_id" {
  type = string
}

variable "resource_group_name" {
  type = string
}

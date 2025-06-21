terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0.0"
    }
  }
  required_version = ">= 0.14.9"
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "main" {
  name     = "rg-${var.base_name}"
  location = var.location
}

resource "azurerm_log_analytics_workspace" "log" {
  name                = "log-${var.base_name}"
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  sku                 = "PerGB2018"
  retention_in_days   = 30
}

module "sql" {
  source              = "../../modules/sql"
  base_name           = var.base_name
  location            = var.location
  sql_admin_login     = var.sql_admin_login
  sql_admin_password  = var.sql_admin_password
  resource_group_name = azurerm_resource_group.main.name
}

module "webapp" {
  source              = "../../modules/webapp"
  base_name           = var.base_name
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
  sql_connection_str  = module.sql.sql_connection_string
  log_workspace_id    = azurerm_log_analytics_workspace.log.id
}

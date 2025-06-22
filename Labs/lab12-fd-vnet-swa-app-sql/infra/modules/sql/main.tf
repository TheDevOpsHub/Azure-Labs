# --------------------------------------------------------------------------------------
# Module: sql
# Purpose: Deploys Azure SQL Server, Elastic Pool, Database, and configures Private Endpoint.
# Security: Public network access disabled, private DNS and endpoint configured.
# --------------------------------------------------------------------------------------

# Create the SQL Pool Server
resource "azurerm_mssql_server" "sqlserver" {
  name                          = "sql-${var.app}-${var.env}"
  resource_group_name           = var.resource_group_name
  location                      = var.location
  version                       = "12.0"
  administrator_login           = "sqladmin"
  administrator_login_password  = random_password.password.result
  public_network_access_enabled = false
  lifecycle {
    # prevent the possibility of accidental data loss
    prevent_destroy = true
  }
  tags = {
    env = var.env
    app = var.app
  }
}

resource "azurerm_mssql_elasticpool" "sql-db-pool" {
  name                = "${var.app}-sqlpool-${var.env}" # NOTE: This is globally unique
  resource_group_name = var.resource_group_name
  location            = var.location
  server_name         = azurerm_mssql_server.sqlserver.name
  max_size_gb         = var.max_size_gb

  sku {
    name     = "BasicPool"
    tier     = var.sql_db_sku_tier
    capacity = var.sql_db_sku_capacity
  }

  per_database_settings {
    min_capacity = var.sql_db_min_capacity
    max_capacity = var.sql_db_max_capacity
  }
  tags = {
    env = var.env
    app = var.app
  }
}

resource "azurerm_mssql_database" "demoappdb" {
  name                 = "DemoAppDB"
  server_id            = azurerm_mssql_server.sqlserver.id
  collation            = "SQL_Latin1_General_CP1_CI_AS"
  max_size_gb          = 2
  sku_name             = "ElasticPool"
  elastic_pool_id      = azurerm_mssql_elasticpool.sql-db-pool.id
  storage_account_type = "Local"
  # geo_backup_enabled                = false

  short_term_retention_policy {
    retention_days           = 7
    backup_interval_in_hours = 24
  }

  lifecycle {
    ignore_changes = [
      tags,
    ]
    prevent_destroy = true
  }

  tags = {
    env = var.env
    app = var.app
  }

}


# Create private DNS zone
resource "azurerm_private_dns_zone" "azure_private_dns_zone" {
  name                = "privatelink.database.windows.net"
  resource_group_name = var.resource_group_name

  tags = {
    env = var.env
    app = var.app
  }
}

# Create private endpoint for SQL server
resource "azurerm_private_endpoint" "azure_sqlserver_endpoint" {
  name                = format("pep-%s", azurerm_mssql_server.sqlserver.name)
  resource_group_name = var.resource_group_name
  location            = var.location
  subnet_id           = var.sql_subnet_id

  private_service_connection {
    name                           = format("pse-%s", azurerm_mssql_server.sqlserver.name)
    private_connection_resource_id = azurerm_mssql_server.sqlserver.id
    subresource_names              = ["sqlServer"]
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = "dns-zone-group"
    private_dns_zone_ids = [azurerm_private_dns_zone.azure_private_dns_zone.id]
  }

  tags = {
    env = var.env
    app = var.app
  }
}

# Create virtual network link
resource "azurerm_private_dns_zone_virtual_network_link" "azure_private_vnet_link" {
  name                  = "pl-${var.app}-${var.env}"
  resource_group_name   = var.resource_group_name
  private_dns_zone_name = azurerm_private_dns_zone.azure_private_dns_zone.name
  virtual_network_id    = var.vnet_id
  tags = {
    env = var.env
    app = var.app
  }
}

resource "random_password" "password" {
  length      = 20
  min_lower   = 1
  min_upper   = 1
  min_numeric = 1
  min_special = 1
  special     = true
}

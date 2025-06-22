output "sqlserver_admin_password" {
  description = "The administrator password for the Azure SQL Server (sensitive)."
  sensitive   = true
  value       = azurerm_mssql_server.sqlserver.administrator_login_password
}

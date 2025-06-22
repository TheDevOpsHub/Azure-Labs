output "sqlserver_admin_password" {
  description = "The administrator password for the Azure SQL Server (sensitive)."
  sensitive   = true
  value       = module.sqlserver.sqlserver_admin_password
}

output "frontdoor_endpoint_hostname" {
  description = "The hostname of the Azure Front Door endpoint."
  value       = module.frontdoor.frontdoor_endpoint_hostname
}
output "app_service_default_hostname" {
  description = "The default hostname of the deployed Azure App Service (backend API)."
  value       = module.appservice.app_service_default_hostname
}

output "static_webapp_default_hostname" {
  description = "The default hostname of the deployed Azure Static Web App (frontend)."
  value       = module.staticwebapp.static_webapp_default_hostname
}

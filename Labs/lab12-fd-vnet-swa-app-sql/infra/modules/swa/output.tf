output "static_webapp_default_hostname" {
  description = "The default hostname of the deployed Azure Static Web App (frontend)."
  value       = azurerm_static_web_app.static-web-app.default_host_name
}

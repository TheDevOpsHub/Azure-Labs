output "app_service_default_hostname" {
  description = "The default hostname of the deployed Azure App Service (backend API)."
  value       = azurerm_windows_web_app.web-app.default_hostname
}

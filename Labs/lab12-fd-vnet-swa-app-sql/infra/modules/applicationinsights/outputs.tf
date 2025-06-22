output "app_insights_connection_string" {
  description = "The connection string for the deployed Application Insights instance."
  sensitive   = true
  value       = azurerm_application_insights.app-insights.connection_string
}

output "app_insights_instrumentation_key" {
  description = "The instrumentation key for the deployed Application Insights instance."
  value       = azurerm_application_insights.app-insights.instrumentation_key
}

output "app_insights_app_id" {
  description = "The Application Insights App ID."
  value       = azurerm_application_insights.app-insights.app_id
}

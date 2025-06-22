// --------------------------------------------------------------------------------------
// Module: applicationinsights
// Purpose: Deploys Log Analytics Workspace and Application Insights for monitoring.
// --------------------------------------------------------------------------------------

resource "azurerm_log_analytics_workspace" "log-analytics-workspace" {
  // Centralized logging workspace for diagnostics and monitoring
  name                = "log-${var.app}-${var.env}"
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = 90
  tags = {
    env               = var.env
    app               = var.app
  }
}

resource "azurerm_application_insights" "app-insights" {
  // Application Insights instance for app telemetry
  name                = "appi-${var.app}-${var.env}"
  location            = var.location
  resource_group_name = var.resource_group_name
  workspace_id        = azurerm_log_analytics_workspace.log-analytics-workspace.id
  application_type    = "web"
  tags = {
    env               = var.env
    app               = var.app
  }
}

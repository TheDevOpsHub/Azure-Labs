resource "azurerm_user_assigned_identity" "webapp_identity" {
  name                = "id-app-${var.base_name}"
  resource_group_name = var.resource_group_name
  location            = var.location
}

resource "azurerm_service_plan" "appserviceplan" {
  name                = "webapp-asp-${var.base_name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  os_type             = "Linux"
  sku_name            = "B1"
}

resource "azurerm_linux_web_app" "webapp" {
  name                = "app-${var.base_name}"
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id     = azurerm_service_plan.appserviceplan.id

  identity {
    type         = "UserAssigned"
    identity_ids = [azurerm_user_assigned_identity.webapp_identity.id]
  }

  site_config {
    always_on      = true
    http2_enabled  = true
  }

  app_settings = {
    "AZURE_SQL_CONNECTIONSTRING" = var.sql_connection_str
  }
}

# resource "azurerm_monitor_diagnostic_setting" "webapp_diag" {
#   name                       = "webapp-diagnostic"
#   target_resource_id         = azurerm_linux_web_app.webapp.id
#   log_analytics_workspace_id = var.log_workspace_id

#   logs {
#     category = "AppServiceHTTPLogs"
#     enabled  = true
#     retention_policy {
#       enabled = true
#       days    = 7
#     }
#   }

#   logs {
#     category = "AppServiceConsoleLogs"
#     enabled  = true
#     retention_policy {
#       enabled = true
#       days    = 7
#     }
#   }

#   logs {
#     category = "AppServiceAppLogs"
#     enabled  = true
#     retention_policy {
#       enabled = true
#       days    = 7
#     }
#   }

#   metrics {
#     category = "AllMetrics"
#     enabled  = true
#     retention_policy {
#       enabled = true
#       days    = 7
#     }
#   }
# }

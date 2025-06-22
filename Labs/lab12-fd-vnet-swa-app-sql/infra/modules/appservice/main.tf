// --------------------------------------------------------------------------------------
// Module: appservice
// Purpose: Deploys App Service Plan and Windows Web App with VNet integration.
// Notes: Restricts access to Front Door only, blocks all other traffic.
// --------------------------------------------------------------------------------------

resource "azurerm_service_plan" "app-service-plan" {
  // App Service Plan for hosting the web app
  name                = "asp-${var.app}-${var.env}"
  resource_group_name = var.resource_group_name
  location            = var.location
  os_type             = "Windows"
  sku_name            = var.app_service_tier
  tags = {
    env = var.env
    app = var.app
  }
}

resource "azurerm_windows_web_app" "web-app" {
  // Main Web App, integrated with VNet and Application Insights
  // IP restrictions: Only AzureFrontDoor.Backend allowed, all else denied
  name                = "app-${var.app}-${var.env}"
  resource_group_name = var.resource_group_name
  location            = var.location
  service_plan_id     = azurerm_service_plan.app-service-plan.id
  virtual_network_subnet_id = var.webapp_subnet_id

  site_config {
    application_stack {
      dotnet_version = var.dotnet_version
    }
    ip_restriction {
      action      = "Allow"
      service_tag = "AzureFrontDoor.Backend"
      name        = "AllowFrontDoor"
      priority    = 100
    }
    ip_restriction {
      action     = "Deny"
      ip_address = "0.0.0.0/0"
      name       = "Deny_AllTraffic"
      priority   = 200
    }
  }
  logs {}
  app_settings = {
    "APPINSIGHTS_INSTRUMENTATIONKEY"        = var.app_insight_instrumentation
    "APPLICATIONINSIGHTS_CONNECTION_STRING" = var.app_insights_connection_string
    "WEBSITE_ENABLE_SYNC_UPDATE_SITE"       = "true"
    "WEBSITE_RUN_FROM_PACKAGE"              = 1
  }
  tags = {
    env = var.env
    app = var.app
  }
}

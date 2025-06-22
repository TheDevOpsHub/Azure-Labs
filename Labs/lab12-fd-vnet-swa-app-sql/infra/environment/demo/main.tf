// --------------------------------------------------------------------------------------
// Environment: demo
// Purpose: Composes all modules to deploy the full solution stack for the demo environment.
// Modules: vnet, appinsights, appservice, staticwebapp, frontdoor, sqlserver, storageaccount
// --------------------------------------------------------------------------------------

// Retrieves current Azure client config for use in modules
data "azurerm_client_config" "current" {}

module "resourcegroup" {
  source   = "../../modules/resourcegroup"
  name     = var.resource_group_name
  location = var.location
  tags = {
    env = var.env
    app = var.app
  }
}

module "vnet" {
  source                    = "../../modules/vnet"
  resource_group_name       = module.resourcegroup.name
  app                       = var.app
  env                       = var.env
  location                  = var.location
  address_space             = var.address_space
  webapp_subnet             = var.webapp_subnet
  webapp_subnet_integration = var.webapp_subnet_integration
  sql_subnet                = var.sql_subnet
  p2s_vpn_gateway_subnet    = var.p2s_vpn_gateway_subnet
  storageaccount_subnet     = var.storageaccount_subnet
}

module "appinsights" {
  source              = "../../modules/applicationinsights"
  resource_group_name = module.resourcegroup.name
  app                 = var.app
  env                 = var.env
  location            = var.location
}

module "appservice" {
  source                         = "../../modules/appservice"
  resource_group_name            = module.resourcegroup.name
  app                            = var.app
  env                            = var.env
  location                       = var.location
  app_service_tier               = var.app_service_tier
  dotnet_version                 = var.dotnet_version
  vnet_id                        = module.vnet.vnet_id
  webapp_subnet_id               = module.vnet.webapp_subnet_id
  app_insight_instrumentation    = module.appinsights.app_insights_instrumentation_key
  app_insights_connection_string = module.appinsights.app_insights_connection_string
}

module "staticwebapp" {
  source                 = "../../modules/swa"
  resource_group_name    = module.resourcegroup.name
  app                    = var.app
  env                    = var.env
  location               = var.location
  static_webapp_sku_tier = var.static_webapp_sku_tier
}

module "frontdoor" {
  source              = "../../modules/frontdoor"
  resource_group_name = module.resourcegroup.name
  app                 = var.app
  env                 = var.env
  front_door_sku_name = var.front_door_sku_name
  # front_door_custom_domain       = var.front_door_custom_domain
  app_service_default_hostname   = module.appservice.app_service_default_hostname
  static_webapp_default_hostname = module.staticwebapp.static_webapp_default_hostname
}

module "sqlserver" {
  source              = "../../modules/sql"
  resource_group_name = module.resourcegroup.name
  app                 = var.app
  env                 = var.env
  location            = var.location
  vnet_id             = module.vnet.vnet_id
  sql_subnet_id       = module.vnet.sql_subnet_id
  max_size_gb         = var.max_size_gb
  sql_db_sku_tier     = var.sql_db_sku_tier
  sql_db_sku_capacity = var.sql_db_sku_capacity
  sql_db_min_capacity = var.sql_db_min_capacity
  sql_db_max_capacity = var.sql_db_max_capacity
}

module "storageaccount" {
  source                   = "../../modules/storageaccount"
  resource_group_name      = module.resourcegroup.name
  app                      = var.app
  env                      = var.env
  location                 = var.location
  vnet_id                  = module.vnet.vnet_id
  storageaccount_subnet_id = module.vnet.storageaccount_subnet_id
}

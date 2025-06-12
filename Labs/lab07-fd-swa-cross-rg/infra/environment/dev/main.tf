data "azurerm_client_config" "current" {}

module "resource_group_fd" {
  source   = "../../modules/resourcegroup"
  name     = var.resource_group_name_fd
  biz      = var.biz
  domain   = var.domain
  app      = var.app
  env      = var.env
  location = var.location
}

module "resource_group_app1" {
  source   = "../../modules/resourcegroup"
  name     = var.resource_group_name_app1
  biz      = var.biz
  domain   = var.domain
  app      = var.app
  env      = var.env
  location = var.location
}

module "resource_group_app2" {
  source   = "../../modules/resourcegroup"
  name     = var.resource_group_name_app2
  biz      = var.biz
  domain   = var.domain
  app      = var.app
  env      = var.env
  location = var.location
}

# App-01
module "staticwebapp01" {
  source                            = "../../modules/staticwebapp"
  resource_group_name               = module.resource_group_app1.rg_name
  biz                               = var.biz
  domain                            = var.domain
  app                               = var.static_webapp01
  env                               = var.env
  location                          = var.location
  static_webapp_sku_tier            = var.static_webapp_sku_tier
}

# App-02
module "staticwebapp02" {
  source                            = "../../modules/staticwebapp"
  resource_group_name               = module.resource_group_app2.rg_name
  biz                               = var.biz
  domain                            = var.domain
  app                               = var.static_webapp02
  env                               = var.env
  location                          = var.location
  static_webapp_sku_tier            = var.static_webapp_sku_tier
}

module "frontdoor" {
  source                            = "../../modules/frontdoor"
  resource_group_name               = module.resource_group_fd.rg_name
  org                               = var.org
  biz                               = var.biz
  domain                            = var.domain
  app                               = var.app
  env                               = var.env
  front_door_sku_name               = var.front_door_sku_name
  front_door_custom_domain          = var.front_door_custom_domain
  static_webapp01_default_hostname    = module.staticwebapp01.static_webapp_default_hostname
  static_webapp02_default_hostname    = module.staticwebapp02.static_webapp_default_hostname
}

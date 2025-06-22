resource_group_name = "rg-demowebapp-demo"
location            = "westeurope"
env                 = "dev"
app                 = "demowebapp"

# VNET
address_space             = ["10.0.0.0/16"]
webapp_subnet             = ["10.0.1.0/24"]
webapp_subnet_integration = ["10.0.2.0/24"]
sql_subnet                = ["10.0.3.0/24"]
p2s_vpn_gateway_subnet    = ["10.0.4.0/29"]
storageaccount_subnet     = ["10.0.5.0/24"]

# Apps
app_service_tier       = "B1"
dotnet_version         = "v6.0"
static_webapp_sku_tier = "Free"
front_door_sku_name    = "Standard_AzureFrontDoor"
# front_door_custom_domain            = "TBD"
max_size_gb         = 4.8828125
sql_db_sku_tier     = "Basic"
sql_db_sku_capacity = 50
sql_db_min_capacity = 0
sql_db_max_capacity = 5

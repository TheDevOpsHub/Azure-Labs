#Common Variables
resource_group_name_fd                 = "rg-lab07-demoapp-fd-dev"
resource_group_name_app1               = "rg-lab07-demoapp-app1-dev"
resource_group_name_app2               = "rg-lab07-demoapp-app2-dev"

location                            = "westus2"
env                                 = "dev"
app                                 = "demoapp"
org                                 = "com"
biz                                 = "vn"
domain                              = "it"
# owner                               = ""

static_webapp_sku_tier              = "Free"
front_door_sku_name                 = "Standard_AzureFrontDoor"
front_door_custom_domain            = "app-demoapp-dev.thedevopshub.org"

# static app
static_webapp01                        = "demoapp-spa01"
static_webapp02                        = "demoapp-spa02"


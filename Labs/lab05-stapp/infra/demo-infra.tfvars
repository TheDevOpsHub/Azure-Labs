# Demo infrastructure variables
resource_group_name = "rg-lab05-demo-staticwebapp"
location            = "eastasia"
static_web_app_name = "lab05-demo-stapp"
sku_tier            = "Free"

tags = {
  Environment = "Demo"
  Project     = "StaticWebApp"
  Owner       = "DevOps Team"
  CreatedBy   = "Terraform"
}

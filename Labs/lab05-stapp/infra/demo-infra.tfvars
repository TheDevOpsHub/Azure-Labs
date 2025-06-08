# Demo infrastructure variables
resource_group_name   = "rg-lab05-demo-staticwebapp"
location             = "eastasia"
static_web_app_name  = "swa-demo-app"
sku_tier            = "Free"
sku_size            = "Free"

tags = {
  Environment = "Demo"
  Project     = "StaticWebApp"
  Owner       = "DevOps Team"
  CreatedBy   = "Terraform"
}

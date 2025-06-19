# Create a Linux VM

## Architect

- VNet + Linux VM

## Prepare

- AZ account
- AZ CLI (Login AZ CLI)
- Terraform CLI

## Deploy

```bash
cd Azure-Repos\Azure-Labs\Labs\lab09-linuxvm\infra

# Init
terraform init -upgrade

# Plan
terraform plan -out main.tfplan -var-file="demo-lab09.tfvars"

# Apply deployment
terraform apply main.tfplan
```

## Verify

- SSH to the new machine



## Reference

- https://learn.microsoft.com/en-us/azure/virtual-machines/linux/quick-create-terraform?tabs=azure-cli

## Troubleshooting

- Resolve errors for SKU not available:
  - https://learn.microsoft.com/en-us/azure/azure-resource-manager/troubleshooting/error-sku-not-available?tabs=azure-cli
  - Try to register the resource in the Resource Providers tab

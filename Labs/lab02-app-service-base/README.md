# Practice Azure App Service

## Content

- Azure App Service
- Sample NodeJS application

## Prepare

- AZ account
- AZ CLI (Login AZ CLI)
- Terraform CLI

## Deploy

```bash
cd Azure-Repos\Azure-Labs\Labs\lab02-app-service-base\infra

# Init
terraform init -upgrade

# Apply deployment
terraform apply -var-file="demo-lab02.tfvars"
```

## Verify

- Access the website via the `web_app_url` from Terraform output:

  ![site-up](assets/site-up.png)

## Reference

- https://learn.microsoft.com/en-us/azure/app-service/provision-resource-terraform?tabs=linux

## Troubleshooting

- Operation cannot be completed without additional quota: Check and adjust quotas: https://portal.azure.com/#view/Microsoft_Azure_Capacity/QuotaMenuBlade/~/overview
- Check Azure regions at: https://learn.microsoft.com/en-us/azure/reliability/regions-list

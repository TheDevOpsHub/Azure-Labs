# Practice Basic Web App stack

## Content

- Azure App Service
- Database
- Monitoring

## Prepare

- AZ account
- AZ CLI (Login AZ CLI)
- Terraform CLI

## Folder structure

TBD

## Deploy

```bash
cd Azure-Repos\Azure-Labs\Labs\lab11-basic-web-app\infra\evironment\demo

# Init
terraform init -upgrade

# Apply deployment
terraform apply -var-file="demo-lab11.tfvars"
```

## Verify

- TBD

## Reference

- https://learn.microsoft.com/en-us/azure/architecture/web-apps/app-service/architectures/basic-web-app

## Troubleshooting

- TBD

# Azure Front Door + Static Web Apps Terraform Infrastructure

This project creates an Azure Front Door instance that routes traffic to two Static Web Apps with automatic HTTP to HTTPS redirection.

## Introduction

In this Lab we will go through

- IaC: Yes - We use Terra
- Azure Services
  - Azure Front Door
  - Static Web App

## Architecture Overview

```
Internet → Azure Front Door → Route /app1/* → Static Web App 1
                          → Route /app2/* → Static Web App 2
```

## Features

- ✅ Azure Front Door with Standard SKU
- ✅ Two Azure Static Web Apps (Free tier)
- ✅ Path-based routing (`/app1/*` and `/app2/*`)
- ✅ Automatic HTTP to HTTPS redirection
- ✅ CDN caching and compression
- ✅ Multi-environment support (dev/qa/prod)
- ✅ Sample HTML applications included

## File Structure

```
├── variables.tf           # Variable definitions
├── providers.tf          # Terraform provider configuration
├── resource-group.tf     # Azure Resource Group
├── static-web-apps.tf    # Static Web Apps configuration
├── frontdoor.tf         # Front Door configuration
├── outputs.tf           # Output values
├── environments/dev.tfvars          # Development environment variables
├── environments/qa.tfvars           # QA environment variables
├── prod.tfvars         # Production environment variables
├── deploy.sh           # Deployment script
├── app1/
│   └── index.html      # Sample application 1
├── app2/
│   └── index.html      # Sample application 2
└── README.md           # This file
```

## Prerequisites

1. **Azure CLI** - [Install Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli)
2. **Terraform** - [Install Terraform](https://www.terraform.io/downloads.html) (version >= 1.0)
3. **Azure Subscription** with appropriate permissions

## Setup Instructions

### 1. Clone and Prepare

```bash
# Make deployment script executable
chmod +x deploy.sh
```

### 2. Azure Authentication

```bash
# Login to Azure
az login

# Set your subscription (if you have multiple)
az account set --subscription "your-subscription-id"

# Verify your account
az account show
```

### 3. Deploy Infrastructure

Choose your environment and deploy:

```bash
# Deploy to development
./deploy.sh dev

# Deploy to QA
./deploy.sh qa

# Deploy to production
./deploy.sh prod
```

### 4. Manual Deployment Alternative

If you prefer manual deployment:

```bash
# Initialize Terraform
terraform init

# Plan deployment for specific environment
terraform plan -var-file="environments/dev.tfvars"

# Apply deployment
terraform apply -var-file="environments/dev.tfvars"
```

## Deploying Sample Applications

After the infrastructure is deployed, you need to deploy the HTML files to the Static Web Apps:

### Method 1: Using Azure CLI (Recommended)

```bash
# Get the deployment tokens (they are sensitive outputs)
APP1_TOKEN=$(terraform output -raw app1_api_key)
APP2_TOKEN=$(terraform output -raw app2_api_key)

# Deploy App1
cd app1
az staticwebapp deploy --name "your-app1-name" --resource-group "your-rg-name" --source .

# Deploy App2
cd ../app2
az staticwebapp deploy --name "your-app2-name" --resource-group "your-rg-name" --source .
```

### Method 2: Using GitHub Actions

1. Fork this repository
2. Set up GitHub secrets with the API keys from Terraform output
3. The Static Web Apps will automatically deploy when you push to the repository

### Method 3: Manual Upload

1. Go to Azure Portal
2. Navigate to your Static Web Apps
3. Use the "Browse" feature to upload the HTML files

## Testing the Deployment

After deployment, you can test the setup:

```bash
# Get the Front Door endpoint URL
terraform output frontdoor_endpoint_url
```

Visit these URLs:

- `https://[your-frontdoor-endpoint]/app1` - Dashboard Application
- `https://[your-frontdoor-endpoint]/app2` - E-Commerce Application

### Testing HTTP to HTTPS Redirect

```bash
# Test HTTP redirect (should redirect to HTTPS)
curl -I http://[your-frontdoor-endpoint]/app1
```

## Environment Configuration

### Development (environments/dev.tfvars)

- Resource Group: `rg-frontdoor-dev`
- Front Door: `fd-multiapp-dev`
- Apps: `swa-app1-dev`, `swa-app2-dev`

### QA (environments/qa.tfvars)

- Resource Group: `rg-frontdoor-qa`
- Front Door: `fd-multiapp-qa`
- Apps: `swa-app1-qa`, `swa-app2-qa`

### Production (prod.tfvars)

- Resource Group: `rg-frontdoor-prod`
- Front Door: `fd-multiapp-prod`
- Apps: `swa-app1-prod`, `swa-app2-prod`

## Customization

### Adding Custom Domains

1. Update the `frontdoor_domain` variable in your `.tfvars` file
2. Add domain validation in the Front Door configuration
3. Update DNS records to point to the Front Door endpoint

### Modifying Routes

Edit the `frontdoor.tf` file to add more routes or change existing patterns:

```hcl
resource "azurerm_cdn_frontdoor_route" "new_app" {
  patterns_to_match = ["/newapp", "/newapp/*"]
  # ... other configuration
}
```

### WAF Rules

WAF protection has been removed from this configuration. If you need WAF protection, you can add it back by including the `azurerm_cdn_frontdoor_firewall_policy` and `azurerm_cdn_frontdoor_security_policy` resources.

## Monitoring and Troubleshooting

### Useful Commands

```bash
# Check Front Door status
az network front-door list --resource-group [your-rg-name]

# View Static Web App details
az staticwebapp list --resource-group [your-rg-name]

# Check Terraform state
terraform show

# Refresh state
terraform refresh -var-file="[env].tfvars"
```

### Common Issues

1. **404 Errors**: Ensure applications are deployed to the Static Web Apps
2. **SSL Certificate Issues**: Wait for automatic certificate provisioning (can take up to 24 hours)
3. **Routing Issues**: Check the patterns_to_match in route configurations
4. **WAF Blocking**: Review WAF logs if legitimate traffic is being blocked

## Cleanup

To destroy the infrastructure:

```bash
# Destroy specific environment
terraform destroy -var-file="environments/dev.tfvars"

# Or use the deployment script with destroy flag (if you modify it)
```

## Running on Cloud Shell

TBD

# Practice Fullstack Apps on Azure

## Overview

This project demonstrates a modern full-stack application deployment on Azure using Terraform. It provisions a secure, scalable environment with:

- **Backend API** (private, App Service)
- **Frontend SPA** (public, Static Web App)
- **Azure SQL Database** (private endpoint)
- **Azure Storage Account** (private endpoint)
- **Azure Front Door** (global entry point, routing)
- **Virtual Network** (segregated subnets)
- **Monitoring** (Application Insights, Log Analytics)

## Architecture

```
+-------------------+         +---------------------+
|   Users/Clients   | <-----> |   Azure Front Door  |
+-------------------+         +---------------------+
                                      |
                                      v
                        +-----------------------------+
                        |      Routing Rules          |
                        +-----------------------------+
                          |                     |
             +---------------------+   +----------------------+
             | Azure Static Web App|   |   Azure App Service  |
             |   (Frontend, Public)|   | (Backend API, Private)|
             +---------------------+   +----------------------+
                          |                     |
                          |   (API Call via FD) |
                          +----------+----------+
                                     |
                          +----------------------+
                          |  Private Endpoints   |
                          +----------------------+
                          |                      |
          +--------------------------+   +--------------------------+
          | Azure Storage Account    |   |   Azure SQL Database     |
          | (Private Endpoint, Blob) |   | (Private Endpoint, DB)   |
          +--------------------------+   +--------------------------+
                          |                      |
                +-----------------------------------------------+
                |           Virtual Network (VNet)              |
                |   - Subnets: WebApp, Storage, SQL, etc.       |
                +-----------------------------------------------+
                          |
                +-------------------------------+
                |   Monitoring & Diagnostics    |
                |  (App Insights, Log Analytics)|
                +-------------------------------+
```

---

Notes

- **Users/Clients** access the solution via **Azure Front Door** (FD).
- **Front Door** routes requests to either the **Static Web App** (frontend) or the **App Service** (backend API).
- The **Static Web App** calls the **App Service API** via Front Door.
- **App Service** and **Storage Account**/**SQL Database** are only accessible via **private endpoints** within the **VNet**.
- All resources are monitored by **Application Insights** and **Log Analytics**.
- **VNet** contains segregated subnets for each major resource.

## Modules

- **vnet**: Creates VNet and subnets for all resources.
- **applicationinsights**: Sets up Log Analytics and App Insights.
- **appservice**: Deploys App Service Plan and Web App (private).
- **swa**: Deploys Static Web App (public frontend).
- **frontdoor**: Configures Azure Front Door for global routing.
- **sql**: Deploys Azure SQL with private endpoint and DNS.
- **storageaccount**: Deploys Storage Account with private endpoint and DNS.

## Prerequisites

- Azure Subscription & account
- [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli) (login required)
- [Terraform CLI](https://learn.hashicorp.com/terraform)

## Deployment Steps

1. **Clone this repo and navigate to the demo environment:**

   ```bash
   cd Azure-Labs/Labs/lab12-fd-vnet-swa-app-sql/infra/environment/demo
   ```

2. **Initialize Terraform:**

   ```bash
   terraform init -upgrade
   ```

3. **Apply the deployment:**

   ```bash
   terraform apply -var-file="demo-lab12.tfvars"
   ```

   > Review the plan and confirm to proceed.

4. **Outputs:**
   - The SQL admin password is output as a sensitive value.
   - App Service and Static Web App hostnames are available as module outputs.

## Quick Verification

- **Azure Portal:** Check that all resources are created in the specified resource group.
- **Front Door:** Visit the Front Door endpoint to access the frontend.
- **App Service:** Backend API should only be accessible via Front Door (not public).
- **Private Endpoints:** Confirm SQL and Storage are not publicly accessible.
- **Monitoring:** Application Insights and Log Analytics should be collecting data.

## Deploying Application Code

- **Backend API:**  
  Deploy your API code to the provisioned App Service using Azure DevOps, GitHub Actions, or `az webapp deploy`.
- **Frontend App:**  
  Deploy your SPA to the Static Web App using GitHub Actions or Azure DevOps.

## File Structure

- [`infra/environment/demo/main.tf`](infra/environment/demo/main.tf): Main composition file for the demo environment.
- [`infra/environment/demo/demo-lab12.tfvars`](infra/environment/demo/demo-lab12.tfvars): Variable values for demo deployment.
- [`infra/modules/*`](infra/modules/): Reusable Terraform modules for each Azure resource.

## References

- [Azure Front Door Documentation](https://learn.microsoft.com/en-us/azure/frontdoor/)
- [Azure Static Web Apps](https://learn.microsoft.com/en-us/azure/static-web-apps/)
- [Terraform Azure Provider](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)

## Troubleshooting

- **Quota Issues:**  
  Operation cannot be completed without additional quota:  
  [Check and adjust quotas](https://portal.azure.com/#view/Microsoft_Azure_Capacity/QuotaMenuBlade/~/overview)
- **Region Availability:**  
  [Check Azure regions](https://learn.microsoft.com/en-us/azure/reliability/regions-list)
- **Resource Naming:**  
  Ensure resource names are globally unique where required (e.g., Storage Account).

---

- For module-specific details, see comments in each module's `main.tf`

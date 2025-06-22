# Lab01 – Getting Started with Azure and Terraform

## Overview

This lab helps you set up your environment to begin working with **Terraform on Azure**. You will:

- Create an Azure account and configure the CLI.
- Install Terraform and verify your setup.
- Learn core Terraform concepts (providers, resources, state).
- Deploy your **first Azure resource** using Terraform: a simple Resource Group.

This lab forms the **foundation for all upcoming hands-on labs** in this repository.

---

## Architecture

```
+---------------------+
|  Your Local Machine |
+---------------------+
          |
          | Terraform
          v
+------------------------+
|   Azure Subscription   |
|   - Resource Group     |
+------------------------+
```

---

## Modules

This lab uses no modules — just a **minimal, flat Terraform config** to focus on learning the basics.

---

## Prerequisites

### ✅ 1. Azure Account

Create a free account if you don’t have one:
👉 [https://azure.microsoft.com/en-us/free](https://azure.microsoft.com/en-us/free)

> You'll get credits (\~\$200) and limited free services.

### ✅ 2. Azure CLI

Install and verify the Azure CLI:

- [Install Azure CLI](https://learn.microsoft.com/en-us/cli/azure/install-azure-cli)

Verify installation:

```bash
az version
```

#### 🔐 Login to Azure

Use the Azure CLI to log in (opens a browser window for authentication):

```bash
az login
```

#### 📋 View Your Subscriptions

```bash
az account list --output table
```

Example output:

| Name            | CloudName  | SubscriptionId                       | State   | IsDefault |
| --------------- | ---------- | ------------------------------------ | ------- | --------- |
| Subscriptions01 | AzureCloud | 11111111-2222-3333-4444-555555555555 | Enabled | True      |
| Subscriptions02 | AzureCloud | 66666666-7777-8888-9999-000000000000 | Enabled | False     |

````

#### 🔄 Switch to Another Subscription (if needed)

```bash
az account set --subscription "<subscription-id-or-name>"
````

Example:

```bash
az account set --subscription "Pay-As-You-Go"
```

#### ✅ Confirm Active Subscription

```bash
az account show --output table
```

### ✅ 3. Terraform CLI

Install Terraform:

- [Install Terraform](https://developer.hashicorp.com/terraform/downloads)

Verify installation:

```bash
terraform -version
```

---

## Core Concepts (Quick Intro)

| Concept      | Description                                                           |
| ------------ | --------------------------------------------------------------------- |
| Provider     | Plugin for a specific platform (e.g., Azure)                          |
| Resource     | Basic unit of infrastructure (e.g., `azurerm_resource_group`)         |
| Variables    | Used to parameterize your configurations                              |
| State        | Terraform stores the current state of your infrastructure             |
| Plan / Apply | `terraform plan` previews, `terraform apply` provisions the resources |

---

## Deployment Steps

### 1. Clone this repo and go to the lab directory

```bash
git clone https://github.com/<your-org>/azure-labs.git
cd azure-labs/Labs/lab01-getting-started/infra
```

### 2. Initialize Terraform

```bash
terraform init
```

### 3. Review the plan

```bash
terraform plan
```

### 4. Apply and create resources

```bash
terraform apply -auto-approve
```

### 5. Clean up

```bash
terraform destroy -auto-approve
```

---

## File Structure

```
lab01-getting-started/
├── infra/
│   ├── main.tf                # Resource definition (Azure resource group)
│   ├── variables.tf           # Optional variables file
│   └── provider.tf            # Azure provider configuration
```

---

## Sample Terraform Files

### `provider.tf`

```hcl
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
    }
  }

  required_version = ">= 1.0"
}

provider "azurerm" {
  features {}
}
```

### `main.tf`

```hcl
resource "azurerm_resource_group" "example" {
  name     = var.resource_group_name
  location = var.location
}
```

### `variables.tf`

```hcl
variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
  default     = "lab01-rg"
}

variable "location" {
  description = "Azure region for the resource group"
  type        = string
  default     = "East US"
}
```

---

## Quick Verification

- Visit [Azure Portal](https://portal.azure.com/)
- Search for "Resource Groups" and confirm the group `lab01-rg` exists in your selected region.

---

## References

- [Terraform Azure Provider Docs](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Terraform CLI Docs](https://developer.hashicorp.com/terraform/cli)
- [Azure Free Account](https://azure.microsoft.com/en-us/free)

---

## Troubleshooting

- **Login Failed:** Make sure `az login` is successful and returns your subscription info.
- **Permission Denied:** Ensure your Azure account has contributor rights.

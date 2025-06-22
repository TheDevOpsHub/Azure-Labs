# Azure-Labs

A collection of hands-on labs to learn and practice Azure architecture, services, and Infrastructure as Code (IaC) using Terraform.

## Overview

This repository contains step-by-step labs covering a wide range of Azure topics, from basic web hosting to advanced networking, security, and full-stack deployments. Each lab is self-contained and includes Terraform code for reproducible infrastructure.

- **IaC-first:** All labs use Terraform for resource provisioning.
- **Progressive complexity:** Start simple and build up to advanced, real-world scenarios.
- **Best practices:** Naming, security, and architecture follow Azure recommendations.

## Lab Index

| ID  | Labs                                        | IaC? | Status | Description                                        |
| --- | ------------------------------------------- | ---- | ------ | -------------------------------------------------- |
| 1   | [Lab01](./Labs/lab01-tf-az-getting-started) | Yes  | DONE   | Getting started with Terraform and Azure           |
| 2   | [Lab02](./Labs/lab02-app-service-base/)     | Yes  | DONE   | Azure App Service                                  |
| 3   | [Lab03](./Labs/lab03-fd-swa-module/)        | Yes  | DONE   | Azure FD + Azure Static Web App (Modular approach) |
| 4   | [Lab04](./Labs/lab04-fd-redirect/)          | Yes  | DONE   | Azure FD + Custom Domain + Redirect                |
| 5   | [Lab05](./Labs/lab05-stapp/)                | Yes  | DONE   | Build your first static web app                    |
| 6   | [Lab06](./Labs/lab06-fd-home-redirect/)     | Yes  | DONE   | Azure FD + Redirect home + Static Web Apps         |
| 7   | [Lab07](./Labs/lab07-fd-swa-cross-rg/)      | Yes  | DONE   | Azure FD + Static Web Apps + cross RG              |
| 8   | [Lab08](./Labs/lab08-fd-blob-storage/)      | Yes  | DONE   | Azure FD + Storage Account + Blob Storage          |
| 9   | [Lab09](./Labs/lab09-linuxvm/)              | Yes  | DONE   | Linux VM                                           |
| 10  | [Lab10](./Labs/lab10-aks-base/)             | Yes  | DONE   | Azure Kubernetes Service (AKS) cluster             |
| 11  | [Lab11](./Labs/lab11-basic-web-app/)        | Yes  | DONE   | Basic Web Application                              |
| 12  | [Lab12](./Labs/lab12-fd-vnet-swa-app-sql/)  | Yes  | DONE   | Fullstack apps with FD/SWA/App Service/SQL/...     |

> **Note:** Lab names follow the [Abbreviation recommendations for Azure resources](https://learn.microsoft.com/en-us/azure/cloud-adoption-framework/ready/azure-best-practices/resource-abbreviations).

## Getting Started

1. **Clone this repository:**

   ```bash
   git clone https://github.com/TheDevOpsHub/Azure-Labs.git
   cd Azure-Labs
   ```

2. **Choose a lab:**  
   Navigate to the desired lab folder under `Labs/` and follow its README for instructions.

3. **Prerequisites:**
   - [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli)
   - [Terraform CLI](https://learn.hashicorp.com/terraform)
   - An active Azure subscription

## How to Use

- Each lab contains:

  - A dedicated `README.md` with scenario, architecture, and deployment steps
  - Terraform code for infrastructure provisioning
  - (Optional) Sample application code or deployment scripts

- Labs are independent—complete them in any order.

## Contributing

Contributions, suggestions, and issues are welcome! Please open a pull request or issue for improvements or new labs.

---

**Happy learning and building!**

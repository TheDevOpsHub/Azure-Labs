#!/bin/bash

# Azure Front Door + Static Web Apps Deployment Script
# Usage: ./deploy.sh <environment>
# Example: ./deploy.sh dev

set -e

ENVIRONMENT=$1

if [ -z "$ENVIRONMENT" ]; then
    echo "Usage: $0 <environment>"
    echo "Available environments: dev, qa, prod"
    exit 1
fi

if [ ! -f "${ENVIRONMENT}.tfvars" ]; then
    echo "Environment file ${ENVIRONMENT}.tfvars not found!"
    exit 1
fi

echo "🚀 Deploying infrastructure for environment: $ENVIRONMENT"

# Initialize Terraform
echo "📦 Initializing Terraform..."
terraform init

# Plan the deployment
echo "📋 Planning Terraform deployment..."
terraform plan -var-file="${ENVIRONMENT}.tfvars" -out="${ENVIRONMENT}.tfplan"

# Apply the deployment
echo "🔨 Applying Terraform deployment..."
terraform apply "${ENVIRONMENT}.tfplan"

# Clean up plan file
rm -f "${ENVIRONMENT}.tfplan"

echo "✅ Deployment completed successfully!"
echo ""
echo "📝 Next steps:"
echo "1. Deploy your applications to the Static Web Apps using the API keys from the output"
echo "2. Access your applications:"
echo "   - App1: https://[frontdoor-endpoint]/app1"
echo "   - App2: https://[frontdoor-endpoint]/app2"
echo ""
echo "🔍 To get the Front Door endpoint URL, run:"
echo "terraform output frontdoor_endpoint_url"

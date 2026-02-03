#!/bin/bash
# Azure deployment script using Azure CLI

echo "========================================"
echo "Azure Deployment Script"
echo "========================================"

# Check if Azure CLI is installed
if ! command -v az &> /dev/null; then
    echo "❌ Azure CLI is not installed."
    echo "   Install from: https://docs.microsoft.com/en-us/cli/azure/install-azure-cli"
    exit 1
fi

echo "✓ Azure CLI version: $(az --version | head -1)"

# Variables
RESOURCE_GROUP="mern-resource-group"
APP_NAME="mern-app-$(date +%s)"
REGION="eastus"

echo ""
echo "========================================"
echo "Creating Azure Resources"
echo "========================================"

# Login to Azure
echo ""
echo "Step 1: Logging in to Azure..."
az login

# Create resource group
echo ""
echo "Step 2: Creating resource group..."
az group create --name $RESOURCE_GROUP --location $REGION

# Create App Service Plan
echo ""
echo "Step 3: Creating App Service Plan..."
az appservice plan create \
  --name "${APP_NAME}-plan" \
  --resource-group $RESOURCE_GROUP \
  --sku B1 \
  --is-linux

# Create Web App
echo ""
echo "Step 4: Creating Web App..."
az webapp create \
  --resource-group $RESOURCE_GROUP \
  --plan "${APP_NAME}-plan" \
  --name $APP_NAME \
  --runtime "NODE|18"

# Configure deployment
echo ""
echo "Step 5: Configuring local Git deployment..."
az webapp deployment source config-local-git \
  --resource-group $RESOURCE_GROUP \
  --name $APP_NAME

# Get deployment credentials
echo ""
echo "Step 6: Getting deployment credentials..."
DEPLOYMENT_URL=$(az webapp deployment source config-local-git \
  --resource-group $RESOURCE_GROUP \
  --name $APP_NAME \
  --query url -o tsv)

echo ""
echo "========================================"
echo "Deployment Configuration"
echo "========================================"
echo ""
echo "Web App Name: $APP_NAME"
echo "Resource Group: $RESOURCE_GROUP"
echo "Git URL: $DEPLOYMENT_URL"
echo ""
echo "Next steps:"
echo "1. Add Azure remote: git remote add azure $DEPLOYMENT_URL"
echo "2. Set environment variables in Azure Portal"
echo "3. Push code: git push azure main"
echo ""
echo "To view logs:"
echo "az webapp log tail --resource-group $RESOURCE_GROUP --name $APP_NAME"

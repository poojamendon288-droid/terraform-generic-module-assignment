terraform {
  backend "azurerm" {
    resource_group_name  = "tfstate-rg-dev"
    storage_account_name = "tfstatestoredev01"
    container_name       = "tfstate-container"
    key                  = "dev.terraform.tfstate"
  }
}

# This backend configuration stores Terraform state files
# securely in an Azure Storage Account using the azurerm backend.

# Azure CLI commands (run once before terraform init):
# az group create --name tfstate-rg-dev --location "Central India"
# az storage account create \
#   --name tfstatestoredev01 \
#   --resource-group tfstate-rg-dev \
#   --location "Central India" \
#   --sku Standard_LRS
# az storage container create \
#   --name tfstate-container \
#   --account-name tfstatestoredev01

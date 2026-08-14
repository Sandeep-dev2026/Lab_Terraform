terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.1.0"
    }
  }
}

provider "azurerm" {
  features {}
  use_oidc        = true # OIDC use karne ke liye zaroori
  subscription_id = var.subscription_id
  tenant_id       = var.tenant_id
  client_id       = var.client_id
}

resource "azurerm_resource_group" "this" {
  name     = "rg-ado-oidc-lab"
  location = "Central US"
}
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.73.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "azurerm" {
  features {}
}

provider "random" {

}

resource "random_string" "random_name" {
  length  = 10
  lower   = true
  upper   = false
  special = false
}

resource "azurerm_resource_group" "terraform_rg" {
  name     =  lower("RG${random_string.random_name.result}007")
  location = "eastus"
}

resource "azurerm_storage_account" "terraform_strg" {
  name                     = lower("strg${random_string.random_name.result}007")
  resource_group_name      = azurerm_resource_group.terraform_rg.name
  location                 = azurerm_resource_group.terraform_rg.location
  account_tier             = "Standard"
  account_replication_type = "GRS"
}

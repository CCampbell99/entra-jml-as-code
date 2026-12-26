terraform {
  required_version = ">= 1.12.2"

  required_providers {
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 3.0"
    }
  }

  backend "azurerm" {
    storage_account_name = "labtfstate821904"
    container_name       = "tfstate"
    key                  = "entra-jml.tfstate"
    use_azuread_auth     = true
  }
}

provider "azuread" {}
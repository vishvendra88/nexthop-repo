terraform {
  required_version = ">= 1.14.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.16"
    }
  }

  # Matches the backend variables configured in azure-pipelines.yml.
  backend "azurerm" {
    resource_group_name  = "ifrastate_1797696127766"
    storage_account_name = "ifrastate"
    container_name       = "terrafromstate"
    key                  = "test/terraform.tfstate"
    use_azuread_auth     = true
  }

  # Matches the backend variables configured in azure-pipelines.yml.
  backend "azurerm" {
    resource_group_name  = "ifrastate_1797696127766"
    storage_account_name = "ifrastate"
    container_name       = "terrafromstate"
    key                  = "test/terraform.tfstate"
    use_azuread_auth     = true
  }
}

provider "azurerm" {
  features {}
}


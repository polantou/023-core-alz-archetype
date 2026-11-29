terraform {
  required_providers {
    alz = {
      source  = "Azure/alz"
      version = "0.21.0"
    }
    azapi = {
      source  = "Azure/azapi"
      version = "2.14.0"
    }
  }

  backend "azurerm" {
    subscription_id      = "50a6c816-ee84-48bd-9ebd-3450d3c8b85d"
    storage_account_name = "sttipalzprodeuw001"
    container_name       = "core-ds"
    key                  = "core/governance/terraform.tfstate"
    use_azuread_auth     = true
  }

}

provider "alz" {
  library_overwrite_enabled = true

  library_references = [
    {
      custom_url = "${path.root}/023-lib-msft"
    },
    {
      custom_url = "${path.root}/023-lib-custom"
    }
  ]
}

provider "azapi" {}
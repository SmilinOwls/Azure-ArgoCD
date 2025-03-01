terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 2.0"  // Specify the version you want to use
    }
  }

  required_version = ">= 0.12"  // Specify the Terraform version you want to use
}

provider "azurerm" {
  features {}  // Required block for the Azure provider
} 
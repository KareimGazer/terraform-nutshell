terraform {
  cloud {
    organization = "kisho"
    workspaces {
      project = "training-day"
      name = "get-started"
    }
  }
  required_providers {
    azurerm = {
      # defines an optional hostname, a namespace, and the provider type
      # install from by Terraform registery by default
      # registry.terraform.io/hashicorp/azurerm
      source  = "hashicorp/azurerm"
      version = "~> 3.0.2"
    }
  }
  required_version = ">= 1.1.0"
}

# config specified provider
provider "azurerm" {
  features {

  }
}

resource "azurerm_resource_group" "terra-rg" {
  name     = var.resource_group_name
  location = var.availability_zone
  tags = { 
    Environment = "Terrform Getting Started"
    Team = "DevOps"
   }
}

resource "azurerm_virtual_network" "TFVnet" {
  name = "myTFVnet"
  address_space = ["10.0.0.0/16"]
  location = var.availability_zone
  resource_group_name = azurerm_resource_group.terra-rg.name
}


terraform {
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
        }
    }
}

provider "azurerm" {
    features {}
    subscription_id = "475fcd45-fceb-455e-a628-1d98f9395799"
}
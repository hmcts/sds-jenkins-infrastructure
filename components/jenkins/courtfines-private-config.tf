locals {
  courtfines_dev_subscription_id = "867a878b-cb68-4de5-9741-361ac9e178b6"
  courtfines_dev_aks_id          = "/subscriptions/${local.courtfines_dev_subscription_id}/resourceGroups/ss-dev-00-rg/providers/Microsoft.ContainerService/managedClusters/ss-dev-00-aks"
}

terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.0"
    }
  }
}

provider "azurerm" {
  alias           = "courtfines_dev"
  subscription_id = var.enable_courtfines_private_config_identity ? local.courtfines_dev_subscription_id : data.azurerm_client_config.current.subscription_id
  features {}
}

resource "azurerm_user_assigned_identity" "courtfines_private_config" {
  count = var.enable_courtfines_private_config_identity ? 1 : 0

  name                = "jenkins-courtfines-private-config-mi"
  resource_group_name = data.azurerm_resource_group.mi.name
  location            = var.location
  tags                = local.common_tags

  lifecycle {
    precondition {
      condition     = var.env == "ptl" && data.azurerm_client_config.current.subscription_id == "6c4d2513-a873-41b4-afdd-b05a33206631"
      error_message = "The Court Fines private configuration identity must be provisioned in the PTL subscription."
    }
  }
}

resource "azurerm_role_assignment" "courtfines_private_config_aks_user" {
  provider = azurerm.courtfines_dev
  count    = var.enable_courtfines_private_config_identity ? 1 : 0

  scope                            = local.courtfines_dev_aks_id
  role_definition_name             = "Azure Kubernetes Service Cluster User Role"
  principal_id                     = azurerm_user_assigned_identity.courtfines_private_config[0].principal_id
  principal_type                   = "ServicePrincipal"
  skip_service_principal_aad_check = true
}

resource "azurerm_role_assignment" "courtfines_private_config_identity_operator" {
  count = var.enable_courtfines_private_config_identity ? 1 : 0

  scope                = azurerm_user_assigned_identity.courtfines_private_config[0].id
  role_definition_name = "Managed Identity Operator"
  principal_id         = azurerm_user_assigned_identity.usermi.principal_id
  principal_type       = "ServicePrincipal"
}

output "courtfines_private_config_identity" {
  description = "Identity values for the Flux agent and its Kubernetes RoleBinding; null where not enabled."
  value = var.enable_courtfines_private_config_identity ? {
  resource_id  = azurerm_user_assigned_identity.courtfines_private_config[0].id
    client_id    = azurerm_user_assigned_identity.courtfines_private_config[0].client_id
    principal_id = azurerm_user_assigned_identity.courtfines_private_config[0].principal_id
  } : null
}

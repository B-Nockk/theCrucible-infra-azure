locals {
  role_assignment_scopes = {
    subscription   = "/subscriptions/${var.subscription_id}"
    resource_group = "/subscriptions/${var.subscription_id}/resourceGroups/${var.resource_group_name}"
  }
}

resource "azurerm_user_assigned_identity" "this" {

  for_each = var.identity.managed_identities

  name                = lookup(var.resource_computed_names.managed_identities, each.key)
  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.common_tags
}

resource "azurerm_role_assignment" "this" {

  for_each = var.identity.role_assignments

  scope = local.role_assignment_scopes[
    each.value.scope_type
  ]

  role_definition_name = each.value.role_definition_name

  principal_id = azurerm_user_assigned_identity.this[
    each.value.identity
  ].principal_id
}

data "azurerm_client_config" "current" {}

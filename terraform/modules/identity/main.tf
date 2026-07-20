resource "azurerm_user_assigned_identity" "this" {

  for_each = var.identity.identities

  name = lookup(
    var.resource_computed_names.managed_identities,
    each.key
  )

  resource_group_name = var.resource_group_name
  location            = var.location

  tags = var.common_tags
}

locals {
  role_assignments = merge([
    for identity_name, identity in var.identity.identities : {
      for assignment_name, assignment in identity.role_assignments :

      "${identity_name}-${assignment_name}" => {
        identity             = identity_name
        scope                = assignment.scope
        role_definition_name = assignment.role_definition_name
      }

    }
  ]...)

}

resource "azurerm_role_assignment" "this" {

  for_each = local.role_assignments

  scope                = each.value.scope
  role_definition_name = each.value.role_definition_name

  principal_id = azurerm_user_assigned_identity.this[
    each.value.identity
  ].principal_id
}

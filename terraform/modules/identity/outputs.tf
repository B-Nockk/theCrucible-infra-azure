output "client_ids" {
  description = "Managed Identity client IDs."

  value = {
    for name, identity in azurerm_user_assigned_identity.this :
    name => identity.client_id
  }
}

output "principal_ids" {
  description = "Managed Identity principal IDs."

  value = {
    for name, identity in azurerm_user_assigned_identity.this :
    name => identity.principal_id
  }
}

output "managed_identity_ids" {
  description = "Managed Identity resource IDs."

  value = {
    for name, identity in azurerm_user_assigned_identity.this :
    name => identity.id
  }
}

output "managed_identity_names" {
  description = "Managed Identity names."

  value = {
    for name, identity in azurerm_user_assigned_identity.this :
    name => identity.name
  }
}

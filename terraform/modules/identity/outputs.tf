# terraform/modules/identity/outputs.tf

output "id" {
  description = "Managed identity resource id"
  value       = azurerm_user_assigned_identity.this.id
}

output "client_id" {
  description = "Managed identity client id"
  value       = azurerm_user_assigned_identity.this.client_id
}

output "principal_id" {
  description = "Managed identity principal id"
  value       = azurerm_user_assigned_identity.this.principal_id
}

output "name" {
  description = "Managed identity name"
  value       = azurerm_user_assigned_identity.this.name
}

output "managed_identity_ids" {
  description = "Managed Identity IDs."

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

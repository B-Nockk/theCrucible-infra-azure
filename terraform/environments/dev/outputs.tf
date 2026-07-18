# environments/dev/outputs.tf

output "resource_group_name" {
  description = "Development resource group name"
  value       = module.resource_group.name
}

output "resource_group_id" {
  description = "Development resource group ID"
  value       = module.resource_group.id
}

output "location" {
  description = "Deployment location"
  value       = module.resource_group.location
}

output "virtual_network_name" {
  value = module.network.name
}

output "virtual_network_id" {
  value = module.network.id
}

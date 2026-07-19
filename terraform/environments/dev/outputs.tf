# environments/dev/outputs.tf

# ============================== ==============================
# server & resources
# ============================== ==============================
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

# ============================== ==============================
# Network
# ============================== ==============================
output "virtual_network_name" {
  value = module.network.virtual_network_name
}

output "virtual_network_id" {
  value = module.network.virtual_network_id
}

output "subnet_names" {
  value = module.network.subnet_names
}

output "subnet_ids" {
  value = module.network.subnet_ids
}

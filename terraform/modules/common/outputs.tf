# modules/common/outputs.tf

output "common_tags" {
  value = local.common_tags
}

# output "naming" {
#   value = local.naming
# }

output "resource_names" {
  description = "Enterprise resource naming catalogue."
  value       = local.resource_names
}

output "naming_prefix" {
  value = local.naming_prefix
}

output "azure_regions" {
  value = local.azure_regions
}

output "resource_names" {
  description = "Enterprise naming catalogue for all Azure resources."
  value       = local.resource_names
}

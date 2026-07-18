# modules/common/outputs.tf

output "common_tags" {
  value = local.common_tags
}

output "naming" {
  value = local.naming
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

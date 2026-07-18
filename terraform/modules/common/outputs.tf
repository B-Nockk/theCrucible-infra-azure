# modules/common/outputs.tf

output "common_tags" {
  value = local.common_tags
}


output "resource_identifier" {
  value = local.resource_identifier
}

output "azure_regions" {
  value = local.azure_regions
}

output "resource_computed_names" {
  description = "Enterprise naming catalogue for all Azure resources."
  value       = local.resource_computed_names
}

output "resource_type_token" {
  description = "Azure resource naming abbreviations."
  value       = local.resource_type_token
}

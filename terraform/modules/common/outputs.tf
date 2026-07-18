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

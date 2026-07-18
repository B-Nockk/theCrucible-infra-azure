# modules/common/tags.tf

locals {

  common_tags = {
    Project     = upper(var.project_name)
    Environment = upper(var.environment)
    Owner       = var.project_owner
    ManagedBy   = "Terraform"
    Repository  = "azure-platform"
  }
}

locals {
  common_tags = {
    project_name  = var.project_name
    project_owner = var.project_owner
    environment   = var.environment
    managed_by    = "Terraform"
  }

  naming_prefix = "${var.project_name}-${var.environment}-${var.region_short}"
}

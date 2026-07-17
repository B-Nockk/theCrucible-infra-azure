# versions.tf
terraform {

  # ============================== ==============================
  # Terraform version
  # ============================== ==============================
  required_version = ">= 1.5.7"

  # ============================== ==============================
  # Required providers
  # ============================== ==============================
  required_providers {
    kubernetes = { source = "hashicorp/kubernetes", version = "2.30" }
    azurerm    = { source = "hashicorp/azurerm", version = "~> 4.0" }
    local      = { source = "hashicorp/local", version = "~> 2.5" }
    tls        = { source = "hashicorp/tls", version = "~> 4.0" }
  }

  # ============================== ==============================
  # Provider version constraints
  # ============================== ==============================

}

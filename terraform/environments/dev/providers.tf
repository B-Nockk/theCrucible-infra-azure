# terraform/environments/dev/providers.tf

provider "azurerm" {

  # Platform tooling is responsible for registering
  # Azure Resource Providers before Terraform runs.
  resource_provider_registrations = "none"

  features {

    resource_group {
      prevent_deletion_if_contains_resources = true
    }

    virtual_machine {
      delete_os_disk_on_deletion = true
    }

    key_vault {
      purge_soft_delete_on_destroy    = false
      recover_soft_deleted_key_vaults = true
    }

    api_management {
      purge_soft_delete_on_destroy = false
      recover_soft_deleted         = false
    }

    log_analytics_workspace {
      permanently_delete_on_destroy = false
    }
  }
}

# environments/dev/providers.tf
# ============================== ==============================
# Azure provider declaration
# ============================== ==============================
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-nockk-mgmt-eus-001"
    storage_account_name = "stnockkmgmteus001"
    container_name       = "sc-nockk-tfstate-001"
    key                  = "staging.terraform.tfstate"
  }
}

# ============================== ==============================
# Features
# ============================== ==============================
provider "azurerm" {
  subscription_id = "12345"
  tenant_id       = "12345"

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

# ============================== ==============================
# Conditional/local overrides
# ============================== ==============================

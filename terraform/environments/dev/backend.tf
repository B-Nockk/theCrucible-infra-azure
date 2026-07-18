# terraform/environments/dev/backend.tf

# terraform {
#   backend "azurerm" {
#     resource_group_name  = "rg-nockk-mgmt-eus-001"
#     storage_account_name = "stnockkmgmteus001"
#     container_name       = "sc-nockk-tfstate-001"
#     key                  = "staging.terraform.tfstate"
#   }
# }

terraform {
  backend "azurerm" {}
}

# terraform/modules/network/main.tf

module "common" {
  source = "../common"

  project_name        = var.project_name
  project_owner       = var.project_owner
  project_owner_email = var.project_owner_email
  environment         = var.environment
  region_short        = var.region_short
  instance_id         = var.instance_id
}

resource "azurerm_virtual_network" "this" {

  name                = module.common.resource_names.virtual_network
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space
  tags                = var.common_tags

}

# terraform/environments/dev/main.tf
module "common" {
  source = "../../modules/common"

  project_name        = var.project_name
  project_owner       = var.project_owner
  project_owner_email = var.project_owner_email
  instance_id         = var.instance_id
  environment         = var.environment
  region_short        = var.region_short
}

data "azurerm_client_config" "current" {}

module "resource_group" {
  source = "../../modules/resource_group"

  # name     = "${module.common.resource_type_token.resource_group}-${module.common.resource_identifier}-${var.instance_id}"
  name     = module.common.resource_computed_names.resource_group
  location = var.azure_region
  tags     = module.common.common_tags
}

module "network" {

  source = "../../modules/network"

  resource_computed_names = module.common.resource_computed_names
  location                = module.resource_group.location
  resource_group_name     = module.resource_group.name
  common_tags             = module.common.common_tags
  network                 = var.network
}

module "identity" {
  source              = "../../modules/identity/"
  resource_group_name = module.resource_group.name
  location            = module.resource_group.location
  common_tags         = module.common.common_tags
  resource_computed_names = {
    managed_identities = module.common.resource_computed_names.managed_identities
  }

  subscription_id = data.azurerm_client_config.current.subscription_id
  identity        = var.identity
}

module "compute" {
  source                  = "../../modules/compute"
  compute                 = var.compute
  location                = module.resource_group.location
  resource_group_name     = module.resource_group.name
  subnet_ids              = module.network.subnet_ids
  managed_identity_ids    = module.identity.managed_identity_ids
  ssh_public_key_path     = var.ssh_public_key_path
  common_tags             = module.common.common_tags
  resource_computed_names = module.common.resource_computed_names
}

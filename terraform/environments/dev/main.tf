# environments/dev/main.tf
module "common" {
  source = "../../modules/common"

  project_name        = var.project_name
  project_owner       = var.project_owner
  project_owner_email = var.project_owner_email
  instance_id         = var.instance_id
  environment         = var.environment
  region_short        = var.region_short
}

module "resource_group" {
  source = "../../modules/resource_group"

  # name     = "${module.common.naming.resource_group}-${module.common.naming_prefix}-${var.instance_id}"
  name = format(
    "%s-%s-%s",
    module.common.naming.resource_group,
    module.common.naming_prefix,
    var.instance_id
  )

  location = var.azure_region
  tags     = module.common.common_tags
}

module "network" {

  source = "../../modules/network"

  resource_group_name = module.resource_group.name
  location            = module.resource_group.location

  address_space       = var.address_space
  project_owner_email = var.project_owner_email
  project_owner       = var.project_owner

  common_tags = module.common.common_tags

  project_name = var.project_name
  environment  = var.environment
  region_short = var.region_short
  instance_id  = var.instance_id

}

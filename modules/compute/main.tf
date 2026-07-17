# modules/compute/main.tf

module "common" {
  source = "../../modules/common"

  project_name          = var.project_name
  project_owner         = var.project_owner
  project_owner_email   = var.project_owner_email
  environment           = var.environment
  region_short          = var.region_short
  deploy_locally        = var.deploy_locally
  azure_subscription_id = var.azure_subscription_id
  azure_tenant_id       = var.azure_tenant_id
  instance_numeric      = var.instance_numeric
}

resource "azurerm_linux_virtual_machine" "vm" {
  os_disk {
    caching = var.image_sku
  }
  name = "${module.common.naming_prefix}-vm"
  tags = var.common_tags
}

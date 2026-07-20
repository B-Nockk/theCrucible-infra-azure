# terraform/modules/compute/public_ip.tf

resource "azurerm_public_ip" "this" {
  count               = var.compute.enable_public_ip ? 1 : 0
  name                = var.resource_computed_names.public_ip
  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.common_tags
}

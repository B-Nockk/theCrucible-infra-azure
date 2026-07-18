# terraform/modules/network/main.tf

resource "azurerm_virtual_network" "this" {
  name                = var.resource_computed_names.virtual_network
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.address_space
  tags                = var.common_tags
}

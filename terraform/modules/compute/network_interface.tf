# terraform/modules/compute/network_interface.tf

resource "azurerm_network_interface" "this" {
  name                = var.resource_computed_names.network_interface
  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name                          = "primary"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"

    public_ip_address_id = (
      var.compute.enable_public_ip
      ? azurerm_public_ip.this[0].id
      : null
    )
  }

  tags = var.common_tags
}

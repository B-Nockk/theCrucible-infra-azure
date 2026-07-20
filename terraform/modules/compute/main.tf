# terraform/modules/compute/main.tf

############################################################
# Network Interfaces
############################################################
resource "azurerm_network_interface" "this" {
  for_each = var.compute.instances

  name = lookup(
    var.resource_computed_names.network_interfaces,
    each.key
  )

  location            = var.location
  resource_group_name = var.resource_group_name

  ip_configuration {
    name = "primary"

    subnet_id = var.subnet_ids[
      each.value.subnet
    ]
    private_ip_address_allocation = each.value.private_ip_allocation
  }
  tags = var.common_tags
}


############################################################
# Public IP Addresses
############################################################

# resource "azurerm_public_ip" "this" {
#   count               = var.compute.enable_public_ip ? 1 : 0
#   name                = var.resource_computed_names.public_ip
#   location            = var.location
#   resource_group_name = var.resource_group_name
#   allocation_method   = "Static"
#   sku                 = "Standard"
#   tags                = var.common_tags
# }


############################################################
# Linux Virtual Machines
############################################################

# (coming next)

############################################################
# Extensions
############################################################

# (coming later)

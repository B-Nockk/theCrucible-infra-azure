# terraform/modules/network/main.tf

resource "azurerm_virtual_network" "this" {
  name                = var.resource_computed_names.virtual_network
  location            = var.location
  resource_group_name = var.resource_group_name
  address_space       = var.network.address_space
  tags                = var.common_tags
}
resource "azurerm_subnet" "this" {

  for_each = var.network.subnets

  name = lookup(
    var.resource_computed_names,
    "${each.key}_subnet"
  )

  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.this.name

  address_prefixes = [
    each.value.address_prefix
  ]
}

resource "azurerm_network_security_group" "this" {
  for_each = var.network.network_security_groups

  name = lookup(
    var.resource_computed_names,
    "${each.key}_nsg"
  )
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.common_tags
}

resource "azurerm_subnet_network_security_group_association" "this" {
  for_each  = azurerm_subnet.this
  subnet_id = each.value.id
  network_security_group_id = azurerm_network_security_group.this[
    each.key
  ].id
}

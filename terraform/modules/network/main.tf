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
    var.resource_computed_names.subnets,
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
    var.resource_computed_names.network_security_groups,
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

resource "azurerm_route_table" "this" {

  for_each = var.network.route_tables
  name = lookup(
    var.resource_computed_names.route_tables,
    each.key
  )

  location            = var.location
  tags                = var.common_tags
  resource_group_name = var.resource_group_name
}

resource "azurerm_route" "this" {
  for_each = merge([
    for table_name, table in var.network.route_tables : {
      for route_name, route in table.routes :
      "${table_name}-${route_name}" => {
        table_name     = table_name
        route_name     = route_name
        address_prefix = route.address_prefix
        next_hop_type  = route.next_hop_type
      }
    }
  ]...)

  name                = each.value.route_name
  resource_group_name = var.resource_group_name

  route_table_name = azurerm_route_table.this[
    each.value.table_name
  ].name

  address_prefix = each.value.address_prefix
  next_hop_type  = each.value.next_hop_type
}

resource "azurerm_subnet_route_table_association" "this" {
  for_each  = azurerm_subnet.this
  subnet_id = each.value.id

  route_table_id = azurerm_route_table.this[
    each.key
  ].id
}

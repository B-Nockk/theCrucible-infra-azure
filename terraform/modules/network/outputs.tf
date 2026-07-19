# terraform/modules/network/outputs.tf

output "id" {
  description = "Virtual Network ID."
  value       = azurerm_virtual_network.this.id
}

output "name" {
  description = "Virtual Network name."
  value       = azurerm_virtual_network.this.name
}

output "address_space" {
  description = "Configured address space."
  value       = azurerm_virtual_network.this.address_space
}

output "virtual_network_name" {
  value = azurerm_virtual_network.this.name
}

output "virtual_network_id" {
  value = azurerm_virtual_network.this.id
}

output "subnet_ids" {
  value = {
    for subnet_name, subnet in azurerm_subnet.this :
    subnet_name => subnet.id
  }
}

output "subnet_names" {
  value = {
    for subnet_name, subnet in azurerm_subnet.this :
    subnet_name => subnet.name
  }
}

output "network_security_group_ids" {
  value = {
    for name, nsg in azurerm_network_security_group.this :
    name => nsg.id
  }
}

output "network_security_group_names" {
  value = {
    for name, nsg in azurerm_network_security_group.this :
    name => nsg.name
  }
}

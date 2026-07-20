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

    public_ip_address_id = (
      each.value.enable_public_ip
      ? azurerm_public_ip.this[each.key].id
      : null
    )
  }

  tags = var.common_tags
}

############################################################
# Public IP Addresses
############################################################

resource "azurerm_public_ip" "this" {

  for_each = {
    for name, instance in var.compute.instances :
    name => instance
    if instance.enable_public_ip
  }

  name = lookup(
    var.resource_computed_names.public_ips,
    each.key
  )

  location            = var.location
  resource_group_name = var.resource_group_name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = var.common_tags
}




############################################################
# Linux Virtual Machines
############################################################

resource "azurerm_linux_virtual_machine" "this" {

  for_each = var.compute.instances

  name = lookup(
    var.resource_computed_names.linux_virtual_machines,
    each.key
  )

  location            = var.location
  resource_group_name = var.resource_group_name
  size                = each.value.vm_size

  admin_username = each.value.admin_username

  network_interface_ids = [
    azurerm_network_interface.this[each.key].id
  ]

  disable_password_authentication = true

  admin_ssh_key {
    username   = each.value.admin_username
    public_key = file(var.ssh_public_key_path)
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  identity {
    type = "UserAssigned"
    identity_ids = [
      var.managed_identity_ids[each.key]
    ]
  }

  # init vm base packages
  custom_data = base64encode(
    file("${path.module}/cloud-init/app.yaml")
  )

  tags = var.common_tags
}

############################################################
# Extensions
############################################################

# (coming later)

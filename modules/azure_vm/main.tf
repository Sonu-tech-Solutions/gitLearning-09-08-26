data "azurerm_subnet" "nics" {
    for_each = var.nics
  name                 = each.value.subnet-name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name 
}

resource "azurerm_network_interface" "nic" {
    for_each = var.nics
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name 

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.nics[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}
resource "azurerm_linux_virtual_machine" "vm" {
    for_each = var.nics
  name                = each.value.vm_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password = each.value.admin_password 
  network_interface_ids = [
    azurerm_network_interface.nic[each.key].id,
  ]

  disable_password_authentication = false

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
} 
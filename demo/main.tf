terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.80.0"
    }
  }
}
provider "azurerm" {
  features {

  }

}
resource "azurerm_resource_group" "azurerm_resource" {
  for_each = var.rgs
  name     = each.value.name
  location = each.value.location

}

resource "azurerm_virtual_network" "vnets" {
  for_each            = var.vnets
  depends_on          = [azurerm_resource_group.azurerm_resource]
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name
  address_space       = each.value.address_space
  dns_servers         = each.value.dns_servers
}

resource "azurerm_subnet" "subnets" {
    for_each = var.subnet_data
  depends_on           = [azurerm_virtual_network.vnets]
  name                 = each.value.name
  resource_group_name  = each.value.rg_name
  virtual_network_name = each.value.vnet_name
  address_prefixes     = each.value.address_prefixes
}

resource "azurerm_public_ip" "pip" {
    depends_on          = [ azurerm_resource_group.azurerm_resource ]
  for_each = var.nic
  
  name                = each.value.ip_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
 allocation_method   = each.value.allocation_method
}


data "azurerm_subnet" "nic" {
    depends_on = [ azurerm_subnet.subnets ]
    for_each = var.nic
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.rg_name
}

data "azurerm_public_ip" "nic" {
    depends_on = [ azurerm_public_ip.pip ]
    for_each = var.nic
  name                = each.value.ip_name
  resource_group_name = each.value.rg_name
}


resource "azurerm_network_interface" "nics" {
  for_each = var.nic
  depends_on          = [azurerm_subnet.subnets]
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.rg_name

  ip_configuration {
    name                          = "internal"
    subnet_id                     = data.azurerm_subnet.nic[each.key].id
    public_ip_address_id          = data.azurerm_public_ip.nic[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}

data "azurerm_network_interface" "nic" {
    depends_on = [ azurerm_network_interface.nics ]
    for_each = var.nic
  name                = each.value.name
  resource_group_name = each.value.rg_name
}



resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.nic
  //depends_on          = [azurerm_network_interface.nics]
  name                = each.value.vm_name
  resource_group_name = each.value.rg_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password = each.value.admin_password
  disable_password_authentication = false
  network_interface_ids = [
    data.azurerm_network_interface.nic[each.key].id
    //resource.azurerm_network_interface.nics[each.key].id,
  ]
  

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



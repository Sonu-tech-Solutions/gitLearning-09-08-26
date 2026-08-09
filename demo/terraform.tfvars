rgs = {
    rg1 = {
        name = "a-rg"
        location = "westus"
    }
}
vnets = {
    vnet1 = {
        name = "a-vnet"
        location = "westus"
        rg_name = "a-rg"
        address_space = ["10.0.0.0/16"]
        dns_servers   = ["10.0.0.4", "10.0.0.5"]
    }
}

 subnet_data = {
 subnet1 = {
     name = "a-subnet"
     rg_name = "a-rg"
   vnet_name =  "a-vnet"
     address_prefixes = ["10.0.1.0/24"]
 }
 }

nic = {
    nic1= {
        name = "a-nic"
        location = "westus"
        rg_name = "a-rg"
         vnet_name =  "a-vnet"
         subnet_name = "a-subnet"
       // subnet_id = "/subscriptions/47fde00e-d2e2-4491-ab78-b1b1dab22b36/resourceGroups/a-rg/providers/Microsoft.Network/virtualNetworks/a-vnet"
       // pip_name = "a-pip-vm"
        ip_name = "a-PublicIp"
        
        allocation_method = "Static"
        vm_name = "a-vm"
        size = "Standard_D2s_v3"
        admin_username = "adminuser"
        admin_password = "Sonu@123"
    }
}

vms = {
    vm1 = {
        vm_name = "a-vm"
        rg_name = "a-rg"
        location = "westus"
        size = "Standard_D4_v5"
        admin_username = "adminuser"
       // network_interface_ids = "[azurerm_network_interface.example.id]"
        username   = "adminuser"
         admin_password = "Sonu@123"
    //public_key = "file("~/.ssh/id_rsa.pub")"
    }
}

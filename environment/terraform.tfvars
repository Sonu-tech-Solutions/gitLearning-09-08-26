mod-rg-test = {
  rg1 = {
    name     = "rg-gupta"
    location = "westus"
  }
  rg2 = {
    name     = "rg-gupta2"
    location = "westus"
  }
  rg3 = {
    name     = "rg-gupta3"
    location = "westus"
  }
}
mod-sa-test = {
  sa1 = {
    name                     = "sagupta"
    location                 = "westus"
    rg_name                  = "rg-gupta"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

mod-vnet-test = {
  vnet1 = {
    name          = "vnet-gupta"
    location      = "westus"
    rg_name       = "rg-gupta"
    address_space = ["10.0.0.0/16"]
    dns_servers   = ["10.0.0.4", "10.0.0.5"]
  }
}

mod-subnet-test = {
  subnet1 = {
    name             = "subnet-gupta"
    rg_name          = "rg-gupta"
    vnet_name        = "vnet-gupta"
    address_prefixes = ["10.0.1.0/24"]
  }
}
mod-nic-test = {
  nic1 = {
    name                = "nic-gupta"
  location            =  "westus"
  rg_name  =  "rg-gupta"
  subnet-name = "subnet-gupta"
  vnet_name        = "vnet-gupta"
  vm_name = "vm-gupta"
  size                = "Standard_D2s_v3"
  admin_username      = "adminuser"
  admin_password = "Sonu@123"

    }
}
                    
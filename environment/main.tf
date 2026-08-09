module "mod-rg" {
    source = "../modules/azurerm_resource_group"
    rg = var.mod-rg-test
    
    }

module "mod-sa" {
    depends_on = [ module.mod-rg ]
    source = "../modules/azurerm_storage_account"
    sa = var.mod-sa-test
  
}

module "mod-vnet" {
    depends_on = [ module.mod-rg ]
    source = "../modules/azurerm_vnet"
    vnet = var.mod-vnet-test
  
}
  
  module "mod-subnet" {
    depends_on = [ module.mod-vnet]
    source = "../modules/azurerm_subnet"
    subnets = var.mod-subnet-test    
  }
  module "mod-nic"{
    depends_on = [ module.mod-subnet ]
    source = "../modules/azure_vm"
    nics = var.mod-nic-test
  }
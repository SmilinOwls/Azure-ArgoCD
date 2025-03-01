resource "azurerm_resource_group" "rg" {
  name     = var.resource_group
  location = var.location
}

module "network" {
  source              = "../../modules/network"
  vnet_cidr           = var.vnet_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  location            = azurerm_resource_group.rg.location
  resource_group      = azurerm_resource_group.rg.name
  env                 = var.env
}

module "compute" {
  source             = "../../modules/compute"
  vm_size            = var.vm_size
  admin_username     = var.admin_username
  admin_password     = var.admin_password
  location           = azurerm_resource_group.rg.location
  resource_group     = azurerm_resource_group.rg.name
  env                = var.env
  private_subnet_id  = module.network.private_subnet_id
}

module "resource_group" {
  rgs  = var.resources
  source = "../../modules/azurerm_resource_group"

}

module "virtual_networks" {
  depends_on = [ module.resource_group ]
  source = "../../modules/azurerm_virtual_network"
  vns=var.virtual_networks
}

module "subnets" {
  source = "../../modules/azurerm_subnet"
  subnets=var.subnets
}

module "storage_account" {
  source = "../../modules/azurerm_storage_account"
  storage_account = var.sas
}
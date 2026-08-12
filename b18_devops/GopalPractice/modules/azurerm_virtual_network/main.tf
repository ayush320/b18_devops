
resource "azurerm_virtual_network" "vn" {

for_each = var.vns
name = var.value.name
location = var.value.location
resource_group_name = var.value.rgname
address_space= var.value.address_space
  
}
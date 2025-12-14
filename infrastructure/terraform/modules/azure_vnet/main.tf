resource "azurerm_virtual_network" "vnet" {
  name                = "devops-vnet"
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = [var.address_space]
}

resource "azurerm_resource_group" "rg" {
  name     = "devops-rg"
  location = var.location
}

output "vnet_name" {
  value = azurerm_virtual_network.vnet.name
}

resource "azurerm_virtual_network" "vnet" {
  name                = "$(tfvnetname)"
  address_space       = $(addspacetfvnet)
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_subnet" "subnet" {
  name                 = "subnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = $(addspacetfvnet)
}

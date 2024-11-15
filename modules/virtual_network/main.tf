resource "azurerm_virtual_network" "vnet" {
  name                = "fp-lt-vnet"
  address_space       = ["10.87.0.0/16"]
  location            = var.location
  resource_group_name = var.resource_group_name
}

resource "azurerm_subnet" "subnet" {
  name                 = "subnet"
  resource_group_name  = var.resource_group_name
  virtual_network_name = azurerm_virtual_network.vnet.name
  address_prefixes     = ["10.87.1.0/24"]
}

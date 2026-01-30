resource "azurerm_network_security_group" "revision-nsg1" {
  name                = "revisionnsg1231"
  location            = "japan east"
  resource_group_name = "revision-rg1"
}

resource "azurerm_virtual_network" "revision-vnet1" {
  name                = "revision-vnet1231"
  location            = "japan east"
  resource_group_name = "revision-rg1"
  address_space       = ["10.0.0.0/16"]
  dns_servers         = ["10.0.0.4", "10.0.0.5"]

  subnet {
    name             = "subnet1"
    address_prefixes = ["10.0.1.0/24"]
  }
}